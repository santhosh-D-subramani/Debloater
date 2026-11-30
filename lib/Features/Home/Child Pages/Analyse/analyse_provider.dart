import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:shizuku_api/shizuku_api.dart' show ShizukuApi;

import '../../../../Common/Utils/logger.dart';
import '../../../../Common/Widgets/shizuku_required_sheet.dart';
import '../../../../Common/shared_prefs_helper.dart';
import '../../Service/removal_service.dart';
import '../../home_provider.dart';
import '../History/Model/apps_modal.dart';
import '../History/history_provider.dart';

const _log = AppLogger('AnalyseProvider');

/// State of one review-and-remove session (the Analyse screen). It lives only
/// while that screen is open, so opening it from Home or from History never
/// shows leftovers from a previous session.
class RemovalSessionState {
  const RemovalSessionState({
    this.loading = true,
    this.apps = const [],
    this.presence = const {},
    this.method = RemovalMethod.uninstall,
    this.busy = false,
    this.restoring = false,
    this.done = 0,
    this.total = 0,
    this.currentApp,
    this.lastRun,
  });

  final bool loading;

  /// Every app in the session, in a stable order.
  final List<AppsModel> apps;
  final Map<String, AppPresence> presence;

  /// The method the next removal will use.
  final RemovalMethod method;

  /// A removal or restore is running; the screen can't be left meanwhile.
  final bool busy;

  /// What the running action is: a restore rather than a removal.
  final bool restoring;
  final int done;
  final int total;
  final String? currentApp;

  /// Results of the most recent removal, shown as a summary card with Undo.
  final List<RemovalResult>? lastRun;

  /// Apps still on the device (installed and enabled).
  List<AppsModel> get onDevice => apps
      .where((a) => presence[a.packageName] == AppPresence.present)
      .toList();

  /// Apps taken off the device: uninstalled or disabled.
  List<AppsModel> get removed => apps
      .where((a) => presence[a.packageName] != AppPresence.present)
      .toList();

  RemovalSessionState copyWith({
    bool? loading,
    List<AppsModel>? apps,
    Map<String, AppPresence>? presence,
    RemovalMethod? method,
    bool? busy,
    bool? restoring,
    int? done,
    int? total,
    String? currentApp,
    List<RemovalResult>? lastRun,
    bool clearCurrentApp = false,
    bool clearLastRun = false,
  }) {
    return RemovalSessionState(
      loading: loading ?? this.loading,
      apps: apps ?? this.apps,
      presence: presence ?? this.presence,
      method: method ?? this.method,
      busy: busy ?? this.busy,
      restoring: restoring ?? this.restoring,
      done: done ?? this.done,
      total: total ?? this.total,
      currentApp: clearCurrentApp ? null : (currentApp ?? this.currentApp),
      lastRun: clearLastRun ? null : (lastRun ?? this.lastRun),
    );
  }
}

final removalSessionProvider = StateNotifierProvider.autoDispose<
    RemovalSessionNotifier, RemovalSessionState>(
  (ref) => RemovalSessionNotifier(ref),
);

class RemovalSessionNotifier extends StateNotifier<RemovalSessionState> {
  RemovalSessionNotifier(this._ref) : super(const RemovalSessionState());

  final Ref _ref;

  /// Loads [apps] and checks where each one stands on the device right now.
  Future<void> load(List<AppsModel> apps) async {
    state = RemovalSessionState(apps: apps, loading: true);
    try {
      final presence =
          await RemovalService.presenceOfAll(apps.map((a) => a.packageName));
      if (!mounted) return;
      state = state.copyWith(presence: presence, loading: false);
    } catch (e, st) {
      _log.e('Failed to load apps presence in RemovalSessionNotifier', e, st);
      if (mounted) state = state.copyWith(loading: false);
    }
  }

  void setMethod(RemovalMethod method) {
    if (state.busy) return;
    state = state.copyWith(method: method);
  }

  void dismissLastRun() {
    state = state.copyWith(clearLastRun: true);
  }

