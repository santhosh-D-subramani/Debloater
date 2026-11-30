import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:device_apps_ng/device_apps_ng.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/common.dart';

import '../../Common/Utils/logger.dart';
import '../../Common/firebase.dart';
import '../../Common/shared_prefs_helper.dart';
import 'Child Pages/History/history_provider.dart';
import 'Service/uad_api.dart';
import 'Service/uad_model.dart';

const _log = AppLogger('HomeProvider');

final isTodaySasukeDayProvider = Provider<bool>((ref) {
  final today = DateTime.now();
  return today.month == 7 && today.day == 23;
});
final bottomNavVisibleProvider = StateProvider<bool>((ref) => true);
final homeBottomNavIndexProvider = StateProvider<int>((ref) => 0);
final homeFilterOverrideProvider = StateProvider<String?>((ref) => null);
final isLoadingProvider = StateProvider<bool>((ref) => false);
final appsLoadErrorProvider = StateProvider<String?>((ref) => null);
final systemAppsProvider =
    StateNotifierProvider<SystemAppsNotifier, List<Application>>((ref) {
  return SystemAppsNotifier(ref);
});

/// System apps previously uninstalled through this app that are not currently
/// present on the device (user 0).
final uninstalledAppsProvider = Provider<List<Application>>((ref) {
  final history = ref.watch(copiedHistoryListProvider);
  final installedApps = ref.watch(systemAppsProvider);
  final installedPackages = {for (final a in installedApps) a.packageName};

  final seen = <String>{};
  final uninstalled = <Application>[];

  // Go newest first so the latest display name is used
  for (var i = history.length - 1; i >= 0; i--) {
    for (final app in history[i].appList) {
      if (!installedPackages.contains(app.packageName) &&
          seen.add(app.packageName)) {
        uninstalled.add(Application.fromMap({
          'app_name': app.appName.isNotEmpty ? app.appName : app.packageName,
          'apk_file_path': '',
          'package_name': app.packageName,
          'version_name': '',
          'version_code': 0,
          'data_dir': '',
          'system_app': true,
          'install_time': 0,
          'update_time': 0,
          'category': ApplicationCategory.undefined,
          'is_enabled': false,
        }));
      }
    }
  }
  return uninstalled;
});

final isUninstalledPackageProvider =
    Provider.family<bool, String>((ref, packageName) {
  final uninstalled = ref.watch(uninstalledAppsProvider);
  return uninstalled.any((a) => a.packageName == packageName);
});

final systemAppsSelectionProvider =
    StateProvider<List<Application>>((ref) => []);
final selectedChipFilterProvider = StateProvider<String?>((ref) => null);
final appIconProvider =
    FutureProvider.family<Uint8List?, String>((ref, packageName) async {
  try {
    // DeviceApps.getApp(packageName, true) returns ApplicationWithIcon on Android
    final app = await DeviceApps.getApp(packageName, true);
    if (app is ApplicationWithIcon) {
      return app.icon;
    }
    return null;
  } catch (e, st) {
    _log.e('Failed to load app icon for $packageName', e, st);
    return null;
  }
});

final uadListProvider = FutureProvider<List<UadModel>>((ref) async {
  try {
    final prefs = SharedPrefsHelper.prefs;
    final api = UadApi();
    // A. Fire the background sync (Fire-and-forget)
    // We do NOT await this, so the UI loads instantly.
    api.syncWithCloud(prefs);

    // B. Return the local data immediately
    return await api.getList(prefs);
  } catch (e, st) {
    _log.e('Failed to load UAD list in uadListProvider', e, st);
    return [];
  }
});

/// package name -> UAD removal category ("Recommended", "Unsafe", ...).
///
/// Built once per list load so widgets can look packages up in O(1) instead of
/// rebuilding a 2,400-entry map on every rebuild.
final uadRemovalMapProvider = Provider<Map<String, String>>((ref) {
  final list = ref.watch(uadListProvider).valueOrNull;
  if (list == null) return const {};
  return {for (final item in list) item.id: item.removal};
});

