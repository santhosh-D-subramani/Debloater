import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Common/Utils/logger.dart';
import '../../../../Common/shared_prefs_helper.dart';
import '../../Service/removal_service.dart';
import 'Model/apps_modal.dart';
import 'Model/history_modal.dart';

const _log = AppLogger('HistoryProvider');

final copiedHistoryListProvider =
    StateNotifierProvider<CopiedHistoryNotifier, List<HistoryModel>>((ref) {
  return CopiedHistoryNotifier();
});

final currentTabIndexProvider = StateProvider<int>((ref) {
  return 0;
});

class CopiedHistoryNotifier extends StateNotifier<List<HistoryModel>> {
  CopiedHistoryNotifier() : super([]) {
    _initialLoad = loadCopiedTexts();
  }

  /// Every write waits for this. The provider is created lazily, so the first
  /// caller can be a removal that finishes before the stored history has been
  /// read; without waiting, that write would replace the stored history with
  /// just the new record.
  late final Future<void> _initialLoad;

  static const _prefsKey = 'copiedTexts';

  /// Oldest runs are dropped past this many, so the history can't grow the
  /// SharedPreferences blob without bound.
  static const maxEntries = 200;

  Future<void> loadCopiedTexts() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      final List<String> jsonStringList = prefs.getStringList(_prefsKey) ?? [];

      state = jsonStringList
          .map((jsonString) {
            try {
              Map<String, dynamic> json = jsonDecode(jsonString);
              return HistoryModel.fromJson(json);
            } catch (e, st) {
              _log.e('Failed to decode history JSON: $e', e, st);
              return null;
            }
          })
          .whereType<HistoryModel>()
          .toList();

      // Entries from older versions embedded a base64 icon per app. They're
      // dropped on load; rewrite once so the stored blob shrinks.
      if (jsonStringList.any((s) => s.contains('"icon"'))) {
        await _persist();
      }

      if (state.isNotEmpty) {
        unawaited(SharedPrefsHelper.markShizukuConnectedOnce());
        unawaited(SharedPrefsHelper.markAppDeletedOnce());
      }
    } catch (e, st) {
      _log.e('Failed to load history from SharedPreferences', e, st);
    }
  }

  Future<void> _persist() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _prefsKey,
        state.map((history) => jsonEncode(history.toJson())).toList(),
      );
    } catch (e, st) {
      _log.e('Failed to persist history to SharedPreferences', e, st);
    }
  }

  /// Records a user's app selection session so that even if the user leaves
  /// the Analyse/Review screen without completing removal, their selected apps
  /// are preserved in History and can be reopened to delete anytime.
  Future<void> addSelectionRecord(
    List<AppsModel> apps, {
    RemovalMethod method = RemovalMethod.uninstall,
  }) async {
    try {
      if (apps.isEmpty) return;
      await _initialLoad;
      if (!mounted) return;

      // Avoid creating duplicate entries if the latest history row contains
      // identical packages and was recorded within the last 2 minutes.
      if (state.isNotEmpty) {
        final last = state.last;
        final lastPackages = last.appList.map((a) => a.packageName).toSet();
        final newPackages = apps.map((a) => a.packageName).toSet();
        if (lastPackages.length == newPackages.length &&
            lastPackages.containsAll(newPackages) &&
            DateTime.now().difference(last.copiedTime).inMinutes < 2) {
          return;
        }
      }

      final record = HistoryModel(
        apps.map((a) => method.removeCommand(a.packageName)).join(' && '),
        List.of(apps),
        DateTime.now(),
        method: 'selected',
        failedCount: 0,
      );
      final next = [...state, record];
      state = next.length > maxEntries
          ? next.sublist(next.length - maxEntries)
          : next;
      await _persist();
    } catch (e, st) {
      _log.e('Failed to add selection record to history', e, st);
    }
  }

  /// Records a removal run that actually happened.
  ///
  /// [removed] are the apps that came off the device; [failedCount] how many
  /// of the run's apps could not be removed. If the most recent entry was a
  /// selection session for these packages, updates that entry in-place.
  Future<void> addRemovalRecord(
    RemovalMethod method,
    List<AppsModel> removed, {
    int failedCount = 0,
  }) async {
    try {
      if (removed.isEmpty) return;
      await _initialLoad;
      if (!mounted) return;
      final record = HistoryModel(
        removed.map((a) => method.removeCommand(a.packageName)).join(' && '),
        List.of(removed),
        DateTime.now(),
        method: method.name,
        failedCount: failedCount,
      );

      // If the latest history entry was a selection session containing these packages
      // recorded recently, update it in-place with the completed removal outcome.
      List<HistoryModel> next;
      if (state.isNotEmpty) {
        final last = state.last;
        final isSelectionSession = last.method == 'selected';
        final lastPackages = last.appList.map((a) => a.packageName).toSet();
        final removedPackages = removed.map((a) => a.packageName).toSet();
        final isRecentSession = isSelectionSession &&
            DateTime.now().difference(last.copiedTime).inMinutes < 30 &&
            (lastPackages.containsAll(removedPackages) ||
                removedPackages.containsAll(lastPackages));

        if (isRecentSession) {
          next = [...state.sublist(0, state.length - 1), record];
        } else {
          next = [...state, record];
        }
      } else {
        next = [...state, record];
      }

      state = next.length > maxEntries
          ? next.sublist(next.length - maxEntries)
          : next;
      await _persist();
    } catch (e, st) {
      _log.e('Failed to add removal record to history', e, st);
    }
  }

  Future<void> removePackageFromHistories(String packageName) async {
    try {
      await _initialLoad;
      if (!mounted) return;
      state = state
          .map((history) {
            final filteredApps = history.appList
                .where((a) => a.packageName != packageName)
                .toList();
            return HistoryModel(history.command, filteredApps, history.copiedTime,
                method: history.method, failedCount: history.failedCount);
          })
          .where((h) => h.appList.isNotEmpty)
          .toList();
      await _persist();
    } catch (e, st) {
      _log.e('Failed to remove package from histories: $packageName', e, st);
    }
  }

  Future<void> deleteCopiedText(HistoryModel item) async {
    try {
      await _initialLoad;
      if (!mounted) return;
      state = state.where((history) => history != item).toList();
      await _persist();
    } catch (e, st) {
      _log.e('Failed to delete history item', e, st);
    }
  }

  Future<void> clearCopiedText() async {
    try {
      await _initialLoad;
      if (!mounted) return;
      state = [];
      await _persist();
    } catch (e, st) {
      _log.e('Failed to clear copied history', e, st);
    }
  }
}
