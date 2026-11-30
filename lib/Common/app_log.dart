import 'Utils/logger.dart';

/// Untagged event log used across the app (removals, restores, Shizuku
/// problems). Entries go into the shared [LogBuffer], so they appear on the
/// Logs screen and in the diagnostic report. For level/tag control use
/// [AppLogger] directly.
class AppLog {
  AppLog._();

  static const _log = AppLogger('App');

  /// How many recent events are kept (shared with the whole [LogBuffer]).
  static const int maxLines = LogBuffer.maxEntries;

  static void add(String message) => _log.i(message);

  static List<String> get lines =>
      LogBuffer().entries.map((e) => e.toString()).toList();

  static void clear() => LogBuffer().clear();
}
