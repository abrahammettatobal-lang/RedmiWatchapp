// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The phone (with the simulated watch) and a PC panel, connected through the
// real handshake, RPC and codec over an in-memory channel.

import 'dart:async';
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:metta_watch/app/session.dart';
import 'package:metta_watch/data/database.dart';
import 'package:metta_watch/domain/models.dart';
import 'package:metta_watch/remote/hub_server.dart';
import 'package:metta_watch/remote/remote_watch.dart';
import 'package:metta_watch/remote/secure_link.dart';
import 'package:metta_watch/services/claude_cli.dart';
import 'package:metta_watch/services/prefs.dart';
import 'package:metta_watch/services/simulated_watch.dart';

Future<void> _until(bool Function() ok, {Duration max = const Duration(seconds: 5)}) async {
  final end = DateTime.now().add(max);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late WatchSession phone;
  late HubServer hub;
  late WatchSession pc;
  late SimulatedWatch sim;

  setUp(() async {
    phone = WatchSession(
      prefs: AppPrefs.memory(),
      db: AppDatabase(NativeDatabase.memory()),
      role: AppRole.hub,
      startHub: false,
    );
    await phone.useSimulator(true);
    sim = phone.watch! as SimulatedWatch;
    hub = HubServer(session: phone, store: MemorySecretStore());
    phone.hub = hub;

    final pcSecrets = MemorySecretStore();
    pc = WatchSession(
      prefs: AppPrefs.memory(),
      db: AppDatabase(NativeDatabase.memory()),
      role: AppRole.panel,
      secrets: pcSecrets,
    );
    pc.pairing = PanelPairing(
      prefs: pc.prefs,
      store: pcSecrets,
      connector: (host, port) async {
        final (pcEnd, phoneEnd) = memoryChannelPair();
        unawaited(hub.serveForTest(phoneEnd).catchError((Object _) {}));
        return pcEnd;
      },
    );
  });

  tearDown(() async {
    await pc.disconnect();
    await phone.disconnect();
    await hub.stop();
    await pc.db.close();
    await phone.db.close();
  });

  test('pairs with the code and the PC controls the watch through the phone', () async {
    final code = hub.startPairing();
    final name = await pc.pairPhone('192.168.1.20', 47820, code);
    expect(name, isNotEmpty);
    expect(hub.pairedPcs, hasLength(1));
    expect(hub.activeCode, isNull);
    await _until(() => pc.state.ready && pc.state.info != null);
    expect(pc.state.info!.model, contains('Redmi Watch 6'));
    expect(pc.prefs.hubHost, '192.168.1.20');

    // Alarms both ways.
    final alarms = await pc.watch!.alarms();
    expect(alarms.single.label, 'Trabajo');
    await pc.watch!.saveAlarm(const Alarm(id: 2, hour: 7, minute: 15, label: 'Gym'));
    expect((await sim.alarms()).map((a) => a.label), contains('Gym'));

    // Settings.
    await pc.watch!.updateSettings(const WatchSettings(stepGoal: 12000));
    expect((await sim.settings()).stepGoal, 12000);
  });

  test('PC notifications reach the watch in their own id range, and replies come back', () async {
    await pc.pairPhone('h', 1, hub.startPairing());
    await _until(() => pc.state.ready);
    final replies = <WatchEvent>[];
    final sub = pc.watch!.events.listen(replies.add);

    await pc.watch!.showNotification(
      WatchNotification(id: 5, appId: 'slack', appName: 'Slack', title: 'Ana', body: 'Hola', when: DateTime(2026)),
    );
    final shown = sim.shownNotifications.single;
    expect(shown.id, isNot(5));
    expect(shown.id & 0x20000000, isNonZero);
    expect(shown.appName, 'Slack (PC)');

    // A reply to the PC's notification goes to the PC with the PC's id...
    sim.emit(NotificationReplyFromWatch(shown.id, 'Ya voy'));
    // ...and a reply to one of the phone's own notifications does not.
    sim.emit(const NotificationReplyFromWatch(3, 'No'));
    await _until(() => replies.whereType<NotificationReplyFromWatch>().isNotEmpty);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final r = replies.whereType<NotificationReplyFromWatch>().single;
    expect(r.notificationId, 5);
    expect(r.text, 'Ya voy');
    await sub.cancel();
  });

  test('installs a watch app from the PC: file goes PC → phone → watch', () async {
    await pc.pairPhone('h', 1, hub.startPairing());
    await _until(() => pc.state.ready);
    final file = Uint8List(300 * 1024);
    for (var i = 0; i < file.length; i++) {
      file[i] = i & 0xff;
    }
    final stages = <String>[];
    await for (final p in pc.watch!.install(file, InstallableKind.quickApp, fileName: 'Notas')) {
      stages.add(p.stage);
    }
    expect(stages.first, 'Enviando al teléfono');
    expect(stages.last, 'Instalado');
    expect((await pc.watch!.installedApps()).map((a) => a.name), contains('Notas'));
  });

  test('settings that belong to the phone stay in sync both ways', () async {
    phone.prefs.weatherIntervalMin = 120;
    await pc.pairPhone('h', 1, hub.startPairing());
    await _until(() => pc.state.ready);
    expect(pc.prefs.weatherIntervalMin, 120); // pulled on connect

    pc.prefs.quickReplies = ['Ahorita', 'Luego'];
    await _until(() => phone.prefs.quickReplies.length == 2);
    expect(sim.cannedReplies, ['Ahorita', 'Luego']);

    phone.prefs.forwardCalls = false;
    await _until(() => pc.prefs.forwardCalls == false);

    // PC-only settings are not sent.
    pc.prefs.breakReminderMin = 50;
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(phone.prefs.breakReminderMin, 0);
  });

  test('health data comes from the phone', () async {
    await pc.pairPhone('h', 1, hub.startPairing());
    await _until(() => pc.state.ready);
    await _until(() => pc.state.lastHealthSync != null);
    expect(await pc.db.lastSampleTime(), isNotNull);
  });

  test('the phone asks the paired PC to answer with Claude', () async {
    await pc.pairPhone('h', 1, hub.startPairing());
    await _until(() => pc.state.ready);
    // Off by default.
    await expectLater(hub.askPc('hola', const []), throwsA(isA<ClaudeException>()));

    // Stands in for the PC's Claude Code.
    final remote = RemoteWatch(
      pairing: pc.pairing!,
      prefs: pc.prefs,
      onClaude: (q, h) async => '$q / ${h.single.q} ${h.single.a}',
    );
    pc.prefs.claudeEnabled = true;
    await remote.connect();
    await remote.claimClaude(true);
    expect(await hub.askPc('hola', const [(q: 'a', a: 'b')]), 'hola / a b');
    await remote.disconnect();
  });

  test('a removed PC cannot connect again', () async {
    await pc.pairPhone('h', 1, hub.startPairing());
    await _until(() => pc.state.ready);
    await hub.removePc(hub.pairedPcs.single.id);
    await _until(() => !pc.state.ready);
    await pc.disconnect();
    await expectLater(pc.pairing!.open(), throwsA(isA<LinkException>()));
  });
}
