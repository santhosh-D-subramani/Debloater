import 'dart:async';
import 'dart:math' as math;

import 'package:device_apps_ng/device_apps_ng.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:native_toast/native_toast.dart';
import 'package:shizuku_api/shizuku_api.dart';
import 'package:systemappremover/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Features/Home/Child Pages/History/Model/apps_modal.dart';
import 'Utils/logger.dart';
import 'app_log.dart';
import 'Widgets/image_cacher.dart';
import 'Widgets/shizuku_required_sheet.dart';
import 'common.dart';
import 'firebase.dart';
import 'navigation_service.dart';
import 'shared_prefs_helper.dart';

const _log = AppLogger('Utils');

class Utils {
  static String generateUniqueId() {
    var random = math.Random();
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final randomString = String.fromCharCodes(Iterable.generate(
        6, (_) => chars.codeUnitAt(random.nextInt(chars.length))));
    return DateTime.now().millisecondsSinceEpoch.toString() + randomString;
  }

  static String formatDate(String date) {
    try {
      DateTime dateTime = DateTime.parse(date);
      return DateFormat('ddMMMyyyy hh:mm:s a').format(dateTime).toString();
    } catch (e) {
      return date;
    }
  }
  static Future<void> openUrl(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.inAppBrowserView);
    } catch (e, st) {
      _log.e('openUrl error: $url', e, st);
    }
  }

  static Future<void> showAlertDialog(
      BuildContext context,
      bool barrierDismissible,
      String title,
      String content,
      bool okButton,
      bool cancelButton,
      String okButtonTitle,
      Function() okOnTap,
      bool isDeleteAction) async {
    var translation = AppLocalizations.of(context);

    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(content),
              ],
            ),
          ),
          actions: <Widget>[
            if (okButton)
              TextButton(
                style: ButtonStyle(
                  backgroundColor: isDeleteAction
                      ? WidgetStatePropertyAll(Colors.red)
                      : null,
                  foregroundColor: WidgetStatePropertyAll(
                    isDeleteAction ? Colors.white : null,
                  ),
                ),
                child: Text(okButtonTitle),
                onPressed: () {
                  okOnTap();
                  Navigator.of(context).pop();
                },
              ),
            if (cancelButton)
              TextButton(
                child: Text(translation!.cancel),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
          ],
        );
      },
    );
  }

  static Future<void> openShizuku(BuildContext context) async {
    try {
      var translation = AppLocalizations.of(context);

      if (await DeviceApps.isAppInstalled(shizukuPackageName)) {
        await DeviceApps.openApp(shizukuPackageName);
      } else {
        if (context.mounted && translation != null) {
          showSnackBar(context, translation.shizukuNotInstalledSnackBar);
        }
      }
    } catch (e, st) {
      _log.e('Failed to open Shizuku', e, st);
    }
  }

  static Future<void> nativeToast(String message) async {
    try {
      await NativeToast().makeText(
        message: message,
        duration: NativeToast.longLength,
      );
    } catch (e, st) {
      _log.e('Failed to show native toast', e, st);
    }
  }

  /// Runs a privileged shell [command] via Shizuku.
  ///
  /// The app no longer blocks its whole UI behind a Shizuku setup gate -
  /// instead, whenever a command actually needs Shizuku and it isn't ready
  /// (not installed / not running / permission not granted), this shows the
  /// [ShizukuRequiredSheet] so the user can fix it and try the action again.
  /// Pass [context] when available so the sheet reads the right theme/locale
  /// and can `Navigator.pop` itself; otherwise it falls back to the app's
  /// root navigator context.
  ///
  /// Pass [silent] for calls that aren't a direct user action (e.g. a
  /// background install-status refresh) so a not-ready Shizuku fails quietly
  /// instead of popping a sheet the user didn't ask for.
  static Future<String?> runShellCommand(String command,
      {BuildContext? context, bool silent = false}) async {
    final shizuku = ShizukuApi();

    try {
      final status = await checkShizukuStatus();
      if (status != null) {
        AppLog.add('Shizuku not ready (${status.name}); skipped: $command');
        if (!silent && context?.mounted == true) {
          await _notifyShizukuNotReady(context!, status);
        }
        return null; // IMPORTANT: do NOT continue
      }

      // Safe to run the command
      final String? out = await shizuku.runCommand(command);

      if (kDebugMode) {
        print('Utils.runShellCommand');
        print('out $out');
      }

      return out;
    } catch (e, st) {
      AppLog.add('Shizuku error running "$command": $e');
      _log.e('Shizuku error running "$command"', e, st);
      return null;
    }
  }

  /// Why Shizuku can't run a command right now, or `null` when it is ready
  /// (installed, running and permitted). Throws if Shizuku can't be queried.
  static Future<ShizukuStatus?> checkShizukuStatus() async {
    try {
      if (!await DeviceApps.isAppInstalled(shizukuPackageName)) {
        unawaited(FirebaseHelper.setCustomKeySafe(
            'shizuku_status', ShizukuStatus.notInstalled.name));
        return ShizukuStatus.notInstalled;
      }
      final shizuku = ShizukuApi();
      if (!(await shizuku.pingBinder() ?? false)) {
        unawaited(FirebaseHelper.setCustomKeySafe(
            'shizuku_status', ShizukuStatus.notRunning.name));
        return ShizukuStatus.notRunning;
      }
      if (await shizuku.checkPermission() != true) {
        unawaited(FirebaseHelper.setCustomKeySafe(
            'shizuku_status', ShizukuStatus.permissionDenied.name));
        return ShizukuStatus.permissionDenied;
      }
      unawaited(FirebaseHelper.setCustomKeySafe('shizuku_status', 'ready'));
      unawaited(SharedPrefsHelper.markShizukuConnectedOnce());
      return null;
    } catch (e, st) {
      _log.e('checkShizukuStatus failed', e, st);
      unawaited(FirebaseHelper.setCustomKeySafe('shizuku_status', 'check_error'));
      return ShizukuStatus.notRunning;
    }
  }

  static bool _isRequestingShizukuPermission = false;

  /// Requests the Shizuku permission if it isn't already granted, returning
  /// the resulting granted state. Used by the "Grant Permission" action in
  /// [ShizukuRequiredSheet].
  static Future<bool> requestShizukuPermission() async {
    if (_isRequestingShizukuPermission) return false;
    _isRequestingShizukuPermission = true;
    final shizuku = ShizukuApi();
    try {
      bool granted = await shizuku.checkPermission() == true;
      if (!granted) {
        await shizuku.requestPermission();
        granted = await shizuku.checkPermission() == true;
      }
      if (granted) {
        unawaited(SharedPrefsHelper.markShizukuConnectedOnce());
      }
      return granted;
    } catch (e, st) {
      _log.e('Shizuku permission error', e, st);
      return false;
    } finally {
      _isRequestingShizukuPermission = false;
    }
  }

  // Prevents stacking multiple ShizukuRequiredSheets when several privileged
  // commands are attempted back-to-back (e.g. a "restore all" loop) while
  // Shizuku is still not ready.
  static bool _isShizukuSheetShowing = false;

  static Future<void> _notifyShizukuNotReady(
      BuildContext? context, ShizukuStatus status) async {
    if (_isShizukuSheetShowing) return;
    final BuildContext? ctx = context ?? rootNavigatorContext;
    if (ctx == null || !ctx.mounted) return;
    _isShizukuSheetShowing = true;
    try {
      await showShizukuRequiredSheet(ctx, status);
    } catch (e, st) {
      _log.e('Failed to show ShizukuRequiredSheet', e, st);
    } finally {
      _isShizukuSheetShowing = false;
    }
  }

  static void showSnackBar(BuildContext context, String text) {
    try {
      var translation = AppLocalizations.of(context);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(text),
            action: SnackBarAction(label: translation?.ok ?? 'OK', onPressed: () {}),
          ),
        );
      }
    } catch (e, st) {
      _log.e('showSnackBar failed', e, st);
    }
  }

  static void clearSpecificImageCache(String tag, Uint8List img) {
    try {
      final imageProvider = CacheMemoryImageProvider(tag, img);
      PaintingBinding.instance.imageCache.evict(imageProvider);
    } catch (e, st) {
      _log.e('clearSpecificImageCache error', e, st);
    }
  }

  static void clearAllImageCache() {
    try {
      PaintingBinding.instance.imageCache.clear();
    } catch (e, st) {
      _log.e('clearAllImageCache error', e, st);
    }
  }

  static List<AppsModel> convertToAppsModelList(List<Application> apps) {
    return apps.map((app) => AppsModel(app.appName, app.packageName)).toList();
  }
}
