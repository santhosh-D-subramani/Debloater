import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

import 'package:systemappremover/Common/Utils/logger.dart';

const _log = AppLogger('RemoteConfig');

class Config {
  static final _config = FirebaseRemoteConfig.instance;

  static const _defaultValues = {
    "helper_website": "debloater.santhoshdsubramani.in",
    "helper_yt_video": "cxZD6qPNw7U",
    "my_website": "santhoshdsubramani.in",
    "uad_api_url": defaultUadApiUrl,
    "uad_overrides_url": defaultUadOverridesUrl,
    "uad_sync_disabled": false,
    // In-app announcement (bell icon on Home). Publish a new `notification_id`
    // to show it again to users who already read the previous one.
    "notification_show": false,
    "notification_id": "",
    "notification_title": "",
    "notification_body": "",
    "notification_importance": "low", // low | medium | high
    "notification_expiry": "", // optional ISO-8601 date-time, e.g. 2026-12-31T23:59:00Z
  };

  /// Built-in address of the UAD list GitHub repository. Remote Config (`uad_api_url`)
  /// overrides it without an app update; this is what is used until the first
  /// fetch and whenever Remote Config is empty or unavailable.
  static const defaultUadApiUrl =
      'https://raw.githubusercontent.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/main/resources/assets/uad_lists.json';

  /// Built-in address of the UAD safety overrides GitHub repository. Remote Config (`uad_overrides_url`)
  /// overrides it without an app update; this is what is used until the first
  /// fetch and whenever Remote Config is empty or unavailable.
  static const defaultUadOverridesUrl =
      'https://raw.githubusercontent.com/santhosh-D-subramani/Debloater/refs/heads/main/uad_overrides.json';

  /// Bumped after Remote Config values change (a background fetch finished or
  /// a real-time update was activated) so providers/UI that cached a value can
  /// refresh themselves.
  static final ValueNotifier<int> updates = ValueNotifier<int>(0);

  /// Completes when the background fetch started by [initConfig] is done
  /// (successfully or not). Lets startup code that needs fresh values (e.g. the
  /// RevenueCat kill switch) wait for them for a bounded time without blocking
  /// the first frame.
  static Future<void> fetchDone = Future.value();

  /// Sets up Remote Config *locally* (settings, defaults, cached values) and
  /// returns quickly; the network fetch runs in the background so a slow or
  /// missing connection can never delay app startup.
  static Future<void> initConfig() async {
    if (!Platform.isAndroid) return;
    try {
      log('Initializing Remote Config settings');

      await _config.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 5),
        minimumFetchInterval:
            kDebugMode ? Duration.zero : const Duration(days: 1),
      ));

      // Defaults are set even when offline, so getters never fall back to the
      // plugin's empty defaults (e.g. show_ads == false).
      await _config.setDefaults(_defaultValues);
      log('Remote Config default values set');

      _config.onConfigUpdated.listen((event) async {
        try {
          log('Remote Config updated event received');
          await _config.activate();
          log('Remote Config activated after update');
          updates.value++;
        } on Exception catch (e, st) {
          log('Error activating remote config: $e', stackTrace: st);
        }
      }, onError: (Object error, StackTrace st) {
        log('Remote config update stream error: $error', stackTrace: st);
        _log.w('Config update stream error: $error');
      });

      fetchDone = _fetchAndActivateAsync();
    } on Exception catch (e, stack) {
      log('Remote config setup skipped/offline: $e', stackTrace: stack);
      _log.w('Remote config setup skipped/offline: $e');
    }
  }

  static Future<void> _fetchAndActivateAsync() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        log('No connection. Skipping Remote Config background fetch.');
        return;
      }
      log('Fetching and activating Remote Config in background...');
      final activated = await _config.fetchAndActivate();
      log('Remote Config fetched and activated in background: $activated');
      _log.i('Fetched (new values activated: $activated)');
      updates.value++;
    } on Exception catch (e, stack) {
      log('Remote config background fetch failed: $e', stackTrace: stack);
      _log.w('Background fetch failed: $e');
    }
  }

  static String get _docSiteUrl => _config.getString('helper_website');
  static String get _ytVidUrl => _config.getString('helper_yt_video');
  static String get _myWebsite => _config.getString('my_website');

  static String get docSiteUrl => _docSiteUrl;
  static String get ytVidUrl => _ytVidUrl;
  static String get myWebsiteUrl => _myWebsite;

  /// HTTPS URL serving the UAD list JSON (see `UadApi`).
  static String get uadApiUrl {
    final url = _config.getString('uad_api_url').trim();
    return url.isEmpty ? defaultUadApiUrl : url;
  }

  /// HTTPS URL serving custom UAD overrides/appends JSON from cloud or GitHub (see `UadApi`).
  static String get uadOverridesUrl {
    try {
      final url = _config.getString('uad_overrides_url').trim();
      return url.isEmpty ? defaultUadOverridesUrl : url;
    } catch (_) {
      return defaultUadOverridesUrl;
    }
  }

  /// Kill switch: set `uad_sync_disabled` to true in Remote Config to stop
  /// every install from downloading the list (e.g. if the endpoint is ever
  /// compromised). The cached / bundled list keeps working. Named as a
  /// "disabled" flag so a missing value means sync stays on.
  static bool get uadSyncDisabled => _config.getBool('uad_sync_disabled');

  // In-app notification (see NotificationNotifier).
  static bool get notificationShow => _config.getBool('notification_show');
  static String get notificationId => _config.getString('notification_id');
  static String get notificationTitle => _config.getString('notification_title');
  static String get notificationBody => _config.getString('notification_body');
  static String get notificationImportance =>
      _config.getString('notification_importance');
  static String get notificationExpiry => _config.getString('notification_expiry');
}
