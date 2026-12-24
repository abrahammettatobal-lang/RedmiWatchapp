// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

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
    this.onLog,
    this.onAction,
    this.onAsk,
  });

  /// Answers a question typed on the watch's Claude screen. Only the device
  /// that talks to the watch sets it.
  final Future<String> Function(String question, {required bool fresh})? onAsk;

  /// Presses one of the notification's own buttons on the phone.
  final Future<bool> Function(String key, int index)? onAction;

  /// Lines for the app's log: what was passed to the watch, and why not.
  final void Function(String line)? onLog;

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
  // Ids start somewhere new each time, so a reconnect never reuses one the
  // watch still holds for an older notification (it would only update that
  // one, quietly). They stay under 0x1000000, below the PC's range.
  int _nextId = firstId(DateTime.now());
  int _takeId() {
    final id = _nextId;
    _nextId = id >= 0xFFFFFF ? 1 : id + 1;
    return id;
  }

  static int firstId(DateTime now) => ((now.millisecondsSinceEpoch ~/ 1000) & 0xFFFFFF) | 1;
  StreamSubscription<NotificationChange>? _sub;
  StreamSubscription<WatchEvent>? _events;

  /// The Zinarix Watch quick app on the watch: a mailbox of the latest
  /// notifications where messages can be answered.
  static const inboxApp = 'dev.zinarix.watchbox';
  static const inboxSize = 30;
  final _inbox = <InboxItem>[];
  List<InboxItem> get inbox => List.unmodifiable(_inbox);

  /// Apps whose notifications are never forwarded (our own, system noise).
  static const blockedApps = {'dev.zinarix.watch', 'mx.metta.metta_watch', 'android', 'com.android.systemui'};

  void start() {
    _sub = _source.listen((c) => _handle(c).catchError((Object _) => false));
    _events = watch.events.listen((e) => unawaited(_onWatchEvent(e)));
  }

  Future<void> _onWatchEvent(WatchEvent e) async {
    try {
      switch (e) {
        case NotificationReplyFromWatch(:final notificationId, :final text):
          final key = _idToKey[notificationId];
          final ok = key != null && (await onReply?.call(key, text) ?? false);
          onLog?.call(
            ok
                ? 'Mandé tu respuesta desde el reloj.'
                : key == null
                ? 'El reloj mandó una respuesta, pero ya no encuentro el mensaje original.'
                : 'El reloj mandó una respuesta, pero la app del mensaje no la aceptó.',
          );
        case NotificationDismissedOnWatch(:final notificationId):
          final key = _idToKey[notificationId];
          if (key != null) await onDismiss?.call(key);
        case OpenOnPhoneRequested(:final notificationId):
          onLog?.call('En el reloj tocaste "Abrir en el teléfono"; lo abro en el buzón del reloj.');
          await openInInbox(notificationId);
        case WatchAppMessage(:final app, :final payload) when app == inboxApp:
          await handleInboxMessage(payload);
        default:
          break;
      }
    } on Object catch (err) {
      onLog?.call('No pude atender lo que mandó el reloj: $err');
    }
  }

  Future<void> stop() async {
    await _sub?.cancel();
    await _events?.cancel();
  }

  /// Public for tests.
  Future<bool> handleForTest(NotificationChange c) => _handle(c);

  /// What happened to the last notification seen, for the test and the
  /// Notifications page: when it came and, if it wasn't passed on, why.
  int received = 0;
  int forwarded = 0;
  DateTime? lastReceived;
  ({DateTime at, String? skipped})? lastTest;

  Future<bool> _handle(NotificationChange change) async {
    if (change is NotificationPosted) {
      received++;
      lastReceived = DateTime.now();
    }
    bool r;
    try {
      r = await _handleInner(change);
    } on Object catch (e) {
      _lastSkip = 'no la pude mandar al reloj ($e)';
      onLog?.call('No pude mandar un aviso al reloj: $e');
      r = false;
    }
    if (change is NotificationPosted && change.n.appId == NotificationChannel.testApp) {
      lastTest = (at: DateTime.now(), skipped: r ? null : (_lastSkip ?? 'no sé por qué'));
    }
    if (r) forwarded++;
    return r;
  }

  String? _lastSkip;

  /// The bridge runs for days; old keys are let go so memory stays small.
  static const _maxKeys = 500;
  void _trim() {
    while (_lastText.length > _maxKeys) {
      _lastText.remove(_lastText.keys.first);
    }
    while (_keyToId.length > _maxKeys) {
      final k = _keyToId.keys.first;
      final id = _keyToId.remove(k);
      if (id != null && !_inbox.any((i) => i.id == id)) _idToKey.remove(id);
    }
    while (_idToKey.length > _maxKeys * 2) {
      _idToKey.remove(_idToKey.keys.first);
    }
  }

  Future<bool> _handleInner(NotificationChange change) async {
    _lastSkip = null;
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
        final from = n.appName.isEmpty ? n.appId : n.appName;
        if (!(_enabled?.call() ?? prefs.forwardNotifications)) {
          _lastSkip = '"Enviar notificaciones" está apagado';
          onLog?.call('No pasé el aviso de $from: el envío de notificaciones está apagado.');
          return false;
        }
        if (blockedApps.contains(n.appId)) return false;
        if (n.ongoing && !prefs.forwardOngoing) {
          _lastSkip = 'es una notificación fija';
          return false;
        }
        if (n.title.isEmpty && n.body.isEmpty) return false;
        final text = '${n.title}\u0000${n.body}';
        if (_lastText[n.key] == text) {
          _lastSkip = 'era igual a la anterior';
          return false; // same update re-posted (progress bars, etc.)
        }
        if (!await db.shouldForward(n.appId, n.appName)) {
          _lastSkip = 'esa app está apagada en Notificaciones';
          onLog?.call('No pasé el aviso de $from: esa app está apagada en Notificaciones.');
          return false;
        }
        _lastText[n.key] = text;
        _trim();
        final id = _keyToId.putIfAbsent(n.key, _takeId);
        _idToKey[id] = n.key;
        await watch.showNotification(
          WatchNotification(
            id: id,
            appId: n.appId,
            appName: n.appName,
            title: _clip(n.title, 64),
            body: _clip(n.body, 512),
            when: n.when,
            osKey: n.key,
            quickReplies: n.replyActions.isEmpty
                ? const []
                : (prefs.quickReplies.isEmpty ? n.replyActions : prefs.quickReplies),
          ),
        );
        onLog?.call(
          'Le pasé al reloj un aviso de $from'
          '${n.replyActions.isEmpty ? '' : ' (se puede contestar)'}.',
        );
        _remember(
          InboxItem(
            id: id,
            app: n.appName,
            title: _clip(n.title, 64),
            body: _clip(n.body, 300),
            when: n.when,
            canReply: n.replyActions.isNotEmpty,
            actions: n.actions,
          ),
        );
        return true;
    }
  }

  /// Sends a test notification straight to the watch, the same way a phone
  /// notification goes, without the on/off switches or the app list.
  Future<void> sendTest({DateTime? now}) async {
    final when = now ?? DateTime.now();
    final id = _takeId();
    final hh = '${when.hour.toString().padLeft(2, '0')}:${when.minute.toString().padLeft(2, '0')}';
    const title = 'Prueba de Zinarix Watch';
    final body = 'Si ves esto en tu reloj, los avisos llegan bien ($hh).';
    await watch.showNotification(
      WatchNotification(
        id: id,
        appId: 'dev.zinarix.watch',
        appName: 'Zinarix Watch',
        title: title,
        body: body,
        when: when,
        osKey: '0|dev.zinarix.watch|$id|null|0',
      ),
    );
    _remember(InboxItem(id: id, app: 'Zinarix Watch', title: title, body: body, when: when));
    onLog?.call('Mandé un aviso de prueba al reloj.');
  }

  // ------------------------------------------------------------- inbox

  void _remember(InboxItem item) {
    _inbox.removeWhere((i) => i.id == item.id);
    _inbox.insert(0, item);
    if (_inbox.length > inboxSize) _inbox.removeLast();
  }

  List<String> get _quickReplies =>
      prefs.quickReplies.isEmpty ? const ['Ok', 'Ahorita te escribo', 'Voy en camino', 'Gracias'] : prefs.quickReplies;

  Future<void> _sendToInbox(Map<String, Object?> m, {bool open = false}) =>
      watch.sendAppMessage(inboxApp, Uint8List.fromList(utf8.encode(jsonEncode(m))), open: open);

  /// Opens one notification in the watch app (the watch's "open on phone").
  Future<void> openInInbox(int id) async {
    final item = _inbox.where((i) => i.id == id).firstOrNull;
    if (item == null) return;
    await _sendToInbox({'t': 'open', 'm': item.toJson(), 'q': _quickReplies}, open: true);
  }

  /// Messages from the watch app: ask for the mailbox, answer, delete.
  Future<void> handleInboxMessage(List<int> payload) async {
    final m = decodeInboxMessage(payload);
    if (m == null) return;
    final id = (m['id'] as num?)?.toInt() ?? 0;
    switch (m['t']) {
      case 'sync':
        await sendInbox();
      case 'reply':
        final key = _idToKey[id];
        final text = '${m['x'] ?? ''}'.trim();
        var ok = false;
        if (key != null && text.isNotEmpty) ok = await onReply?.call(key, text) ?? false;
        if (ok) {
          final i = _inbox.indexWhere((e) => e.id == id);
          if (i >= 0) _inbox[i] = _inbox[i].copyWith(answered: true);
        }
        await _sendToInbox({'t': 'sent', 'id': id, 'ok': ok});
      case 'act':
        final key = _idToKey[id];
        final i = (m['i'] as num?)?.toInt() ?? -1;
        final item = _inbox.where((e) => e.id == id).firstOrNull;
        final label = item != null && i >= 0 && i < item.actions.length ? item.actions[i] : null;
        final ok = key != null && label != null && (await onAction?.call(key, i) ?? false);
        onLog?.call(
          ok ? 'Desde el reloj tocaste "$label" en un aviso.' : 'El reloj pidió una opción de un aviso que ya no está.',
        );
        await _sendToInbox({'t': 'done', 'id': id, 'i': i, 'ok': ok});
      case 'ask':
        await _answer(id, '${m['x'] ?? ''}', fresh: m['new'] == 1);
      case 'del':
        _inbox.removeWhere((e) => e.id == id);
        final key = _idToKey[id];
        if (key != null) await onDismiss?.call(key);
    }
  }

  /// Characters per message, and the most the watch gets of one answer.
  static const answerPart = 400;
  static const answerMax = 2000;

  /// Sends Claude's answer (or why there is none) back to the watch.
  Future<void> _answer(int id, String question, {required bool fresh}) async {
    final ask = onAsk;
    if (ask == null) return;
    var ok = false;
    String text;
    try {
      text = _clip((await ask(question, fresh: fresh)).trim(), answerMax);
      ok = true;
      onLog?.call('Claude contestó una pregunta del reloj.');
    } on Object catch (e) {
      text = '$e';
      onLog?.call('No pude contestar la pregunta del reloj: $e');
    }
    final runes = text.runes.toList(); // never split a character in two
    final parts = (runes.length / answerPart).ceil().clamp(1, answerMax);
    for (var p = 0; p < parts; p++) {
      await _sendToInbox({
        't': 'ans',
        'id': id,
        'p': p,
        'n': parts,
        'x': String.fromCharCodes(runes.skip(p * answerPart).take(answerPart)),
        'ok': ok,
      });
    }
  }

  /// Sends the whole mailbox, a few messages per part so none gets too big.
  Future<void> sendInbox() async {
    const per = 5;
    final parts = (_inbox.length / per).ceil().clamp(1, 1 << 20);
    for (var p = 0; p < parts; p++) {
      final chunk = _inbox.skip(p * per).take(per).map((i) => i.toJson()).toList();
      await _sendToInbox({'t': 'box', 'p': p, 'n': parts, 'm': chunk, if (p == 0) 'q': _quickReplies});
    }
  }

  /// The watch's interconnect may wrap what the app sent in {"data": ...},
  /// as an object or as a JSON string, so both are unwrapped.
  static Map<String, Object?>? decodeInboxMessage(List<int> payload) {
    Object? v;
    try {
      v = jsonDecode(utf8.decode(payload, allowMalformed: true));
      for (var i = 0; i < 3; i++) {
        if (v is String) {
          v = jsonDecode(v);
        } else if (v is Map && !v.containsKey('t') && v.containsKey('data')) {
          v = v['data'];
        } else {
          break;
        }
      }
    } on Object {
      return null;
    }
    return v is Map ? v.cast<String, Object?>() : null;
  }

  static String _clip(String s, int max) => s.length <= max ? s : '${s.substring(0, max - 1)}…';
}

/// One notification in the watch app's mailbox.
class InboxItem {
  const InboxItem({
    required this.id,
    required this.app,
    required this.title,
    required this.body,
    required this.when,
    this.canReply = false,
    this.answered = false,
    this.actions = const [],
  });
  final int id;
  final String app;
  final String title;
  final String body;
  final DateTime when;
  final bool canReply;
  final bool answered;
  final List<String> actions;

  InboxItem copyWith({bool? answered}) => InboxItem(
    id: id,
    app: app,
    title: title,
    body: body,
    when: when,
    canReply: canReply,
    answered: answered ?? this.answered,
    actions: actions,
  );

  /// Short keys: the watch app reads these.
  Map<String, Object?> toJson() => {
    'id': id,
    'a': app,
    't': title,
    'b': body,
    'w': when.millisecondsSinceEpoch,
    // Shown as is: the watch's own clock may be off.
    'h': '${when.hour.toString().padLeft(2, '0')}:${when.minute.toString().padLeft(2, '0')}',
    'r': canReply ? 1 : 0,
    if (answered) 'd': 1,
    if (actions.isNotEmpty) 'o': actions,
  };
}
