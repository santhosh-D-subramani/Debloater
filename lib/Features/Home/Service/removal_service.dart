import 'dart:async';
import 'dart:io';

import 'package:device_apps_ng/device_apps_ng.dart';
import 'package:flutter/widgets.dart';

import 'package:shizuku_api/shizuku_api.dart' show ShizukuApi;

import '../../../Common/Utils/logger.dart';
import '../../../Common/app_log.dart';
import '../../../Common/firebase.dart';
import '../../../Common/utils.dart';

const _log = AppLogger('Removal');

/// How a system app is taken off the device. Every method acts on user 0 only
/// and can be undone with [RemovalService.restore].
enum RemovalMethod {
  /// `pm uninstall --user 0` - removes the app for the current user.
  uninstall,

  /// `pm uninstall -k --user 0` - same, but keeps the app's data so a restore
  /// brings its settings back.
  keepData,

  /// `pm disable-user --user 0` - keeps the app installed but hidden and
  /// stopped. The gentlest option, good for trying a removal out.
  disable;

  String removeCommand(String packageName) => switch (this) {
        RemovalMethod.uninstall => 'pm uninstall --user 0 $packageName',
        RemovalMethod.keepData => 'pm uninstall -k --user 0 $packageName',
        RemovalMethod.disable => 'pm disable-user --user 0 $packageName',
      };

  /// Reads a method saved in history; entries written before methods were
  /// recorded were always plain uninstalls.
  static RemovalMethod fromName(String? name) => RemovalMethod.values
      .firstWhere((m) => m.name == name, orElse: () => RemovalMethod.uninstall);
}

enum RemovalOutcome {
  success,
  failed,

  /// Shizuku wasn't ready, so the command never ran (the "Shizuku needed"
  /// sheet has already been shown by [Utils.runShellCommand]).
  shizukuUnavailable,
}

class RemovalResult {
  const RemovalResult({
    required this.packageName,
    required this.appName,
    required this.outcome,
    this.detail,
  });

  final String packageName;
  final String appName;
  final RemovalOutcome outcome;

  /// Why it failed, taken from the shell output (e.g. `DELETE_FAILED_...`).
  final String? detail;

  bool get isSuccess => outcome == RemovalOutcome.success;
}

/// Where an app currently stands on the device.
enum AppPresence {
  /// Installed and enabled.
  present,

  /// Installed but disabled with `pm disable-user`.
  disabled,

  /// Not installed for user 0 (uninstalled).
  removed,
}

class RemovalService {
  RemovalService._();

  static Future<AppPresence> presenceOf(String packageName) async {
    if (!Platform.isAndroid) return AppPresence.present;
    try {
      final app = await DeviceApps.getApp(packageName);
      if (app == null) return AppPresence.removed;
      return app.enabled ? AppPresence.present : AppPresence.disabled;
    } catch (e, st) {
      _log.e('Failed to check presence for $packageName', e, st);
      return AppPresence.present;
    }
  }

  /// Presence of every package in [packageNames], checked concurrently.
  static Future<Map<String, AppPresence>> presenceOfAll(
      Iterable<String> packageNames) async {
    try {
      final pkgs = packageNames.toSet().toList();
      final states = await Future.wait(pkgs.map(presenceOf));
      return {for (var i = 0; i < pkgs.length; i++) pkgs[i]: states[i]};
    } catch (e, st) {
      _log.e('presenceOfAll error', e, st);
      return {for (final p in packageNames) p: AppPresence.present};
    }
  }

