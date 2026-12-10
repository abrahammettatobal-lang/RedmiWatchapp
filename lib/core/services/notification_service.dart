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
  List<String> cannedReplies = const [];

  @override
  void initialize() => send(cmdCannedGet, (c) => c.notification = Notification(unknown8: 1));

  static Command buildNotification(WatchNotification n, {String? key}) {
    final n3 = Notification3(
      id: n.id,
      unknown4: '',
      timestamp: compactTimestamp(n.when),
      package: n.appId.isEmpty ? 'mx.metta.metta_watch' : n.appId,
      // the watch drops notifications without a body, so always send both
      title: n.title,
      body: n.body,
      appName: n.appName.isEmpty ? 'Metta Watch' : n.appName,
    );
    if (key != null) {
      n3.key = key;
      n3.openOnPhone = true;
    }
    return Command(
      type: CommandType.notification,
      subtype: cmdSend,
      notification: Notification(notification2: Notification2(notification3: n3)),
    );
  }

  void show(WatchNotification n, {String? key}) {
    _packages[n.id] = n.appId.isEmpty ? 'mx.metta.metta_watch' : n.appId;
    if (key != null) _keys[n.id] = key;
    if (_packages.length > 256) _packages.remove(_packages.keys.first);
    link.sendCommand(buildNotification(n, key: key));
  }

  void remove(int id) {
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

  void setScreenOnForNotifications(bool on) =>
      send(cmdScreenOnSet, (c) => c.notification = Notification(screenOnOnNotifications: on));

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
      case cmdCallReplySend:
        final r = n.notificationReply;
        if (!r.hasNumber() || !r.hasMessage()) {
          ackSmsReply(false);
          return;
        }
        emit(SmsReplyFromWatch(r.number, r.message));
        emit(const CallActionFromWatch(accept: false));
      default:
        break;
    }
  }
}
