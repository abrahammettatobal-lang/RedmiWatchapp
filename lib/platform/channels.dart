// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../domain/models.dart';

/// A notification captured from the OS (Android status bar or Windows Action Center).
class SystemNotification {
  final String key; // stable id from the OS
  final String appId;
  final String appName;
  final String title;
  final String body;
  final DateTime when;
  final bool ongoing;
  final List<String> replyActions;

  /// The notification's own buttons on the phone (Mark as read, Archive…).
  final List<String> actions;
  const SystemNotification({
    required this.key,
    required this.appId,
    required this.appName,
    required this.title,
    required this.body,
    required this.when,
    this.ongoing = false,
    this.replyActions = const [],
    this.actions = const [],
  });

  factory SystemNotification.fromMap(Map<Object?, Object?> m) => SystemNotification(
    key: m['key']! as String,
    appId: m['appId']! as String,
    appName: (m['appName'] as String?) ?? (m['appId']! as String),
    title: (m['title'] as String?) ?? '',
    body: (m['body'] as String?) ?? '',
    when: DateTime.fromMillisecondsSinceEpoch((m['when'] as num?)?.toInt() ?? 0),
    ongoing: (m['ongoing'] as bool?) ?? false,
    replyActions: ((m['replies'] as List<Object?>?) ?? const []).cast<String>(),
    actions: [for (final a in (m['actions'] as List<Object?>?) ?? const []) '$a'],
  );
}

/// The state of Android's notification listener for this app.
class ListenerStatus {
  const ListenerStatus({
    required this.access,
    required this.connected,
    required this.seen,
    this.lastSeen,
    required this.dartListening,
    required this.canPost,
  });
  factory ListenerStatus.fromMap(Map<String, Object?> m) {
    final last = (m['lastSeen'] as num?)?.toInt() ?? 0;
    return ListenerStatus(
      access: m['access'] == true,
      connected: m['connected'] == true,
      seen: (m['seen'] as num?)?.toInt() ?? 0,
      lastSeen: last > 0 ? DateTime.fromMillisecondsSinceEpoch(last) : null,
      dartListening: m['dartListening'] == true,
      canPost: m['canPost'] == true,
    );
  }
  final bool access;
  final bool connected;
  final int seen;
  final DateTime? lastSeen;
  final bool dartListening;
  final bool canPost;
}

sealed class NotificationChange {
  const NotificationChange();
}

class NotificationPosted extends NotificationChange {
  final SystemNotification n;
  const NotificationPosted(this.n);
}

class NotificationRemoved extends NotificationChange {
  final String key;
  const NotificationRemoved(this.key);
}

/// OS notifications. Android: NotificationListenerService. Windows: UserNotificationListener.
class NotificationChannel {
  static const _events = EventChannel('metta_watch/notifications');
  static const _ctl = MethodChannel('metta_watch/notifications_ctl');

  /// One subscription to the platform for the whole app, never cancelled.
  /// Each listener that cancelled used to switch the platform side off for
  /// everyone, so after a reconnect the phone's notifications could stop.
  static final _shared = StreamController<NotificationChange>.broadcast();
  static StreamSubscription<Object?>? _platform;

  Stream<NotificationChange> get changes {
    _platform ??= _events.receiveBroadcastStream().listen((e) {
      final m = e as Map<Object?, Object?>;
      _shared.add(
        m['removed'] == true
            ? NotificationRemoved(m['key']! as String)
            : NotificationPosted(SystemNotification.fromMap(m)),
      );
    }, onError: (Object e) => _shared.addError(e));
    return _shared.stream;
  }

  Future<bool> hasAccess() async => await _ctl.invokeMethod<bool>('hasAccess') ?? false;

  /// Android: whether its notification listener is connected right now.
  Future<bool> listenerConnected() async => await _ctl.invokeMethod<bool>('listenerConnected') ?? true;

  /// Android: asks for the listener to be connected again.
  Future<void> rebind() => _ctl.invokeMethod<void>('rebind');
  Future<bool> requestAccess() async => await _ctl.invokeMethod<bool>('requestAccess') ?? false;

  /// Sends a quick reply through the notification's own reply action (Android only).
  Future<bool> reply(String key, String text) async =>
      await _ctl.invokeMethod<bool>('reply', {'key': key, 'text': text}) ?? false;

  Future<void> dismiss(String key) => _ctl.invokeMethod<void>('dismiss', {'key': key});

  /// Android: switches the listener off and on so Android connects it again.
  Future<void> forceRebind() async {
    try {
      await _ctl.invokeMethod<void>('forceRebind');
    } on Object {
      // not on this platform
    }
  }

  /// Android: whether the listener has access, is connected, and how many
  /// notifications Android handed it since the app started.
  Future<ListenerStatus?> status() async {
    try {
      final m = await _ctl.invokeMapMethod<String, Object?>('status');
      return m == null ? null : ListenerStatus.fromMap(m);
    } on Object {
      return null;
    }
  }

  /// Android: posts a real notification that goes through the listener.
  /// False when the app may not post notifications.
  Future<bool> postTest(String body) async {
    try {
      return await _ctl.invokeMethod<bool>('postTest', {'body': body}) ?? false;
    } on Object {
      return false;
    }
  }

