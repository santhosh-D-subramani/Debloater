import 'dart:collection';

import 'package:flutter/foundation.dart';

const int _maxLogMessageLength = 500;
const String _redactedValue = '[REDACTED]';

final RegExp _authorizationBearerPattern = RegExp(
  r'\bAuthorization\b\s*[:=]\s*Bearer\s+[A-Za-z0-9._~+/\-]+=*',
  caseSensitive: false,
);

final RegExp _genericSensitiveKeyValuePattern = RegExp(
  r'\b(access[_\s-]?token|refresh[_\s-]?token|id[_\s-]?token|client[_\s-]?secret|authorization|password|api[_\s-]?key)\b(\s*[:=]\s*)(?!Bearer\s)([^\s,;]+)',
  caseSensitive: false,
);

final RegExp _sensitiveQueryPattern = RegExp(
  r'([?&](?:access_token|refresh_token|id_token|token|client_secret|api_key|apikey|password)=)[^&\s]+',
  caseSensitive: false,
);

final RegExp _bearerTokenPattern = RegExp(
  r'\bBearer\s+[A-Za-z0-9._~+/\-]+=*',
  caseSensitive: false,
);

String _truncateLogText(String value, {int maxLength = _maxLogMessageLength}) {
  if (value.length <= maxLength) return value;
  return '${value.substring(0, maxLength)}...[truncated]';
}

/// Masks tokens, keys and passwords so they never end up in a log a user might
/// share. Applied to every entry as it is added.
String redactSensitiveText(String value) {
  var redacted = value;

  redacted = redacted.replaceAllMapped(_authorizationBearerPattern, (_) {
    return 'Authorization: Bearer $_redactedValue';
  });

  redacted =
      redacted.replaceAllMapped(_genericSensitiveKeyValuePattern, (match) {
    final key = match.group(1) ?? '';
    final delimiter = match.group(2) ?? '=';
    return '$key$delimiter$_redactedValue';
  });

  redacted = redacted.replaceAllMapped(_sensitiveQueryPattern, (match) {
    final prefix = match.group(1) ?? '';
    return '$prefix$_redactedValue';
  });

  redacted = redacted.replaceAllMapped(_bearerTokenPattern, (_) {
    return 'Bearer $_redactedValue';
  });

  return redacted;
}

class LogEntry {
  final DateTime timestamp;
  final String level; // DEBUG | INFO | WARN | ERROR | FATAL
  final String tag;
  final String message;
  final String? error;

  LogEntry({
    required this.timestamp,
    required this.level,
    required this.tag,
    required this.message,
    this.error,
  });

  String get formattedTime {
    final h = timestamp.hour.toString().padLeft(2, '0');
    final m = timestamp.minute.toString().padLeft(2, '0');
    final s = timestamp.second.toString().padLeft(2, '0');
    final ms = timestamp.millisecond.toString().padLeft(3, '0');
    return '$h:$m:$s.$ms';
  }

  @override
  String toString() {
    final errorPart = error != null ? ' | $error' : '';
    return '[$formattedTime] [$level] [$tag] $message$errorPart';
  }
}

/// In-memory ring buffer of recent app events, shown on the Logs screen and
/// included in the diagnostic report. It exists so a bug report from a release
/// build has something to attach (there is no logcat). Nothing is persisted or
/// sent anywhere, and every entry is redacted on the way in.
class LogBuffer extends ChangeNotifier {
  static final LogBuffer _instance = LogBuffer._internal();
  factory LogBuffer() => _instance;
  LogBuffer._internal();

  static const int maxEntries = 500;
  final Queue<LogEntry> _entries = Queue<LogEntry>();

  List<LogEntry> get entries => _entries.toList();
  int get length => _entries.length;

  void add(LogEntry entry) {
    final message = _truncateLogText(redactSensitiveText(entry.message));
    final error = entry.error == null
        ? null
        : _truncateLogText(redactSensitiveText(entry.error!));

    if (_entries.length >= maxEntries) _entries.removeFirst();
    _entries.add(LogEntry(
      timestamp: entry.timestamp,
      level: entry.level,
      tag: entry.tag,
      message: message,
      error: error,
    ));
    notifyListeners();
  }

  void clear() {
    _entries.clear();
    notifyListeners();
  }

  /// Entries matching [level] ('ALL' or null = any) and a case-insensitive
  /// [search] over message, tag and error.
  List<LogEntry> filter({String? level, String? search}) {
    final searchLower = search?.toLowerCase() ?? '';
    return _entries.where((entry) {
      if (level != null && level != 'ALL' && entry.level != level) return false;
      if (searchLower.isEmpty) return true;
      return entry.message.toLowerCase().contains(searchLower) ||
          entry.tag.toLowerCase().contains(searchLower) ||
          (entry.error?.toLowerCase().contains(searchLower) ?? false);
    }).toList();
  }
}

typedef ErrorReporter = void Function(
  String tag,
  String message,
  Object? error,
  StackTrace? stackTrace,
);

typedef BreadcrumbLogger = void Function(String entry);

/// Tagged logger that writes to [LogBuffer] (and to the console in debug).
///
/// ```dart
/// final _log = AppLogger('Removal');
/// _log.i('Removed $package');
/// _log.e('pm uninstall failed', error, stackTrace);
/// ```
class AppLogger {
  final String _tag;
  const AppLogger(this._tag);

  /// Global hook called whenever an error is logged via [e].
  static ErrorReporter? errorReporter;

  /// Global hook called for every log line to feed into Crashlytics breadcrumbs.
  static BreadcrumbLogger? breadcrumbLogger;

  void _add(String level, String message, {String? error}) {
    if (kDebugMode) {
      debugPrint('[$_tag] $level: $message${error == null ? '' : ' | $error'}');
    }
    final entry = LogEntry(
      timestamp: DateTime.now(),
      level: level,
      tag: _tag,
      message: message,
      error: error,
    );
    LogBuffer().add(entry);
    breadcrumbLogger?.call(entry.toString());
  }

  void d(String message) => _add('DEBUG', message);
  void i(String message) => _add('INFO', message);
  void w(String message) => _add('WARN', message);

  void e(String message, [Object? error, StackTrace? stackTrace]) {
    _add('ERROR', message, error: error?.toString());
    if (kDebugMode && stackTrace != null) debugPrint(stackTrace.toString());
    if (_tag != 'Uncaught') {
      errorReporter?.call(_tag, message, error, stackTrace ?? StackTrace.current);
    }
  }
}
