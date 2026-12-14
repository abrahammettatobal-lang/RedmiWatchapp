// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:collection';
import 'dart:typed_data';

enum Direction { toWatch, fromWatch, info, error }

class LogEntry {
  final DateTime time;
  final Direction direction;
  final String text;
  const LogEntry(this.time, this.direction, this.text);

  String format() {
    final tag = switch (direction) {
      Direction.toWatch => '>>',
      Direction.fromWatch => '<<',
      Direction.info => '--',
      Direction.error => '!!',
    };
    return '${time.toIso8601String()} $tag $text';
  }
}

/// Ring buffer of protocol traffic for the developer screen and bug reports.
/// Callers must never log the auth key or session keys.
class PacketLog {
  PacketLog({this.capacity = 2000});
  final int capacity;
  final _entries = ListQueue<LogEntry>();
  final _listeners = <void Function()>[];

  /// Entries ever added. Unlike the length, it keeps growing once the buffer is full.
  int get total => _total;
  int _total = 0;

  List<LogEntry> get entries => List.unmodifiable(_entries);

  void addListener(void Function() l) => _listeners.add(l);
  void removeListener(void Function() l) => _listeners.remove(l);

  void bytes(Direction d, Uint8List data, {String label = ''}) =>
      _add(LogEntry(DateTime.now(), d, '${label.isEmpty ? '' : '$label '}${hexdump(data)}'));
  void info(String msg) => _add(LogEntry(DateTime.now(), Direction.info, msg));
  void error(String msg) => _add(LogEntry(DateTime.now(), Direction.error, msg));

  void _add(LogEntry e) {
    _entries.addLast(e);
    _total++;
    while (_entries.length > capacity) {
      _entries.removeFirst();
    }
    for (final l in List.of(_listeners)) {
      l();
    }
  }

  void clear() {
    _entries.clear();
    for (final l in List.of(_listeners)) {
      l();
    }
  }

  String export() => _entries.map((e) => e.format()).join('\n');
}

String hexdump(Uint8List data, {int max = 256}) {
  final shown = data.length > max ? data.sublist(0, max) : data;
  final hex = shown.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ');
  return data.length > max ? '$hex … (${data.length} bytes)' : hex;
}
