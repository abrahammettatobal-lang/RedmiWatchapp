// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiSppPacketV1.java, XiaomiSppPacketV2.java,
// XiaomiSppV2SendWindow.java), AGPL-3.0-or-later.

import 'dart:collection';
import 'dart:typed_data';

import 'crypto.dart';

/// Logical channels shared by every transport.
enum Channel { version, authentication, protobufCommand, activity, data, unknown }

// ------------------------------------------------------------------ SPP V1 --

class SppV1 {
  static const preamble = [0xba, 0xdc, 0xfe];
  static const epilogue = 0xef;

  static const chVersion = 0;
  static const chProtoRx = 1;
  static const chProtoTx = 2;
  static const chFitness = 3;
  static const chMass = 5;

  static const dataPlain = 0;
  static const dataEncrypted = 1;
  static const dataAuth = 2;

  static const opRead = 0;
  static const opSend = 2;

  static int rawChannel(Channel c, {bool tx = true}) => switch (c) {
    Channel.version => chVersion,
    Channel.authentication || Channel.protobufCommand => tx ? chProtoTx : chProtoRx,
    Channel.activity => chFitness,
    Channel.data => chMass,
    Channel.unknown => -1,
  };

  static Channel channelFromRaw(int raw) => switch (raw & 0xff) {
    chProtoRx || chProtoTx => Channel.protobufCommand,
    chFitness => Channel.activity,
    chMass => Channel.data,
    chVersion => Channel.version,
    _ => Channel.unknown,
  };

  static int dataTypeFor(Channel c) => switch (c) {
    Channel.authentication => dataAuth,
    Channel.protobufCommand || Channel.version || Channel.data => dataEncrypted,
    _ => dataPlain,
  };

  /// Builds a frame. [payload] is already encrypted (if it must be).
  static Uint8List encodeFrame({
    required Channel channel,
    required int opCode,
    required int frameSerial,
    required int dataType,
    required Uint8List payload,
    bool flag = true,
    bool needsResponse = false,
  }) {
    final b = ByteData(11 + payload.length);
    var o = 0;
    for (final p in preamble) {
      b.setUint8(o++, p);
    }
    b.setUint8(o++, rawChannel(channel) & 0x0f);
    b.setUint8(o++, (flag ? 0x80 : 0) | (needsResponse ? 0x40 : 0));
    b.setUint16(o, payload.length + 3, Endian.little);
    o += 2;
    b.setUint8(o++, opCode & 0xff);
    b.setUint8(o++, frameSerial & 0xff);
    b.setUint8(o++, dataType & 0xff);
    final out = b.buffer.asUint8List();
    out.setRange(o, o + payload.length, payload);
    out[o + payload.length] = epilogue;
    return out;
  }
}

class SppV1Frame {
  final Channel channel;
  final int rawChannel;
  final bool flag;
  final bool needsResponse;
  final int opCode;
  final int frameSerial;
  final int dataType;
  final Uint8List payload;
  const SppV1Frame(
    this.channel,
    this.rawChannel,
    this.flag,
    this.needsResponse,
    this.opCode,
    this.frameSerial,
    this.dataType,
    this.payload,
  );

  /// Returns null when the bytes are not a well-formed frame.
  static SppV1Frame? decode(Uint8List p) {
    if (p.length < 11) return null;
    for (var i = 0; i < 3; i++) {
      if (p[i] != SppV1.preamble[i]) return null;
    }
    var ch = p[3];
    if (ch & 0xf0 != 0) ch = 0x0f;
    final flags = p[4];
    final payloadLength = (p[5] | (p[6] << 8)) - 3;
    if (payloadLength < 0 || payloadLength + 11 > p.length) return null;
    final payload = Uint8List.fromList(p.sublist(10, 10 + payloadLength));
    if (p[10 + payloadLength] != SppV1.epilogue) return null;
    return SppV1Frame(SppV1.channelFromRaw(ch), ch, flags & 0x80 != 0, flags & 0x40 != 0, p[7], p[8], p[9], payload);
  }
}

enum ParseStatus { invalid, incomplete, complete }

class ParseResult {
  final ParseStatus status;
  final int size;
  const ParseResult(this.status, [this.size = 0]);
}

/// Checks whether [buf] starts with a complete V1 frame.
ParseResult sppV1Check(Uint8List buf) {
  if (buf.length < 11) return const ParseResult(ParseStatus.incomplete);
  for (var i = 0; i < 3; i++) {
    if (buf[i] != SppV1.preamble[i]) return const ParseResult(ParseStatus.invalid);
  }
  final size = (buf[5] | (buf[6] << 8)) + 8;
  if (buf.length < size) return const ParseResult(ParseStatus.incomplete);
  return ParseResult(ParseStatus.complete, size);
}

// ------------------------------------------------------------------ SPP V2 --

class SppV2 {
  static const preamble = [0xa5, 0xa5];

  static const typeNack = 0;
  static const typeAck = 1;
  static const typeSessionConfig = 2;
  static const typeData = 3;

  static const opStartSessionRequest = 1;
  static const opStartSessionResponse = 2;
  static const opStopSessionRequest = 3;
  static const opStopSessionResponse = 4;

  static const chProtobuf = 1;
  static const chData = 2;
  static const chActivity = 5;

  static const opPlain = 1;
  static const opEncrypted = 2;

  static int rawChannel(Channel c) => switch (c) {
    Channel.authentication || Channel.protobufCommand => chProtobuf,
    Channel.data => chData,
    Channel.activity => chActivity,
    _ => -1,
  };

