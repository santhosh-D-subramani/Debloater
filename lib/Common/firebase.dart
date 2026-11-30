import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_app_info/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Features/Settings/Child Pages/About/Model/sponsor_model.dart';
import 'Utils/logger.dart';
import 'Utils/web_view_checker.dart';
import 'navigation_service.dart';
import 'utils.dart';

class RemovalFailureException implements Exception {
  final String action;
  final String packageName;
  final String detail;

  RemovalFailureException(this.action, this.packageName, this.detail);

  @override
  String toString() =>
      'RemovalFailureException: [$action] $packageName failed: $detail';
}

class AppsLoadException implements Exception {
  final String message;
  final bool isTimeout;

  AppsLoadException(this.message, {this.isTimeout = false});

  @override
  String toString() => 'AppsLoadException(timeout=$isTimeout): $message';
}

class FirebaseHelper {
  static const _crashLog = AppLogger('Uncaught');

  /// Set once the first-run Crashlytics registration event has been sent.
  static const _crashlyticsActivatedKey = 'crashlytics_activation_sent';

  /// Cached static device details (PII-safe).
  static final Map<String, Object> _deviceDetails = {};

  static Future<void> initFirebase() async {
    await Firebase.initializeApp();

    // App Check talks to the network, so it is activated in the background and
    // must never block or fail startup. Release builds attest through Play
    // Integrity (Play-installed builds only); debug builds use the debug provider.
    unawaited(FirebaseAppCheck.instance
        .activate(
      androidProvider:
          kDebugMode ? AndroidProvider.debug : AndroidProvider.playIntegrity,
    )
        .then((_) {
      debugPrint('Firebase App Check activated');
    }).catchError((e) {
      debugPrint('Firebase App Check activation failed: $e');
    }));
  }

