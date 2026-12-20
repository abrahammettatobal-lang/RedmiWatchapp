// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Runs on the computer: answers the watch's questions with Claude Code
// (`claude -p`), signed in with the person's own Claude plan. No key is stored
// by this app.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// One earlier question and its answer.
typedef ClaudeTurn = ({String q, String a});

class ClaudeException implements Exception {
  const ClaudeException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// What running the program gave back.
typedef ClaudeRun = ({int code, String out, String err});

typedef ClaudeRunner = Future<ClaudeRun> Function(
  String executable,
  List<String> args,
  String input, {
  required Map<String, String> environment,
  required Duration timeout,
});

class ClaudeCli {
  ClaudeCli({
    this.path,
    this.model = defaultModel,
    ClaudeRunner? runner,
    Map<String, String>? environment,
    bool? windows,
  }) : _runner = runner ?? _runProcess,
       _environment = environment ?? Platform.environment,
       _windows = windows ?? Platform.isWindows;

  /// Where `claude` is, when it is not found by itself.
  final String? path;
  final String model;
  final ClaudeRunner _runner;
  final Map<String, String> _environment;
  final bool _windows;

  static const defaultModel = 'sonnet';
  static const models = {'haiku': 'Haiku (rápido)', 'sonnet': 'Sonnet', 'opus': 'Opus (gasta más)'};
  static const timeout = Duration(seconds: 100);

  /// These would make Claude Code bill an API key instead of using the plan.
  static const _billingVariables = {'ANTHROPIC_API_KEY', 'ANTHROPIC_AUTH_TOKEN', 'ANTHROPIC_BASE_URL'};

  /// None has spaces or is empty, so they survive Windows' command line. No
  /// tools: a question from the watch can never touch the computer.
  List<String> get arguments => [
    '-p',
    '--safe-mode',
    '--no-session-persistence',
    '--strict-mcp-config',
    '--tools=',
    '--output-format=text',
    '--model=$model',
  ];

  Map<String, String> get environment => {
    for (final e in _environment.entries)
      if (!_billingVariables.contains(e.key.toUpperCase())) e.key: e.value,
  };

  /// The usual install places; a plain `claude` (the PATH) when none is there.
  String findExecutable({bool Function(String path)? exists}) {
    final own = path?.trim() ?? '';
    if (own.isNotEmpty) return own;
    final there = exists ?? (String p) => File(p).existsSync();
    final home = _environment[_windows ? 'USERPROFILE' : 'HOME'] ?? '';
    final candidates = _windows
        ? ['$home\\.local\\bin\\claude.exe', '${_environment['APPDATA'] ?? '$home\\AppData\\Roaming'}\\npm\\claude.cmd']
        : ['$home/.local/bin/claude', '/opt/homebrew/bin/claude', '/usr/local/bin/claude'];
    return candidates.where(there).firstOrNull ?? 'claude';
  }

  /// Everything goes in through standard input, never the command line.
  static String prompt(String question, List<ClaudeTurn> history, DateTime now) {
    String two(int n) => n.toString().padLeft(2, '0');
    final b = StringBuffer()
      ..writeln('Eres Claude y contestas en la pantalla de un reloj inteligente.')
      ..writeln('Responde en el idioma de la pregunta, en texto plano sin markdown ni emojis,')
      ..writeln('en no más de 60 palabras salvo que te pidan más detalle.')
      ..writeln('No tienes herramientas ni internet; si no puedes saber algo, dilo en una frase.')
      ..writeln('Fecha y hora: ${now.year}-${two(now.month)}-${two(now.day)} ${two(now.hour)}:${two(now.minute)}.');
    if (history.isNotEmpty) {
      b.writeln('\nLo que llevan de conversación:');
      for (final t in history) {
        b
          ..writeln('Persona: ${t.q}')
          ..writeln('Tú: ${t.a}');
      }
    }
    b.write('\nPregunta: $question');
    return b.toString();
  }

  Future<String> ask(String question, {List<ClaudeTurn> history = const [], DateTime? now}) async {
    final ClaudeRun r;
    try {
      r = await _runner(
        findExecutable(),
        arguments,
        prompt(question, history, now ?? DateTime.now()),
        environment: environment,
        timeout: timeout,
      );
    } on TimeoutException {
      throw const ClaudeException('Claude tardó demasiado. Intenta otra vez.');
    } on ProcessException {
      throw const ClaudeException('No encuentro Claude Code en la PC. Instálalo o pon su ruta en Zinarix Watch.');
    }
    final out = r.out.trim();
    if (r.code == 0 && out.isNotEmpty) return out;
    final detail = '$out\n${r.err}'.toLowerCase();
    if (detail.contains('not logged in') || detail.contains('/login') || detail.contains('authentication')) {
      throw const ClaudeException(
        'Claude Code no tiene sesión en la PC. Abre una terminal, escribe claude y usa /login.',
      );
    }
    if (detail.contains('limit')) {
      throw const ClaudeException('Llegaste al límite de tu plan de Claude. Intenta más tarde.');
    }
    if (detail.contains('unknown option')) {
      throw const ClaudeException('Tu Claude Code es viejo. Actualízalo con: claude update');
    }
    final line = (r.err.trim().isNotEmpty ? r.err.trim() : out).split('\n').first;
    throw ClaudeException('Claude Code falló${line.isEmpty ? ' (código ${r.code})' : ': $line'}');
  }

  static Future<ClaudeRun> _runProcess(
    String executable,
    List<String> args,
    String input, {
    required Map<String, String> environment,
    required Duration timeout,
  }) async {
    var exe = executable;
    var env = environment;
    // npm installs a .cmd, which needs the shell. Calling it by name from the
    // PATH avoids quoting a folder with spaces.
    final shell = Platform.isWindows && exe.toLowerCase().endsWith('.cmd');
    if (shell) {
      final i = exe.lastIndexOf('\\');
      if (i >= 0) {
        final key = env.keys.firstWhere((k) => k.toUpperCase() == 'PATH', orElse: () => 'PATH');
        env = {...env, key: '${exe.substring(0, i)};${env[key] ?? ''}'};
        exe = exe.substring(i + 1);
      }
    }
    // An empty folder: no project files or settings get picked up.
    final dir = await Directory.systemTemp.createTemp('zinarix-claude');
    try {
      final p = await Process.start(
        exe,
        args,
        workingDirectory: dir.path,
        environment: env,
        includeParentEnvironment: false,
        runInShell: shell,
      );
      final out = p.stdout.transform(const Utf8Decoder(allowMalformed: true)).join();
      final err = p.stderr.transform(const Utf8Decoder(allowMalformed: true)).join();
      try {
        p.stdin.add(utf8.encode(input));
        await p.stdin.close();
      } on Object {
        // It already quit; its exit code and messages say why.
      }
      try {
        final code = await p.exitCode.timeout(timeout);
        return (code: code, out: await out, err: await err);
      } on TimeoutException {
        p.kill();
        rethrow;
      }
    } finally {
      unawaited(dir.delete(recursive: true).then((_) {}, onError: (Object _) {}));
    }
  }
}
