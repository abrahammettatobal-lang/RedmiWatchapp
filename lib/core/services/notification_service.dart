// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiNotificationService.java), AGPL-3.0-or-later.

import '../../domain/models.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/gen/xiaomi/wear_notification.pb.dart';
import '../protocol/xiaomi_link.dart';
import 'base.dart';

class NotificationService extends WatchService {
  NotificationService(super.link, super.events);

  static const cmdSend = 0;
  static const cmdDismiss = 1;
  static const cmdCallReject = 2;
  static const cmdCallIgnore = 5;
  static const cmdScreenOnGet = 6;
  static const cmdScreenOnSet = 7;
  static const cmdOpenOnPhone = 8;
  static const cmdCannedGet = 9;
  static const cmdCannedSet = 12;
  static const cmdCallReplySend = 13;
  static const cmdCallReplyAck = 14;

  @override
  int get commandType => CommandType.notification;

  /// id -> package, for dismissals.
  final _packages = <int, String>{};
  final _keys = <int, String>{};

  /// Notifications the phone can answer (they have a reply action), newest last.
  final _replyable = <int>[];
  List<String> cannedReplies = const [];

  /// Whether the screen lights up for notifications, as the watch reported it.
  bool? screenOn;

  @override
  void initialize() {
    send(cmdCannedGet, (c) => c.notification = Notification(unknown8: 1));
    send(cmdScreenOnGet);
  }

  /// Finds which notification a reply from the watch answers, from the number
  /// or key it sent back. Returns null when it cannot tell for sure.
  static int? replyTarget(String number, Iterable<int> replyable, [Map<int, String> keys = const {}]) {
    final ids = replyable.toSet();
    final n = number.trim();
    for (final e in keys.entries) {
      if (e.value == n && ids.contains(e.key)) return e.key;
    }
    final direct = int.tryParse(n);
    if (direct != null && ids.contains(direct)) return direct;
    // Our own key format, where the id is both the third and the last part.
    final parts = n.split('|');
    if (parts.length >= 5 && parts[2] == parts.last) {
      final id = int.tryParse(parts[2]);
      if (id != null && ids.contains(id)) return id;
    }
    return null;
  }

  /// Whether [key] has the shape of an Android notification key.
  static bool isAndroidKey(String? key) => key != null && key.split('|').length >= 5;

  /// True for something the phone could send an SMS to.
  static bool looksLikePhoneNumber(String s) => RegExp(r'^\+?[0-9][0-9 ()\-]{3,}$').hasMatch(s.trim());

  static Command buildNotification(WatchNotification n, {String? key}) {
    final n3 = Notification3(
      id: n.id,
      unknown4: '',
      timestamp: compactTimestamp(n.when),
      package: n.appId.isEmpty ? 'dev.zinarix.watch' : n.appId,
      // the watch drops notifications without a body, so always send both
      title: n.title,
      body: n.body,
      appName: n.appName.isEmpty ? 'Zinarix Watch' : n.appName,
    );
    // Exactly as Gadgetbridge does it: Android's own key plus "Open on phone",
    // and nothing else. Since "repliesAllowed" (meant for calls) went together
    // with "Open on phone" on messages, the watch stopped showing the phone's
    // messages; it can't answer them on its own screen anyway.
    final k = key ?? (isAndroidKey(n.osKey) ? n.osKey : null);
    if (k != null) {
      n3.key = k;
      n3.openOnPhone = true;
    }
    return Command(
      type: CommandType.notification,
      subtype: cmdSend,
      notification: Notification(notification2: Notification2(notification3: n3)),
    );
  }

  void show(WatchNotification n, {String? key}) {
    _packages[n.id] = n.appId.isEmpty ? 'dev.zinarix.watch' : n.appId;
    final k = key ?? (isAndroidKey(n.osKey) ? n.osKey : null);
    if (k != null) {
      _keys[n.id] = k;
    } else {
      _keys.remove(n.id);
    }
    if (n.quickReplies.isNotEmpty) {
      _replyable
        ..remove(n.id)
        ..add(n.id);
      if (_replyable.length > 64) _replyable.removeAt(0);
    }
    if (_packages.length > 256) _packages.remove(_packages.keys.first);
    if (_keys.length > 256) _keys.remove(_keys.keys.first);
    link.sendCommand(buildNotification(n, key: key));
  }

  void remove(int id) {
    _replyable.remove(id);
    final pkg = _packages.remove(id);
    if (pkg == null) return;
    final nid = NotificationId(id: id, package: pkg);
    final key = _keys.remove(id);
    if (key != null) nid.key = key;
    send(
      cmdDismiss,
      (c) => c.notification = Notification(notificationDismiss: NotificationDismiss(notificationId: [nid])),
    );
  }

  void showCall(IncomingCall call, {bool repliesAllowed = false}) {
    if (call.state != CallState.ringing) {
      send(
        cmdDismiss,
        (c) => c.notification = Notification(
          notificationDismiss: NotificationDismiss(notificationId: [NotificationId(id: 0, package: 'phone')]),
        ),
      );
      return;
    }
    final n3 = Notification3(
      id: 0,
      unknown4: '',
      isCall: true,
      repliesAllowed: repliesAllowed,
      timestamp: compactTimestamp(DateTime.now()),
      package: 'phone',
      appName: 'phone',
      title: call.contactName ?? '?',
      body: call.number.isEmpty ? '?' : call.number,
    );
    send(cmdSend, (c) => c.notification = Notification(notification2: Notification2(notification3: n3)));
  }