  /// Removes one app with [method]. Never throws.
  static Future<RemovalResult> remove(
    String packageName,
    String appName,
    RemovalMethod method, {
    BuildContext? context,
  }) async {
    final stopwatch = Stopwatch()..start();
    try {
      final output = await Utils.runShellCommand(
        method.removeCommand(packageName),
        context: context,
      );
      stopwatch.stop();
      final initialResult = evaluateRemoval(method, packageName, appName, output);
      final result = await reclassifyIfBinderDead(initialResult, output);
      AppLog.add('${method.name} $packageName -> ${result.outcome.name}'
          '${result.detail == null ? '' : ' (${result.detail})'}');

      if (result.outcome == RemovalOutcome.failed) {
        unawaited(FirebaseHelper.recordRemovalFailure(
          action: method.name,
          packageName: packageName,
          appName: appName,
          detail: result.detail,
        ));
      }

      return result;
    } catch (e, st) {
      stopwatch.stop();
      _log.e('Failed to remove $packageName ($appName)', e, st);
      unawaited(FirebaseHelper.recordRemovalFailure(
        action: method.name,
        packageName: packageName,
        appName: appName,
        detail: '$e',
      ));
      return RemovalResult(
        packageName: packageName,
        appName: appName,
        outcome: RemovalOutcome.failed,
        detail: '$e',
      );
    }
  }

  /// Brings an app back, whichever [RemovalMethod] took it away: it is
  /// re-installed for user 0 and then enabled (a no-op unless it was disabled).
  static Future<RemovalResult> restore(
    String packageName,
    String appName, {
    BuildContext? context,
  }) async {
    final stopwatch = Stopwatch()..start();
    try {
      final installOutput = await Utils.runShellCommand(
        'cmd package install-existing $packageName',
        context: context,
      );
      stopwatch.stop();
      final initialResult = evaluateRestore(packageName, appName, installOutput);
      final result = await reclassifyIfBinderDead(initialResult, installOutput);
      AppLog.add('restore $packageName -> ${result.outcome.name}'
          '${result.detail == null ? '' : ' (${result.detail})'}');

      if (result.outcome == RemovalOutcome.failed) {
        unawaited(FirebaseHelper.recordRemovalFailure(
          action: 'restore',
          packageName: packageName,
          appName: appName,
          detail: result.detail,
        ));
      }

      if (!result.isSuccess) return result;

      await Utils.runShellCommand('pm enable $packageName',
          context: context != null && context.mounted ? context : null,
          silent: true);
      return result;
    } catch (e, st) {
      stopwatch.stop();
      _log.e('Failed to restore $packageName ($appName)', e, st);
      unawaited(FirebaseHelper.recordRemovalFailure(
        action: 'restore',
        packageName: packageName,
        appName: appName,
        detail: '$e',
      ));
      return RemovalResult(
        packageName: packageName,
        appName: appName,
        outcome: RemovalOutcome.failed,
        detail: '$e',
      );
    }
  }

  /// Erases an app's data (`pm clear`) for user 0. The app stays installed and
  /// enabled; it just starts fresh (logged out, default settings). Never throws.
  static Future<RemovalResult> clearData(
    String packageName,
    String appName, {
    BuildContext? context,
  }) async {
    try {
      final output = await Utils.runShellCommand(
        'pm clear --user 0 $packageName',
        context: context,
      );
      final initialResult = evaluateClearData(packageName, appName, output);
      final result = await reclassifyIfBinderDead(initialResult, output);
      AppLog.add('clearData $packageName -> ${result.outcome.name}'
          '${result.detail == null ? '' : ' (${result.detail})'}');

      if (result.outcome == RemovalOutcome.failed) {
        unawaited(FirebaseHelper.recordRemovalFailure(
          action: 'clearData',
          packageName: packageName,
          appName: appName,
          detail: result.detail,
        ));
      }

      return result;
    } catch (e, st) {
      _log.e('Failed to clearData for $packageName ($appName)', e, st);
      unawaited(FirebaseHelper.recordRemovalFailure(
        action: 'clearData',
        packageName: packageName,
        appName: appName,
        detail: '$e',
      ));
      return RemovalResult(
        packageName: packageName,
        appName: appName,
        outcome: RemovalOutcome.failed,
        detail: '$e',
      );
    }
  }