/// package name -> UAD source list ("Oem", "Google", "Aosp", "Carrier",
/// "Misc", "Pending"). The single "Realme" entry is folded into "Oem".
final uadSourceMapProvider = Provider<Map<String, String>>((ref) {
  final list = ref.watch(uadListProvider).valueOrNull;
  if (list == null) return const {};
  return {
    for (final item in list) item.id: item.list == 'Realme' ? 'Oem' : item.list,
  };
});

/// Source lists offered by the filter sheet, in display order.
const uadSources = ['Oem', 'Google', 'Aosp', 'Carrier', 'Misc', 'Pending'];

/// Source filter for the Home list: 'All' or one of [uadSources].
final sourceFilterProvider = StateProvider<String>((ref) => 'All');

enum HomeSort { name, risk }

final homeSortProvider = StateProvider<HomeSort>((ref) => HomeSort.name);

/// Sort position of a removal category: safest first, unknown last.
int riskRank(String? removal) {
  switch (removal) {
    case 'Recommended':
      return 0;
    case 'Advanced':
      return 1;
    case 'Expert':
      return 2;
    case 'Unsafe':
      return 3;
    case 'CantUninstall':
      return 4;
    default:
      return 5;
  }
}

class SystemAppsNotifier extends StateNotifier<List<Application>> {
  SystemAppsNotifier(this._ref) : super([]);
  final Ref _ref;
  bool _isFetching = false;

  /// Fetch installed applications.
  /// - [includeSystemApps] forwarded to DeviceApps.getInstalledApplications
  /// - [force] bypasses the guard and always re-fetches
  Future<void> fetchApps(bool includeSystemApps, {bool force = false}) async {
    if (!force && (state.isNotEmpty || _isFetching)) {
      log('fetchApps: skipped (state.isNotEmpty=${state.isNotEmpty}, _isFetching=$_isFetching)');
      return;
    }

    _isFetching = true;
    final errorNotifier = _ref.read(appsLoadErrorProvider.notifier);
    errorNotifier.state = null;

    final stopwatch = Stopwatch()..start();
    try {
      log('🔄 Starting to fetch apps...');
      final fetchStart = DateTime.now();
      final List<Application> appsList = Platform.isAndroid
          ? await DeviceApps.getInstalledApplications(
              includeSystemApps: includeSystemApps,
              includeAppIcons: false,
            ).timeout(const Duration(seconds: 60))
          : appsDataOffline;
      final fetchEnd = DateTime.now();
      log('📱 Fetched ${appsList.length} apps in ${fetchEnd.difference(fetchStart).inMilliseconds}ms');
      final filterStart = DateTime.now();
      if (!mounted) return;
      state = appsList.where((app) => app.systemApp).toList();
      final filterEnd = DateTime.now();
      log('🔍 Filtered to ${state.length} system apps in ${filterEnd.difference(filterStart).inMilliseconds}ms');

      stopwatch.stop();
      log('✅ Total time: ${stopwatch.elapsedMilliseconds}ms (${(stopwatch.elapsedMilliseconds / 1000).toStringAsFixed(2)}s)');
      if (errorNotifier.mounted) {
        errorNotifier.state = null;
      }
    } on TimeoutException catch (e) {
      stopwatch.stop();
      _log.w('Timeout fetching installed apps after 30s: $e');
      if (errorNotifier.mounted) {
        errorNotifier.state = 'timeout';
      }
      unawaited(FirebaseHelper.recordAppsLoadFailure(
        message: 'Timeout fetching installed apps after 30s',
        isTimeout: true,
        durationMs: stopwatch.elapsedMilliseconds,
      ));
    } catch (e, st) {
      stopwatch.stop();
      _log.e('Failed to fetch installed apps', e, st);
      if (errorNotifier.mounted) {
        errorNotifier.state = e.toString();
      }
      unawaited(FirebaseHelper.recordAppsLoadFailure(
        message: e.toString(),
        isTimeout: false,
        durationMs: stopwatch.elapsedMilliseconds,
      ));
    } finally {
      _isFetching = false;
    }
  }

  Future<ApplicationWithIcon?> getAppWithIcon(String packageName) async {
    try {
      return await DeviceApps.getApp(packageName, true) as ApplicationWithIcon?;
    } catch (e, st) {
      _log.e('Failed to get icon for $packageName', e, st);
      return null;
    }
  }

  void clear() {
    state = [];
  }
}
