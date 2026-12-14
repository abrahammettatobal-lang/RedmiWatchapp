// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The conversation behind the watch's "Claude" screen. It lives on the device
// that talks to the watch; whoever answers (a computer) gets it each time.

import 'claude_cli.dart';

typedef ClaudeAnswer = Future<String> Function(String question, List<ClaudeTurn> history);

class ClaudeChat {
  ClaudeChat({required this._answer, DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final ClaudeAnswer _answer;
  final DateTime Function() _clock;

  static const maxTurns = 6;
  static const maxQuestion = 500;

  /// After this long without questions, the next one starts from zero.
  static const forgetAfter = Duration(minutes: 15);

  final _history = <ClaudeTurn>[];
  DateTime? _last;
  bool _busy = false;

  List<ClaudeTurn> get history => List.unmodifiable(_history);

  Future<String> ask(String question, {bool fresh = false}) async {
    var q = question.trim();
    if (q.isEmpty) throw const ClaudeException('La pregunta llegó vacía.');
    if (q.length > maxQuestion) q = q.substring(0, maxQuestion);
    if (_busy) throw const ClaudeException('Todavía estoy contestando la pregunta anterior.');
    final last = _last;
    if (fresh || (last != null && _clock().difference(last) > forgetAfter)) _history.clear();
    _busy = true;
    try {
      final a = await _answer(q, history);
      _history.add((q: q, a: a));
      if (_history.length > maxTurns) _history.removeAt(0);
      _last = _clock();
      return a;
    } finally {
      _busy = false;
    }
  }
}
