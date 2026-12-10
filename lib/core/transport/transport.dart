// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:typed_data';

import '../../domain/models.dart';

/// Moves raw bytes between the app and the watch. Framing, encryption and
/// protobuf live above this layer.
abstract class WatchTransport {
  TransportKind get kind;

  /// Bytes as they arrive (one notification / one socket read each).
  Stream<Uint8List> get incoming;

  /// true while the link is up.
  Stream<bool> get linkUp;

  Future<void> connect(String deviceId);
  Future<void> disconnect();
  Future<void> write(Uint8List data);

  /// Largest payload a single [write] call may carry.
  int get maxWriteSize;
}

class FoundWatch {
  final String id;
  final String name;
  final int? rssi;
  final TransportKind kind;
  const FoundWatch(this.id, this.name, this.kind, {this.rssi});

  /// Redmi Watch 6 advertises as "Redmi Watch 6" (plus a short suffix on some units).
  bool get looksLikeRedmiWatch => name.toLowerCase().contains('redmi watch');
}

class TransportException implements Exception {
  final String message;
  const TransportException(this.message);
  @override
  String toString() => 'TransportException: $message';
}
