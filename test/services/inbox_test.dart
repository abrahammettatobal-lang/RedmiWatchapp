// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:metta_watch/core/services/notification_service.dart';
import 'package:metta_watch/data/database.dart';
import 'package:metta_watch/domain/models.dart';
import 'package:metta_watch/platform/channels.dart';
import 'package:metta_watch/services/notification_bridge.dart';
import 'package:metta_watch/services/prefs.dart';
import 'package:metta_watch/services/simulated_watch.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('the watch app mailbox: sync, open and reply', () async {
    final watch = SimulatedWatch(latency: Duration.zero);
    await watch.connect();
    final replies = <(String, String)>[];
    final source = StreamController<NotificationChange>();
    final bridge = NotificationBridge(
      watch: watch,
      db: AppDatabase(NativeDatabase.memory()),
      prefs: AppPrefs.memory(),
      source: source.stream,
      onReply: (key, text) async {
        replies.add((key, text));
        return true;
      },
      enabled: () => true,
    )..start();
    await bridge.handleForTest(
      NotificationPosted(
        SystemNotification(
          key: 'wa1',
          appId: 'com.whatsapp',
          appName: 'WhatsApp',
          title: 'Sara',
          body: '¿Vienes hoy?',
          when: DateTime(2026, 12, 12, 18, 4),
          replyActions: const ['Responder'],
        ),
      ),
    );
    expect(bridge.inbox.single.canReply, isTrue);
    final id = bridge.inbox.single.id;

    Map<String, Object?> last() => (jsonDecode(utf8.decode(watch.appMessages.last.$2)) as Map).cast();

    await bridge.handleInboxMessage(utf8.encode(jsonEncode({'t': 'sync'})));
    expect(watch.appMessages.last.$1, NotificationBridge.inboxApp);
    expect(last()['t'], 'box');
    final item = ((last()['m'] as List).single as Map).cast<String, Object?>();
    expect([item['t'], item['b'], item['h'], item['r']], ['Sara', '¿Vienes hoy?', '18:04', 1]);

    watch.emit(OpenOnPhoneRequested(id));
    await Future<void>.delayed(Duration.zero);
    expect(last()['t'], 'open');

    await bridge.handleInboxMessage(utf8.encode(jsonEncode({'t': 'reply', 'id': id, 'x': 'Sí, a las 8'})));
    expect(replies.single, ('wa1', 'Sí, a las 8'));
    expect(last(), {'t': 'sent', 'id': id, 'ok': true});
    expect(bridge.inbox.single.answered, isTrue);
    await bridge.stop();
  });

  test('the phone notification\'s own buttons can be pressed from the watch app', () async {
    final watch = SimulatedWatch(latency: Duration.zero);
    await watch.connect();
    final pressed = <(String, int)>[];
    final bridge = NotificationBridge(
      watch: watch,
      db: AppDatabase(NativeDatabase.memory()),
      prefs: AppPrefs.memory(),
      source: const Stream.empty(),
      onAction: (key, i) async {
        pressed.add((key, i));
        return true;
      },
      enabled: () => true,
    )..start();
    await bridge.handleForTest(
      NotificationPosted(
        SystemNotification(
          key: 'gm1',
          appId: 'com.google.android.gm',
          appName: 'Gmail',
          title: 'Ana',
          body: 'Factura',
          when: DateTime(2026, 12, 14, 9),
          actions: const ['Archivar', 'Marcar como leído'],
        ),
      ),
    );
    final id = bridge.inbox.single.id;
    expect(bridge.inbox.single.toJson()['o'], ['Archivar', 'Marcar como leído']);
    await bridge.handleInboxMessage(utf8.encode(jsonEncode({'t': 'act', 'id': id, 'i': 1})));
    expect(pressed.single, ('gm1', 1));
    final answer = (jsonDecode(utf8.decode(watch.appMessages.last.$2)) as Map).cast<String, Object?>();
    expect(answer, {'t': 'done', 'id': id, 'i': 1, 'ok': true});
    // A button that isn't there is never pressed.
    await bridge.handleInboxMessage(utf8.encode(jsonEncode({'t': 'act', 'id': id, 'i': 5})));
    expect(pressed, hasLength(1));
    await bridge.stop();
  });

  test('the Android test notification says why it was not passed on', () async {
    final watch = SimulatedWatch(latency: Duration.zero);
    await watch.connect();
    var on = false;
    final bridge = NotificationBridge(
      watch: watch,
      db: AppDatabase(NativeDatabase.memory()),
      prefs: AppPrefs.memory(),
      source: const Stream.empty(),
      enabled: () => on,
    )..start();
    SystemNotification test(String body) => SystemNotification(
      key: '0|dev.zinarix.watch|4242|zinarix-test|10001',
      appId: NotificationChannel.testApp,
      appName: 'Prueba de Android',
      title: 'Prueba desde Android',
      body: body,
      when: DateTime(2026, 12, 14, 15),
    );
    await bridge.handleForTest(NotificationPosted(test('uno')));
    expect(bridge.lastTest?.skipped, contains('apagado'));
    on = true;
    await bridge.handleForTest(NotificationPosted(test('dos')));
    expect(bridge.lastTest?.skipped, isNull);
    expect([bridge.received, bridge.forwarded], [2, 1]);
    await bridge.stop();
  });

  test('a test notification goes to the watch and into the mailbox', () async {
    final watch = SimulatedWatch(latency: Duration.zero);
    await watch.connect();
    final bridge = NotificationBridge(
      watch: watch,
      db: AppDatabase(NativeDatabase.memory()),
      prefs: AppPrefs.memory(),
      source: const Stream.empty(),
      enabled: () => false,
    )..start();
    await bridge.sendTest(now: DateTime(2026, 12, 14, 9, 5));
    expect(bridge.inbox.single.title, 'Prueba de Zinarix Watch');
    expect(bridge.inbox.single.body, contains('09:05'));
    await bridge.stop();
  });

  test('phone notifications offer "open on phone" so the watch app can answer them', () {
    final c = NotificationService.buildNotification(
      WatchNotification(
        id: 7,
        appId: 'com.whatsapp',
        appName: 'WhatsApp',
        title: 'Sara',
        body: 'Hola',
        when: DateTime(2026),
        quickReplies: const ['Ok'],
        osKey: '0|com.whatsapp|3|null|10123',
      ),
    );
    expect(c.notification.notification2.notification3.openOnPhone, isTrue);
  });

  test('messages from the watch app are read whether or not the interconnect wraps them', () {
    final plain = {'t': 'sync'};
    for (final raw in [
      jsonEncode(plain),
      jsonEncode({'data': plain}),
      jsonEncode({'data': jsonEncode(plain)}),
      jsonEncode(jsonEncode(plain)),
    ]) {
      expect(NotificationBridge.decodeInboxMessage(utf8.encode(raw)), plain);
    }
    expect(NotificationBridge.decodeInboxMessage(utf8.encode('nope')), isNull);
  });
}