  /// The app id the Android test notification arrives with.
  static const testApp = 'dev.zinarix.watch.test';

  /// Presses one of the notification's own buttons (Android only).
  Future<bool> action(String key, int index) async {
    try {
      return await _ctl.invokeMethod<bool>('action', {'key': key, 'index': index}) ?? false;
    } on Object {
      return false;
    }
  }
}

/// Phone calls (Android only).
class CallChannel {
  static const _events = EventChannel('metta_watch/calls');
  static const _ctl = MethodChannel('metta_watch/calls_ctl');

  static bool get supported => !kIsWeb && Platform.isAndroid;

  Stream<IncomingCall> get calls => _events.receiveBroadcastStream().map((e) {
    final m = e as Map<Object?, Object?>;
    final state = switch (m['state']) {
      'ringing' => CallState.ringing,
      'active' => CallState.active,
      _ => CallState.ended,
    };
    return IncomingCall((m['number'] as String?) ?? '', contactName: m['name'] as String?, state: state);
  });

  Future<bool> requestAccess() async => await _ctl.invokeMethod<bool>('requestAccess') ?? false;
  Future<void> accept() => _ctl.invokeMethod<void>('accept');
  Future<void> reject() => _ctl.invokeMethod<void>('reject');
  Future<void> mute() => _ctl.invokeMethod<void>('mute');
}

/// Now-playing info and transport controls. Android: MediaSessionManager.
/// Windows: GlobalSystemMediaTransportControlsSessionManager.
class MediaChannel {
  /// Android (MediaSession) and Windows (media transport controls).
  static bool get supported => !kIsWeb && (Platform.isAndroid || Platform.isWindows);
  static const _events = EventChannel('metta_watch/media');
  static const _ctl = MethodChannel('metta_watch/media_ctl');

  /// One subscription to the platform for the whole app, never cancelled, as
  /// with notifications: a listener that cancelled at a reconnect could switch
  /// the platform side off, and the watch's music buttons stopped working.
  static final _shared = StreamController<MediaInfo>.broadcast();
  static StreamSubscription<Object?>? _platform;

  Stream<MediaInfo> get nowPlaying {
    _platform ??= _events.receiveBroadcastStream().listen((e) {
      final m = e as Map<Object?, Object?>;
      _shared.add(
        MediaInfo(
          title: (m['title'] as String?) ?? '',
          artist: (m['artist'] as String?) ?? '',
          album: (m['album'] as String?) ?? '',
          state: switch (m['state']) {
            'playing' => PlaybackState.playing,
            'paused' => PlaybackState.paused,
            _ => PlaybackState.stopped,
          },
          position: Duration(milliseconds: (m['positionMs'] as num?)?.toInt() ?? 0),
          duration: Duration(milliseconds: (m['durationMs'] as num?)?.toInt() ?? 0),
          volume: (m['volume'] as num?)?.toInt() ?? 50,
        ),
      );
    }, onError: (Object e) => _shared.addError(e));
    return _shared.stream;
  }

  Future<void> command(MediaCommand c) => _ctl.invokeMethod<void>('command', c.name);
}

/// Small OS services: ringing for "find phone/PC", locking the PC, keeping
/// the connection alive in the background, autostart, tray.
class SystemChannel {
  static const _ctl = MethodChannel('metta_watch/system');

  Future<void> startRinging() => _ctl.invokeMethod<void>('startRinging');

  /// The phone's time zone id, like America/Mexico_City; null where the
  /// platform can't tell.
  Future<String?> timeZoneId() async {
    try {
      return await _ctl.invokeMethod<String>('timeZoneId');
    } on Object {
      return null;
    }
  }

  /// Minutes the phone's clock is ahead of UTC right now (-360 in Mexico
  /// City), as Android reports it; null where the platform can't tell.
  Future<int?> utcOffsetMinutes() async {
    try {
      return await _ctl.invokeMethod<int>('utcOffsetMinutes');
    } on Object {
      return null;
    }
  }

  Future<void> stopRinging() => _ctl.invokeMethod<void>('stopRinging');

  /// Windows: LockWorkStation. Android: no-op.
  Future<void> lockComputer() => _ctl.invokeMethod<void>('lock');

  /// Android: foreground service that keeps Bluetooth alive. Windows: no-op.
  Future<void> setBackgroundService(bool on) => _ctl.invokeMethod<void>('background', on);

  /// Windows: start with Windows (HKCU Run key). Android: no-op.
  Future<void> setAutostart(bool on) => _ctl.invokeMethod<void>('autostart', on);

  /// Sends a key press to the OS (Windows: SendInput). Used by watch shortcuts.
  Future<void> sendKey(String key) => _ctl.invokeMethod<void>('sendKey', key);

  /// Seconds since the last keyboard/mouse input (Windows) or screen-on time (Android).
  Future<int> idleSeconds() async => await _ctl.invokeMethod<int>('idleSeconds') ?? 0;

  /// Whether the OS is in Do Not Disturb / Focus mode.
  Future<bool> focusModeOn() async => await _ctl.invokeMethod<bool>('focusMode') ?? false;
}
