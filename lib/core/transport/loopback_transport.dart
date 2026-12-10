// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:typed_data';

import '../../domain/models.dart';
import 'transport.dart';

/// In-memory transport for protocol unit tests: what the app writes appears in
/// [written]; [feed] pushes bytes as if the watch had sent them.
class LoopbackTransport implements WatchTransport {
  LoopbackTransport({this.maxWriteSize = 244, this.kind = TransportKind.ble});

  @override
  final int maxWriteSize;
  @override
  final TransportKind kind;

  final written = <Uint8List>[];
  final _in = StreamController<Uint8List>.broadcast();
  final _link = StreamController<bool>.broadcast();
  void Function(Uint8List data)? onWrite;

  @override
  Stream<Uint8List> get incoming => _in.stream;
  @override
  Stream<bool> get linkUp => _link.stream;

  void feed(Uint8List data) => _in.add(data);

  @override
  Future<void> connect(String deviceId) async => _link.add(true);
  @override
  Future<void> disconnect() async => _link.add(false);
  @override
  Future<void> write(Uint8List data) async {
    written.add(data);
    onWrite?.call(data);
  }
}