  /// Quick replies shown on the watch for incoming calls.
  void setCannedReplies(List<String> replies) {
    cannedReplies = List.of(replies);
    send(
      cmdCannedSet,
      (c) => c.notification = Notification(
        cannedMessages: ReplyMsg(minReplies: 1, maxReplies: 10, reply: replies.take(10).toList()),
      ),
    );
  }

  /// Test notifications that each ask the watch for replies in another way,
  /// to find the one that makes it show a reply button.
  static const replyTestCount = 4;
  static const _replyTestBase = 0x5A000000;
  static bool isReplyTest(int id) => id > _replyTestBase && id <= _replyTestBase + replyTestCount;

  DateTime? _replyTestAt;

  static Command buildReplyTest(int variant, DateTime when) {
    final id = _replyTestBase + variant;
    final sms = variant == 4;
    final pkg = sms ? 'com.android.mms' : 'com.whatsapp';
    final n3 = Notification3(
      id: id,
      unknown4: '',
      timestamp: compactTimestamp(when),
      package: pkg,
      appName: sms ? 'Mensajes' : 'WhatsApp',
      title: 'Prueba $variant',
      body: 'Si ves un botón para responder, contesta cualquier cosa.',
      repliesAllowed: true,
    );
    switch (variant) {
      case 1:
        n3.key = '0|$pkg|$id|null|$id';
      case 2 || 4:
        n3.key = '0|$pkg|$id|null|10123';
        n3.openOnPhone = true;
      default:
        break; // 3: no key at all
    }
    return Command(
      type: CommandType.notification,
      subtype: cmdSend,
      notification: Notification(notification2: Notification2(notification3: n3)),
    );
  }

  void showReplyTests() {
    final now = DateTime.now();
    for (var v = 1; v <= replyTestCount; v++) {
      _replyable
        ..remove(_replyTestBase + v)
        ..add(_replyTestBase + v);
      link.sendCommand(buildReplyTest(v, now));
    }
    _replyTestAt = now;
    link.log.info('Mandé $replyTestCount pruebas para responder; fíjate en cuál sale el botón');
  }

  void setScreenOnForNotifications(bool on) {
    screenOn = on;
    send(cmdScreenOnSet, (c) => c.notification = Notification(screenOnOnNotifications: on));
  }

  void ackSmsReply(bool ok) =>
      send(cmdCallReplyAck, (c) => c.notification = Notification(notificationReplyStatus: ok ? 0 : 1));

  @override
  void handle(Command cmd) {
    final n = cmd.notification;
    switch (cmd.subtype) {
      case cmdDismiss:
        for (final id in n.notificationDismiss.notificationId) {
          _packages.remove(id.id);
          emit(NotificationDismissedOnWatch(id.id));
        }
      case cmdCallReject:
        emit(const CallActionFromWatch(accept: false));
      case cmdCallIgnore:
        emit(const CallActionFromWatch(mute: true));
      case cmdOpenOnPhone:
        emit(OpenOnPhoneRequested(n.openOnPhone.id));
      case cmdCannedGet:
        cannedReplies = List.of(n.cannedMessages.reply);
      case cmdScreenOnGet:
        if (n.hasScreenOnOnNotifications()) screenOn = n.screenOnOnNotifications;
      case cmdScreenOnSet:
        break;
      case cmdCallReplySend:
        final r = n.notificationReply;
        final extra = r.unknownFields.asMap().keys.toList();
        link.log.info(
          'Respuesta desde el reloj: número ${r.hasNumber() ? '"${r.number}"' : 'vacío'}, '
          '${r.message.length} letras, campos ${r.unknown1}/${r.unknown3}${extra.isEmpty ? '' : ', otros $extra'}',
        );
        if (!r.hasMessage() || r.message.isEmpty) {
          ackSmsReply(false);
          return;
        }
        final target = replyTarget(r.number, _replyable, _keys);
        if (target != null && isReplyTest(target)) {
          link.log.info('El reloj contestó la prueba ${target - _replyTestBase}: esa forma sí funciona');
          ackSmsReply(true);
          return;
        }
        if (target != null) {
          emit(NotificationReplyFromWatch(target, r.message));
          ackSmsReply(true);
          return;
        }
        final testAt = _replyTestAt;
        if (target == null && testAt != null && DateTime.now().difference(testAt) < const Duration(minutes: 10)) {
          link.log.info('El reloj contestó una de las pruebas sin decir cuál; no envié nada');
          ackSmsReply(true);
          return;
        }
        if (!looksLikePhoneNumber(r.number)) {
          // Never guess: an unknown key must not become an SMS to someone.
          link.log.error('No supe a qué mensaje contesta el reloj; no envié nada');
          ackSmsReply(false);
          return;
        }
        emit(SmsReplyFromWatch(r.number, r.message));
        emit(const CallActionFromWatch(accept: false));
      default:
        // Unknown messages may be how the watch asks for replies.
        link.log.info('El reloj mandó un aviso de notificaciones que no conozco (7/${cmd.subtype})');
    }
  }
}
