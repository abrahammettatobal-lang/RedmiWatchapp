// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';

import '../data/database.dart';
import '../domain/models.dart';
import '../platform/channels.dart';
import 'prefs.dart';
import 'watch_api.dart';

/// Forwards OS notifications to the watch and carries replies/dismissals back.
class NotificationBridge {
  NotificationBridge({
    required this.watch,
    required this.db,
    required this.prefs,
    required this._source,
    this.onReply,
    this.onDismiss,
    this._enabled,
  });

  final WatchApi watch;
  final AppDatabase db;
  final AppPrefs prefs;
  final Stream<NotificationChange> _source;
  final Future<bool> Function(String key, String text)? onReply;
  final Future<void> Function(String key)? onDismiss;

  /// Whether forwarding is on; defaults to the phone's setting.
  final bool Function()? _enabled;

  final _keyToId = <String, int>{};
  final _idToKey = <int, String>{};
  final _lastText = <String, String>{};
  int _nextId = 1;
  StreamSubscription<NotificationChange>? _sub;
  StreamSubscription<WatchEvent>? _events;

  /// Apps whose notifications are never forwarded (our own, system noise).
  static const blockedApps = {'dev.zinarix.watch', 'mx.metta.metta_watch', 'android', 'com.android.systemui'};

  void start() {
    _sub = _source.listen((c) => _handle(c).catchError((Object _) => false));
    _events = watch.events.listen((e) async {
      switch (e) {
        case NotificationReplyFromWatch(:final notificationId, :final text):
          final key = _idToKey[notificationId];
          if (key != null) await onReply?.call(key, text);
        case NotificationDismissedOnWatch(:final notificationId):
          final key = _idToKey[notificationId];
          if (key != null) await onDismiss?.call(key);
        default:
          break;
      }
    });
  }

  Future<void> stop() async {
    await _sub?.cancel();
    await _events?.cancel();
  }

  /// Public for tests.
  Future<bool> handleForTest(NotificationChange c) => _handle(c);

  Future<bool> _handle(NotificationChange change) async {
    switch (change) {
      case NotificationRemoved(:final key):
        final id = _keyToId.remove(key);
        _lastText.remove(key);
        if (id != null) {
          _idToKey.remove(id);
          await watch.removeNotification(id);
        }
        return false;
      case NotificationPosted(:final n):
        if (!(_enabled?.call() ?? prefs.forwardNotifications)) return false;
        if (blockedApps.contains(n.appId)) return false;
        if (n.ongoing && !prefs.forwardOngoing) return false;
        if (n.title.isEmpty && n.body.isEmpty) return false;
        final text = '${n.title}\u0000${n.body}';
        if (_lastText[n.key] == text) return false; // same update re-posted (progress bars, etc.)
        if (!await db.shouldForward(n.appId, n.appName)) return false;
        _lastText[n.key] = text;
        final id = _keyToId.putIfAbsent(n.key, () => _nextId++);
        _idToKey[id] = n.key;
        await watch.showNotification(
          WatchNotification(
            id: id,
            appId: n.appId,
            appName: n.appName,
            title: _clip(n.title, 64),
            body: _clip(n.body, 512),
            when: n.when,
            quickReplies: n.replyActions.isEmpty
                ? const []
                : (prefs.quickReplies.isEmpty ? n.replyActions : prefs.quickReplies),
          ),
        );
        return true;
    }
  }

  static String _clip(String s, int max) => s.length <= max ? s : '${s.substring(0, max - 1)}…';
}
