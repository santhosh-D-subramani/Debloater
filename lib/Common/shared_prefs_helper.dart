import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_riverpod/shared_preferences_riverpod.dart';

class SharedPrefsHelper {
  static late SharedPreferences prefs;

  SharedPrefsHelper._();

  static Future<SharedPrefsHelper> init() async {
    prefs = await SharedPreferences.getInstance();
    return SharedPrefsHelper._();
  }

  static final isOnBoardingCompletedPrefProvider = createPrefProvider<bool>(
    prefs: (_) => prefs,
    prefKey: "isOnBoardingCompletedBoolValue",
    defaultValue: false,
  );

  static final hasConnectedShizukuOncePrefProvider = createPrefProvider<bool>(
    prefs: (_) => prefs,
    prefKey: "hasConnectedShizukuOnceBoolValue",
    defaultValue: false,
  );

  static final isHistoryNoticeDismissedPrefProvider = createPrefProvider<bool>(
    prefs: (_) => prefs,
    prefKey: "isHistoryNoticeDismissedBoolValue",
    defaultValue: false,
  );

  static final isWarningDismissedPrefProvider = createPrefProvider<bool>(
    prefs: (_) => prefs,
    prefKey: "isWarningDismissedBoolValue",
    defaultValue: false,
  );

  static final hasDeletedAppOncePrefProvider = createPrefProvider<bool>(
    prefs: (_) => prefs,
    prefKey: "hasDeletedAppOnceBoolValue",
    defaultValue: false,
  );

  static final isNonRecommendedWarningDismissedPrefProvider =
      createPrefProvider<bool>(
    prefs: (_) => prefs,
    prefKey: "isNonRecommendedWarningDismissedBoolValue",
    defaultValue: false,
  );

  static bool get isOnBoardingCompleted =>
      prefs.getBool("isOnBoardingCompletedBoolValue") ?? false;

  static bool get hasConnectedShizukuOnce =>
      prefs.getBool("hasConnectedShizukuOnceBoolValue") ?? false;

  static bool get isWarningDismissed =>
      prefs.getBool("isWarningDismissedBoolValue") ?? false;

  static Future<void> setWarningDismissed(bool value) async {
    await prefs.setBool("isWarningDismissedBoolValue", value);
  }

  static bool get isNonRecommendedWarningDismissed =>
      prefs.getBool("isNonRecommendedWarningDismissedBoolValue") ?? false;

  static Future<void> setNonRecommendedWarningDismissed(bool value) async {
    await prefs.setBool("isNonRecommendedWarningDismissedBoolValue", value);
  }

  static bool get hasDeletedAppOnce =>
      (prefs.getBool("hasDeletedAppOnceBoolValue") ?? false) ||
      ((prefs.getStringList('copiedTexts')?.isNotEmpty) ?? false);

  static Future<void> markAppDeletedOnce() async {
    if (!hasDeletedAppOnce) {
      await prefs.setBool("hasDeletedAppOnceBoolValue", true);
    }
  }

  /// Permanently records that Shizuku was verified running and permitted at least once.
  static Future<void> markShizukuConnectedOnce() async {
    if (!hasConnectedShizukuOnce) {
      await prefs.setBool("hasConnectedShizukuOnceBoolValue", true);
    }
  }
}