  static Channel channelFromRaw(int raw) => switch (raw) {
    chProtobuf => Channel.protobufCommand,
    chActivity => Channel.activity,
    chData => Channel.data,
    _ => Channel.unknown,
  };

  static int opCodeFor(Channel c) => switch (c) {
    Channel.authentication || Channel.data => opPlain,
    Channel.protobufCommand || Channel.activity => opEncrypted,
    _ => -1,
  };

  /// Session config payload, copied byte for byte from the official app's dump.
  static Uint8List sessionConfigPayload(int opCode) => Uint8List.fromList([
    opCode,
    1, 0x03, 0x00, 0x01, 0x00, 0x00, // version 1.0.0
    2, 0x02, 0x00, 0x00, 0xfc, // max frame size 0xfc00
    3, 0x02, 0x00, 0x20, 0x00, // tx window 32
    4, 0x02, 0x00, 0x10, 0x27, // send timeout 10000 ms
  ]);

  static Uint8List encodeFrame(int type, int seq, Uint8List payload) {
    final b = ByteData(8 + payload.length)
      ..setUint8(0, 0xa5)
      ..setUint8(1, 0xa5)
      ..setUint8(2, type & 0x0f)
      ..setUint8(3, seq & 0xff)
      ..setUint16(4, payload.length, Endian.little)
      ..setUint16(6, crc16Arc(payload), Endian.little);
    final out = b.buffer.asUint8List();
    out.setRange(8, 8 + payload.length, payload);
    return out;
  }

  /// Data packet payload: raw channel, opcode, then the (maybe encrypted) bytes.
  static Uint8List dataPayload(Channel channel, Uint8List body, Uint8List Function(Uint8List)? encrypt) {
    final op = opCodeFor(channel);
    final content = op == opEncrypted ? encrypt!(body) : body;
    return Uint8List.fromList([rawChannel(channel) & 0x0f, op & 0xff, ...content]);
  }
}

sealed class SppV2Packet {
  final int seq;
  const SppV2Packet(this.seq);

  static SppV2Packet? decode(Uint8List p) {
    if (p.length < 8 || p[0] != 0xa5 || p[1] != 0xa5) return null;
    final type = p[2] & 0x0f;
    final seq = p[3];
    final len = p[4] | (p[5] << 8);
    final crc = p[6] | (p[7] << 8);
    if (p.length - 8 < len) return null;
    final payload = Uint8List.fromList(p.sublist(8, 8 + len));
    if (crc16Arc(payload) != crc) return null;
    return switch (type) {
      SppV2.typeAck => SppV2Ack(seq),
      SppV2.typeNack => SppV2Nack(seq),
      SppV2.typeSessionConfig => payload.isEmpty ? null : SppV2SessionConfig(seq, payload[0]),
      SppV2.typeData =>
        payload.length < 2
            ? null
            : SppV2Data(
                seq,
                SppV2.channelFromRaw(payload[0] & 0x0f),
                payload[1],
                Uint8List.fromList(payload.sublist(2)),
              ),
      _ => null,
    };
  }
}

class SppV2Ack extends SppV2Packet {
  const SppV2Ack(super.seq);
}

/// The watch expects [seq] next.
class SppV2Nack extends SppV2Packet {
  const SppV2Nack(super.seq);
}

class SppV2SessionConfig extends SppV2Packet {
  final int opCode;
  const SppV2SessionConfig(super.seq, this.opCode);
}

class SppV2Data extends SppV2Packet {
  final Channel channel;
  final int opCode;
  final Uint8List body;
  const SppV2Data(super.seq, this.channel, this.opCode, this.body);
  bool get encrypted => opCode == SppV2.opEncrypted;
}

ParseResult sppV2Check(Uint8List buf) {
  if (buf.length < 8) return const ParseResult(ParseStatus.incomplete);
  if (buf[0] != 0xa5 || buf[1] != 0xa5) return const ParseResult(ParseStatus.invalid);
  final size = 8 + (buf[4] | (buf[5] << 8));
  if (buf.length < size) return const ParseResult(ParseStatus.incomplete);
  return ParseResult(ParseStatus.complete, size);
}

/// Tracks sent data frames until they are acked, so they can be resent.
class SppV2SendWindow {
  static const maxTracked = 128;
  final _unacked = ListQueue<(int, Uint8List)>();
  int _next = 0;

  int nextSequenceNumber() {
    final s = _next;
    _next = (_next + 1) & 0xff;
    return s;
  }

  void onSent(int seq, Uint8List frame) {
    _unacked.addLast((seq, frame));
    while (_unacked.length > maxTracked) {
      _unacked.removeFirst();
    }
  }

  /// Returns how many frames were released (0 if [seq] is not pending).
  int onAck(int seq) {
    if (!_unacked.any((f) => f.$1 == seq)) return 0;
    var released = 0;
    while (true) {
      final f = _unacked.removeFirst();
      released++;
      if (f.$1 == seq) break;
    }
    return released;
  }

  int get oldestUnacked => _unacked.isEmpty ? -1 : _unacked.first.$1;
  bool get isEmpty => _unacked.isEmpty;
  List<Uint8List> get unackedFrames => [for (final f in _unacked) f.$2];

  void clear() {
    _unacked.clear();
    _next = 0;
  }
}

/// First byte offset after 0 that could start a frame with [firstPreambleByte].
int nextFrameOffset(Uint8List buf, int firstPreambleByte) {
  for (var i = 1; i < buf.length; i++) {
    if (buf[i] == firstPreambleByte) return i;
  }
  return -1;
}
