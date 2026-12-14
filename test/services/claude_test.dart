// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:metta_watch/data/database.dart';
import 'package:metta_watch/platform/channels.dart';
import 'package:metta_watch/services/claude_chat.dart';
import 'package:metta_watch/services/claude_cli.dart';
import 'package:metta_watch/services/notification_bridge.dart';
import 'package:metta_watch/services/prefs.dart';
import 'package:metta_watch/services/simulated_watch.dart';

void main() {
  group('Claude Code', () {
    test('runs without tools or API keys, with the question on standard input', () async {
      late List<String> args;
      late String input;
      late Map<String, String> env;
      final cli = ClaudeCli(
        path: 'claude',
        windows: false,
        environment: {'PATH': '/bin', 'ANTHROPIC_API_KEY': 'x', 'ANTHROPIC_AUTH_TOKEN': 'y'},
        runner: (exe, a, i, {required environment, required timeout}) async {
          args = a;
          input = i;
          env = environment;
          return (code: 0, out: 'Cuatro.\n', err: '');
        },
      );
      final answer = await cli.ask(
        '¿2+2?"; rm -rf /',
        history: [(q: 'Hola', a: '¡Hola!')],
        now: DateTime(2026, 12, 14, 9, 5),
      );
      expect(answer, 'Cuatro.');
      expect(args, contains('--tools='));
      expect(args, contains('--model=sonnet'));
      expect(args.where((a) => a.isEmpty || a.contains(' ') || a.contains('rm -rf')), isEmpty);
      expect(input, contains('Pregunta: ¿2+2?"; rm -rf /'));
      expect(input, contains('Persona: Hola'));
      expect(input, contains('2026-12-14 09:05'));
      expect(env, {'PATH': '/bin'});
    });

    test('explains the usual failures', () async {
      Future<String> failing(String out) async {
        final cli = ClaudeCli(
          runner: (exe, a, i, {required environment, required timeout}) async => (code: 1, out: out, err: ''),
        );
        try {
          await cli.ask('x');
        } on ClaudeException catch (e) {
          return e.message;
        }
        return '';
      }

      expect(await failing('Not logged in · Please run /login'), contains('/login'));
      expect(await failing("You've hit your limit"), contains('límite'));
      expect(await failing("error: unknown option '--safe-mode'"), contains('claude update'));
      expect(await failing('boom'), contains('boom'));
    });

    test('looks in the usual places', () {
      final cli = ClaudeCli(windows: true, environment: {'USERPROFILE': r'C:\Users\a', 'APPDATA': r'C:\Users\a\R'});
      expect(cli.findExecutable(exists: (p) => p.endsWith('.cmd')), r'C:\Users\a\R\npm\claude.cmd');
      expect(cli.findExecutable(exists: (_) => false), 'claude');
      expect(ClaudeCli(path: r' D:\c.exe ').findExecutable(), r'D:\c.exe');
    });
  });

  group('conversation', () {
    test('remembers recent turns and forgets them on request or after a while', () async {
      var now = DateTime(2026);
      final seen = <int>[];
      final chat = ClaudeChat(
        clock: () => now,
        answer: (q, h) async {
          seen.add(h.length);
          return 'ok';
        },
      );
      await chat.ask('a');
      await chat.ask('b');
      await chat.ask('c', fresh: true);
      now = now.add(const Duration(minutes: 20));
      await chat.ask('d');
      expect(seen, [0, 1, 0, 0]);
    });

    test('takes one question at a time', () async {
      final gate = Completer<String>();
      final chat = ClaudeChat(answer: (q, h) => gate.future);
      final first = chat.ask('a');
      await expectLater(chat.ask('b'), throwsA(isA<ClaudeException>()));
      gate.complete('ya');
      expect(await first, 'ya');
    });
  });

  group('watch app', () {
    late SimulatedWatch watch;
    late AppDatabase db;
    setUp(() async {
      watch = SimulatedWatch();
      await watch.connect();
      db = AppDatabase(NativeDatabase.memory());
    });
    tearDown(() => db.close());

    NotificationBridge bridge(Future<String> Function(String, {required bool fresh})? onAsk) => NotificationBridge(
      watch: watch,
      db: db,
      prefs: AppPrefs.memory(),
      source: const Stream<NotificationChange>.empty(),
      onAsk: onAsk,
    );

    List<Map<String, Object?>> sent() => [
      for (final m in watch.appMessages) (jsonDecode(utf8.decode(m.$2)) as Map).cast<String, Object?>(),
    ];

    test('gets a long answer in parts', () async {
      final long = 'á' * 900;
      final b = bridge((q, {required fresh}) async => long);
      await b.handleInboxMessage(utf8.encode(jsonEncode({'t': 'ask', 'id': 7, 'x': 'hola', 'new': 1})));
      final parts = sent();
      expect(parts.map((m) => (m['t'], m['id'], m['p'], m['n'], m['ok'])), [
        ('ans', 7, 0, 3, true),
        ('ans', 7, 1, 3, true),
        ('ans', 7, 2, 3, true),
      ]);
      expect(parts.map((m) => m['x']).join(), long);
    });

    test('is told why there is no answer', () async {
      final b = bridge((q, {required fresh}) async => throw const ClaudeException('No hay PC.'));
      await b.handleInboxMessage(utf8.encode(jsonEncode({'t': 'ask', 'id': 8, 'x': 'hola'})));
      expect(sent().single['ok'], false);
      expect(sent().single['x'], 'No hay PC.');
    });
  });
}