  /// If the command returned an "Unexpected error" and the Shizuku binder is
  /// dead, reclassifies the result from [RemovalOutcome.failed] to
  /// [RemovalOutcome.shizukuUnavailable] so the app treats it as a service
  /// disconnection rather than a package-specific failure.
  @visibleForTesting
  static Future<RemovalResult> reclassifyIfBinderDead(
    RemovalResult result,
    String? output, {
    Future<bool> Function()? isBinderAliveCheck,
  }) async {
    if (result.outcome == RemovalOutcome.failed &&
        (output?.startsWith('Unexpected error') ?? false)) {
      final isAlive = isBinderAliveCheck != null
          ? await isBinderAliveCheck()
          : (await ShizukuApi().pingBinder() ?? false);
      if (!isAlive) {
        return RemovalResult(
          packageName: result.packageName,
          appName: result.appName,
          outcome: RemovalOutcome.shizukuUnavailable,
          detail: output,
        );
      }
    }
    return result;
  }

  /// `pm clear` prints `Success` or `Failed`.
  @visibleForTesting
  static RemovalResult evaluateClearData(
    String packageName,
    String appName,
    String? output,
  ) {
    if (output == null) {
      return RemovalResult(
        packageName: packageName,
        appName: appName,
        outcome: RemovalOutcome.shizukuUnavailable,
      );
    }
    final ok = _isSuccessLine(output);
    return RemovalResult(
      packageName: packageName,
      appName: appName,
      outcome: ok ? RemovalOutcome.success : RemovalOutcome.failed,
      detail: ok ? null : _failureReason(output),
    );
  }

  /// A line that *starts* with "success" - "unsuccessful" must not count.
  static bool _isSuccessLine(String output) =>
      RegExp(r'(^|\n)\s*success\b').hasMatch(output.toLowerCase());

  /// Turns the raw `pm` output of a removal into a [RemovalResult].
  ///
  /// `pm uninstall` prints `Success` (capital S) or `Failure [REASON]`;
  /// `pm disable-user` prints `Package x new state: disabled-user`.
  @visibleForTesting
  static RemovalResult evaluateRemoval(
    RemovalMethod method,
    String packageName,
    String appName,
    String? output,
  ) {
    if (output == null) {
      return RemovalResult(
        packageName: packageName,
        appName: appName,
        outcome: RemovalOutcome.shizukuUnavailable,
      );
    }
    final lower = output.toLowerCase();
    final ok = switch (method) {
      RemovalMethod.disable => lower.contains('new state: disabled'),
      _ => _isSuccessLine(output),
    };
    return RemovalResult(
      packageName: packageName,
      appName: appName,
      outcome: ok ? RemovalOutcome.success : RemovalOutcome.failed,
      detail: ok ? null : _failureReason(output),
    );
  }

  /// `cmd package install-existing` prints `Package x installed for user: 0`.
  @visibleForTesting
  static RemovalResult evaluateRestore(
    String packageName,
    String appName,
    String? output,
  ) {
    if (output == null) {
      return RemovalResult(
        packageName: packageName,
        appName: appName,
        outcome: RemovalOutcome.shizukuUnavailable,
      );
    }
    final lower = output.toLowerCase();
    final ok = lower.contains('installed for user') ||
        (lower.contains('installed') && !lower.contains('failure'));
    return RemovalResult(
      packageName: packageName,
      appName: appName,
      outcome: ok ? RemovalOutcome.success : RemovalOutcome.failed,
      detail: ok ? null : _failureReason(output),
    );
  }

  /// `Failure [DELETE_FAILED_DEVICE_POLICY_MANAGER]` -> the bracketed reason;
  /// otherwise the first line of whatever the shell said.
  static String _failureReason(String output) {
    final bracketed = RegExp(r'\[([^\]]+)\]').firstMatch(output);
    if (bracketed != null) return bracketed.group(1)!;
    final firstLine = output.trim().split('\n').first.trim();
    if (firstLine.isEmpty) return 'No output';
    return firstLine.length > 120 ? '${firstLine.substring(0, 120)}…' : firstLine;
  }
}