  static Future<List<SponsorModel>> fetchSponsors() async {
    try {
      final QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection('sponsors').get();

      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return SponsorModel(data['name'], data['link'], data['price']);
      }).toList();
    } catch (e, stack) {
      recordError(e, stack, reason: 'Failed to fetch sponsors from Firestore');
      return [];
    }
  }

  /// Sets a Crashlytics custom key safely without throwing.
  static Future<void> setCustomKeySafe(String key, Object? value) async {
    if (value == null || kDebugMode) return;
    try {
      if (value is String) {
        await FirebaseCrashlytics.instance.setCustomKey(key, value);
      } else if (value is num) {
        await FirebaseCrashlytics.instance.setCustomKey(key, value);
      } else if (value is bool) {
        await FirebaseCrashlytics.instance.setCustomKey(key, value);
      } else {
        await FirebaseCrashlytics.instance.setCustomKey(key, value.toString());
      }
    } catch (_) {}
  }

  /// Collects PII-safe hardware, OS, and app details once at startup.
  static Future<void> initDeviceDetails() async {
    try {
      String? installerStore;

      // 1. App package & install source details
      try {
        final info = await PackageInfo.fromPlatform();
        _deviceDetails['app_version'] = info.version;
        _deviceDetails['app_build_number'] = info.buildNumber;
        _deviceDetails['build_mode'] =
            kReleaseMode ? 'release' : (kProfileMode ? 'profile' : 'debug');
        installerStore = info.installerStore;
        _deviceDetails['installer_store'] = installerStore ?? 'direct_or_adb';
        _deviceDetails['is_google_play_install'] =
            installerStore == 'com.android.vending';
      } catch (e) {
        debugPrint('PackageInfo retrieval non-fatal error: $e');
        _deviceDetails['installer_store'] = 'unknown';
        _deviceDetails['is_google_play_install'] = false;
      }

      // 2. Hardware and OS specifications
      try {
        if (Platform.isAndroid) {
          final a = await DeviceInfoPlugin().androidInfo;
          _deviceDetails['device_brand'] = a.brand;
          _deviceDetails['device_manufacturer'] = a.manufacturer;
          _deviceDetails['device_model'] = a.model;
          _deviceDetails['device_hardware'] = a.hardware;
          _deviceDetails['device_product'] = a.product;
          _deviceDetails['android_sdk'] = a.version.sdkInt;
          _deviceDetails['android_release'] = a.version.release;
          _deviceDetails['is_physical_device'] = a.isPhysicalDevice;
          _deviceDetails['supported_abis'] = a.supportedAbis.join(',');
        } else {
          _deviceDetails['platform'] = Platform.operatingSystem;
        }
      } catch (e) {
        debugPrint('DeviceInfo retrieval non-fatal error: $e');
      }

      // 3. Register custom keys with Crashlytics
      try {
        for (final entry in _deviceDetails.entries) {
          await setCustomKeySafe(entry.key, entry.value);
        }
      } catch (e) {
        debugPrint('Crashlytics custom key registration non-fatal error: $e');
      }
    } catch (e, stack) {
      debugPrint('Unexpected error in initDeviceDetails: $e\n$stack');
    }
  }

  /// Collects live device state at the moment an error occurs (PII safe).
  static Future<Map<String, Object>> collectDeviceState() async {
    final state = <String, Object>{};
    try {
      // 1. Connectivity
      try {
        final conn = await Connectivity().checkConnectivity();
        state['network_connectivity'] = conn.map((c) => c.name).join(',');
      } catch (_) {
        state['network_connectivity'] = 'unknown';
      }

      // 2. Shizuku status
      try {
        final shizuku = await Utils.checkShizukuStatus();
        state['shizuku_status'] = shizuku == null ? 'ready' : shizuku.name;
      } catch (e) {
        state['shizuku_status'] = 'check_error';
      }

      // 3. Android System WebView status
      state['webview_available'] = WebViewChecker.isAvailable;

      // 4. Current route
      state['current_route'] = currentRouteName;

      // 5. Timestamp
      state['error_timestamp'] = DateTime.now().toIso8601String();
    } catch (_) {}
    return state;
  }

  /// Records an exception to Crashlytics with full device details, live state,
  /// and any contextual info (all redacted for PII safety).
  static Future<void> recordError(
    dynamic error,
    StackTrace? stackTrace, {
    String? reason,
    Map<String, Object>? extraContext,
    bool fatal = false,
  }) async {
    try {
      // 1. Attach live device state keys
      final liveState = await collectDeviceState();
      for (final e in liveState.entries) {
        await setCustomKeySafe(e.key, e.value);
      }

      // 2. Attach any contextual details with sensitive values redacted
      if (extraContext != null) {
        for (final e in extraContext.entries) {
          final val = e.value is String
              ? redactSensitiveText(e.value as String)
              : e.value;
          await setCustomKeySafe(e.key, val);
        }
      }

      final sanitizedReason =
          reason != null ? redactSensitiveText(reason) : null;
      final st = stackTrace ?? StackTrace.current;

      if (!kDebugMode) {
        await FirebaseCrashlytics.instance.recordError(
          error,
          st,
          reason: sanitizedReason,
          fatal: fatal,
        );
      } else {
        debugPrint(
            '[CrashAnalytics] Error recorded: $error (${sanitizedReason ?? 'no reason'})\n$st');
      }
    } catch (e) {
      debugPrint('Failed to record error in CrashAnalytics: $e');
    }
  }

  /// Records an operational shell command failure (uninstall, disable, restore, clear)
  /// as a breadcrumb and custom keys in Crashlytics so forensic context is preserved
  /// without falsely degrading crash-free user metrics for expected OS policy blocks (e.g. Knox MDM).
  static Future<void> recordRemovalFailure({
    required String action,
    required String packageName,
    required String? appName,
    required String? detail,
    String? shizukuStatus,
  }) async {
    if (kDebugMode) {
      debugPrint(
          '[RemovalFailure] [$action] $packageName: $detail (shizuku: $shizukuStatus)');
      return;
    }
    try {
      FirebaseCrashlytics.instance.log(
        'RemovalFailure: [$action] $packageName failed ($detail, shizuku: $shizukuStatus)',
      );
      await setCustomKeySafe('last_failed_pkg', packageName);
      await setCustomKeySafe('last_failed_action', action);
      await setCustomKeySafe('last_failed_reason', detail ?? 'unknown');
    } catch (_) {}
  }

  /// Records an installed apps list loading timeout or failure as a breadcrumb
  /// so slow device load states do not create false-positive fatal/non-fatal incidents.
  static Future<void> recordAppsLoadFailure({
    required String message,
    required bool isTimeout,
    required int durationMs,
  }) async {
    if (kDebugMode) {
      debugPrint(
          '[AppsLoadFailure] $message (timeout: $isTimeout, ${durationMs}ms)');
      return;
    }
    try {
      FirebaseCrashlytics.instance.log(
        'AppsLoadFailure: $message (timeout: $isTimeout, ${durationMs}ms)',
      );
      await setCustomKeySafe('apps_load_timeout', isTimeout);
      await setCustomKeySafe('apps_load_duration_ms', durationMs);
    } catch (_) {}
  }

  static Future<void> initCrashAnalytics() async {
    // Connect AppLogger so every _log.e call across the app is automatically
    // sent to Crashlytics with device details and state.
    AppLogger.errorReporter = (tag, message, error, stackTrace) {
      recordError(
        error ?? message,
        stackTrace,
        reason: '[$tag] $message',
        fatal: false,
      );
    };

    AppLogger.breadcrumbLogger = (entry) {
      if (!kDebugMode) {
        try {
          FirebaseCrashlytics.instance.log(entry);
        } catch (_) {}
      }
    };

    if (kDebugMode) {
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false);
      PlatformDispatcher.instance.onError = (error, stack) {
        _crashLog.e('Async error', error, stack);
        return true;
      };
      await initDeviceDetails();
      return;
    }

    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    await initDeviceDetails();

    FlutterError.onError = (errorDetails) {
      _crashLog.e('Flutter error', errorDetails.exception, errorDetails.stack);
      final exceptionStr = errorDetails.exception.toString();
      final stackStr = errorDetails.stack.toString();
      final isHeroLayoutError = exceptionStr.contains('RenderBox was not laid out') &&
          (stackStr.contains('_HeroFlightManifest') ||
              stackStr.contains('HeroController'));
      recordError(
        errorDetails.exception,
        errorDetails.stack,
        reason: 'FlutterError: ${errorDetails.context?.toDescription()}',
        fatal: !isHeroLayoutError,
      );
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      _crashLog.e('Async error', error, stack);
      recordError(
        error,
        stack,
        reason: 'PlatformDispatcher unhandled async error',
        fatal: true,
      );
      return true;
    };

    unawaited(_registerWithConsoleOnce());
  }

  /// Send a one-time breadcrumb log when the app is first launched.
  /// Note: Never call `recordError` here because Crashlytics registers any
  /// `recordError` as an impacted user error, heavily lowering crash-free user metrics.
  static Future<void> _registerWithConsoleOnce() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_crashlyticsActivatedKey) ?? false) return;
      await FirebaseCrashlytics.instance
          .log('App started: Debloater Crashlytics initialised');
      await prefs.setBool(_crashlyticsActivatedKey, true);
    } catch (e) {
      debugPrint('Crashlytics first-run registration failed: $e');
    }
  }
}

