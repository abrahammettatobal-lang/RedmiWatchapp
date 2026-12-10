// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';

import '../../domain/models.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/xiaomi_link.dart';

/// One feature area of the watch (one protobuf command type).
abstract class WatchService {
  WatchService(this.link, this.events);
  final XiaomiLink link;
  final StreamController<WatchEvent> events;

  int get commandType;

  /// Called after authentication.
  void initialize() {}

  void handle(Command cmd);

  void emit(WatchEvent e) {
    if (!events.isClosed) events.add(e);
  }

  Command cmd(int subtype) => Command(type: commandType, subtype: subtype);

  void send(int subtype, [void Function(Command c)? fill]) {
    final c = cmd(subtype);
    fill?.call(c);
    link.sendCommand(c);
  }
}

/// Formats [t] as the watch expects in weather payloads: 2026-12-10T08:00:00-06:00.
String isoWithColonOffset(DateTime t) {
  final off = t.timeZoneOffset;
  final sign = off.isNegative ? '-' : '+';
  final h = off.inHours.abs().toString().padLeft(2, '0');
  final m = (off.inMinutes.abs() % 60).toString().padLeft(2, '0');
  String two(int v) => v.toString().padLeft(2, '0');
  return '${t.year.toString().padLeft(4, '0')}-${two(t.month)}-${two(t.day)}T${two(t.hour)}:${two(t.minute)}:${two(t.second)}$sign$h:$m';
}

/// Notification timestamp: 20261210T081500.
String compactTimestamp(DateTime t) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${t.year}${two(t.month)}${two(t.day)}T${two(t.hour)}${two(t.minute)}${two(t.second)}';
}