  /// Removes [targets] one by one with the chosen method.
  ///
  /// Only apps that really came off the device are moved out of the
  /// "on device" list and written to history. If Shizuku isn't ready the run
  /// stops at once instead of retrying every remaining app.
  ///
  /// [methodOverride] replaces the chosen method for this run (used to fully
  /// uninstall an app that is currently disabled).
  Future<List<RemovalResult>> remove(
    List<AppsModel> targets,
    BuildContext context, {
    RemovalMethod? methodOverride,
  }) async {
    if (state.busy || targets.isEmpty) return const [];
    final method = methodOverride ?? state.method;

    final pending = pendingTargets(targets, state.presence, method);
    if (pending.isEmpty) return const [];

    state = state.copyWith(
      busy: true,
      restoring: false,
      done: 0,
      total: pending.length,
      clearLastRun: true,
    );

    final results = <RemovalResult>[];
    try {
      for (final app in pending) {
        if (!mounted) return results;

        if (!(await ShizukuApi().pingBinder() ?? false)) {
          if (context.mounted) {
            await showShizukuRequiredSheet(context, ShizukuStatus.notRunning);
          }
          break;
        }

        if (!mounted) return results;
        state = state.copyWith(currentApp: app.appName);
        final result = await RemovalService.remove(
          app.packageName,
          app.appName,
          method,
          context: context.mounted ? context : null,
        );
        if (!mounted) return results;
        results.add(result);

        final presence = {...state.presence};
        if (result.isSuccess) {
          presence[app.packageName] = method == RemovalMethod.disable
              ? AppPresence.disabled
              : AppPresence.removed;
        }
        state = state.copyWith(presence: presence, done: results.length);

        if (result.outcome == RemovalOutcome.shizukuUnavailable) break;
      }

      final removedPackages =
          results.where((r) => r.isSuccess).map((r) => r.packageName).toSet();
      final removedApps = targets
          .where((a) => removedPackages.contains(a.packageName))
          .toList();
      final failedCount = results
          .where((r) => r.outcome == RemovalOutcome.failed)
          .length;

      if (removedApps.isNotEmpty) {
        await _ref
            .read(copiedHistoryListProvider.notifier)
            .addRemovalRecord(method, removedApps, failedCount: failedCount);
        unawaited(SharedPrefsHelper.markAppDeletedOnce());
        _refreshHome();
      }
    } catch (e, st) {
      _log.e('Unexpected error during batch removal', e, st);
    } finally {
      if (mounted) {
        state = state.copyWith(
          busy: false,
          clearCurrentApp: true,
          lastRun: results.isEmpty ? null : results,
        );
      }
    }
    return results;
  }

  /// Apps in [targets] whose current [presence] doesn't already match the
  /// end state [method] would leave them in (removed for uninstall/keepData,
  /// disabled for disable). Filtering these out before running anything is
  /// what keeps a duplicate [remove] call from re-issuing `pm` and writing a
  /// second history entry for apps already gone.
  @visibleForTesting
  static List<AppsModel> pendingTargets(
    List<AppsModel> targets,
    Map<String, AppPresence> presence,
    RemovalMethod method,
  ) {
    final doneState = method == RemovalMethod.disable
        ? AppPresence.disabled
        : AppPresence.removed;
    return targets
        .where((a) => presence[a.packageName] != doneState)
        .toList();
  }

  /// Restores [targets], returning how each went.
  Future<List<RemovalResult>> restore(
    List<AppsModel> targets,
    BuildContext context,
  ) async {
    if (state.busy || targets.isEmpty) return const [];
    state = state.copyWith(
      busy: true,
      restoring: true,
      done: 0,
      total: targets.length,
      clearLastRun: true,
    );

    final results = <RemovalResult>[];
    try {
      for (final app in targets) {
        if (!mounted) return results;

        if (!(await ShizukuApi().pingBinder() ?? false)) {
          if (context.mounted) {
            await showShizukuRequiredSheet(context, ShizukuStatus.notRunning);
          }
          break;
        }

        if (!mounted) return results;
        state = state.copyWith(currentApp: app.appName);
        final result = await RemovalService.restore(
          app.packageName,
          app.appName,
          context: context.mounted ? context : null,
        );
        if (!mounted) return results;
        results.add(result);

        if (result.isSuccess) {
          state = state.copyWith(
            presence: {...state.presence, app.packageName: AppPresence.present},
          );
        }
        state = state.copyWith(done: results.length);
        if (result.outcome == RemovalOutcome.shizukuUnavailable) break;
      }


      if (results.any((r) => r.isSuccess)) _refreshHome();
    } catch (e, st) {
      _log.e('Unexpected error during restore', e, st);
    } finally {
      if (mounted) {
        state = state.copyWith(busy: false, clearCurrentApp: true);
      }
    }
    return results;
  }

  /// Undoes the last removal run by restoring the apps it removed.
  Future<List<RemovalResult>> undoLastRun(BuildContext context) async {
    try {
      final last = state.lastRun;
      if (last == null) return const [];
      final byPackage = {for (final a in state.apps) a.packageName: a};
      final targets = last
          .where((r) => r.isSuccess)
          .map((r) => byPackage[r.packageName])
          .whereType<AppsModel>()
          .toList();
      return await restore(targets, context);
    } catch (e, st) {
      _log.e('Failed to undoLastRun', e, st);
      return const [];
    }
  }

  /// The Home list is fetched once and cached, so tell it something changed.
  void _refreshHome() {
    try {
      if (!mounted) return;
      unawaited(_ref
          .read(systemAppsProvider.notifier)
          .fetchApps(true, force: true));
    } catch (e, st) {
      _log.e('Failed to refresh home after removal/restore', e, st);
    }
  }
}
