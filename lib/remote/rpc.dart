// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Requests, answers and events as JSON over a [SecureLink].

import 'dart:async';
import 'dart:convert';

import 'secure_link.dart';

class RpcError implements Exception {
  const RpcError(this.message);
  final String message;
  @override
  String toString() => message;
}

typedef RpcHandler = Future<Object?> Function(String method, Map<String, Object?> params);

class RpcPeer {
  RpcPeer(this.link, {this._handler, this.timeout = const Duration(seconds: 60)}) {
    _sub = link.messages.listen(_onMessage, onError: (Object _) => _close(), onDone: _close);
  }

  final SecureLink link;
  final Duration timeout;
  RpcHandler? _handler;
  set handler(RpcHandler? h) => _handler = h;

  late final StreamSubscription<List<int>> _sub;
  final _pending = <int, Completer<Object?>>{};
  final _events = StreamController<(String, Object?)>.broadcast();
  final _done = Completer<void>();
  int _nextId = 1;

  Stream<(String, Object?)> get events => _events.stream;
  Future<void> get done => _done.future;
  bool get isClosed => _done.isCompleted;

  Future<Object?> call(String method, [Map<String, Object?> params = const {}, Duration? wait]) {
    if (isClosed) return Future.error(const RpcError('Sin conexión con el teléfono.'));
    final id = _nextId++;
    final c = Completer<Object?>();
    _pending[id] = c;
    try {
      link.sendJson({'t': 'q', 'i': id, 'm': method, 'p': params});
    } catch (e) {
      _pending.remove(id);
      return Future.error(const RpcError('Sin conexión con el teléfono.'));
    }
    return c.future.timeout(
      wait ?? timeout,
      onTimeout: () {
        _pending.remove(id);
        throw const RpcError('El teléfono no respondió a tiempo.');
      },
    );
  }

  void emit(String event, [Object? data]) {
    if (isClosed) return;
    try {
      link.sendJson({'t': 'v', 'e': event, 'd': data});
    } catch (_) {}
  }

  Future<void> _onMessage(List<int> raw) async {
    final Map<String, Object?> m;
    try {
      m = (jsonDecode(utf8.decode(raw)) as Map).cast<String, Object?>();
    } catch (_) {
      return;
    }
    switch (m['t']) {
      case 'q':
        final id = m['i'];
        final h = _handler;
        try {
          if (h == null) throw const RpcError('No hay quien atienda esta petición.');
          final result = await h('${m['m']}', ((m['p'] as Map?) ?? const {}).cast<String, Object?>());
          if (!isClosed) link.sendJson({'t': 'r', 'i': id, 'r': result});
        } catch (e) {
          if (!isClosed) link.sendJson({'t': 'e', 'i': id, 'e': _text(e)});
        }
      case 'r':
        _pending.remove(m['i'])?.complete(m['r']);
      case 'e':
        _pending.remove(m['i'])?.completeError(RpcError('${m['e']}'));
      case 'v':
        if (!_events.isClosed) _events.add(('${m['e']}', m['d']));
    }
  }

  static String _text(Object e) {
    final s = e.toString();
    for (final prefix in ['WatchException: ', 'Exception: ', 'Bad state: ']) {
      if (s.startsWith(prefix)) return s.substring(prefix.length);
    }
    return s;
  }

  void _close() {
    if (_done.isCompleted) return;
    for (final c in _pending.values) {
      c.completeError(const RpcError('Se cortó la conexión con el teléfono.'));
    }
    _pending.clear();
    _events.close();
    _done.complete();
  }

  Future<void> close() async {
    await _sub.cancel();
    await link.close();
    _close();
  }
}
