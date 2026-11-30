import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/remote_config.dart';
import 'package:systemappremover/Common/shared_prefs_helper.dart';

class NotificationState {
  final bool hasActiveNotification;
  final bool isUnread;
  final String id;
  final String title;
  final String body;
  final String importance; // 'low', 'medium', 'high'
  final String expiry;

  const NotificationState({
    required this.hasActiveNotification,
    required this.isUnread,
    required this.id,
    required this.title,
    required this.body,
    required this.importance,
    required this.expiry,
  });

  NotificationState copyWith({bool? isUnread}) {
    return NotificationState(
      hasActiveNotification: hasActiveNotification,
      isUnread: isUnread ?? this.isUnread,
      id: id,
      title: title,
      body: body,
      importance: importance,
      expiry: expiry,
    );
  }
}

/// Reads the in-app announcement from Remote Config (`notification_*` keys) and
/// tracks whether the user has opened it. Re-reads whenever Remote Config
/// changes, so a newly published message shows up without restarting the app.
class NotificationNotifier extends StateNotifier<NotificationState> {
  static const _lastSeenKey = 'last_seen_notification_id';

  NotificationNotifier() : super(_read()) {
    Config.updates.addListener(refresh);
  }

  static NotificationState _read() {
    String id = '', title = '', body = '', importance = 'low', expiry = '';
    var show = false;
    try {
      show = Config.notificationShow;
      id = Config.notificationId;
      title = Config.notificationTitle;
      body = Config.notificationBody;
      importance = Config.notificationImportance;
      expiry = Config.notificationExpiry;
    } catch (_) {
      // Remote Config unavailable (e.g. Firebase failed to start): no message.
    }

    return evaluate(
      show: show,
      id: id,
      title: title,
      body: body,
      importance: importance,
      expiry: expiry,
      lastSeenId:
          show ? SharedPrefsHelper.prefs.getString(_lastSeenKey) ?? '' : '',
      now: DateTime.now(),
    );
  }

  /// Pure decision logic (no Remote Config / prefs access) so it can be tested.
  @visibleForTesting
  static NotificationState evaluate({
    required bool show,
    required String id,
    required String title,
    required String body,
    required String importance,
    required String expiry,
    required String lastSeenId,
    required DateTime now,
  }) {
    var hasActive = show && id.isNotEmpty && title.isNotEmpty;

    // An unparseable expiry is ignored (the message stays visible).
    if (hasActive && expiry.isNotEmpty) {
      final expiryDate = DateTime.tryParse(expiry);
      if (expiryDate != null && expiryDate.isBefore(now)) {
        hasActive = false;
      }
    }

    return NotificationState(
      hasActiveNotification: hasActive,
      isUnread: hasActive && lastSeenId != id,
      id: id,
      title: title,
      body: body,
      importance: importance,
      expiry: expiry,
    );
  }

  void refresh() => state = _read();

  void markAsRead() {
    if (state.hasActiveNotification && state.isUnread) {
      SharedPrefsHelper.prefs.setString(_lastSeenKey, state.id);
      state = state.copyWith(isUnread: false);
    }
  }

  @override
  void dispose() {
    Config.updates.removeListener(refresh);
    super.dispose();
  }
}

final notificationProvider =
    StateNotifierProvider<NotificationNotifier, NotificationState>((ref) {
  return NotificationNotifier();
});
