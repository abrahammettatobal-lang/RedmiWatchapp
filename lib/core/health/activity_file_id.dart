// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge's XiaomiActivityFileId (AGPL-3.0), see NOTICE.

import 'dart:typed_data';

enum ActivityFileType { activity, sports, unknown }

enum ActivityDetailType { details, summary, gpsTrack, unknown }

/// Identifies one recorded file on the watch: 7 bytes, little endian.
/// u32 timestamp, i8 timezone (15 min blocks), u8 version, u8 flags
/// (bit 7 type, bits 2..6 subtype, bits 0..1 detail type).
class ActivityFileId implements Comparable<ActivityFileId> {
  const ActivityFileId({
    required this.timestamp,
    required this.timezone,
    required this.typeCode,
    required this.subtype,
    required this.detailCode,
    required this.version,
  });

  /// Seconds since the epoch, UTC.
  final int timestamp;
  final int timezone;
  final int typeCode;
  final int subtype;
  final int detailCode;
  final int version;

  static const subtypeDaily = 0x00;
  static const subtypeSleepStages = 0x03;
  static const subtypeManualSamples = 0x06;
  static const subtypeSleep = 0x08;

  DateTime get time => DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true);

  ActivityFileType get type => switch (typeCode) {
    0 => ActivityFileType.activity,
    1 => ActivityFileType.sports,
    _ => ActivityFileType.unknown,
  };

  ActivityDetailType get detail => switch (detailCode) {
    0 => ActivityDetailType.details,
    1 => ActivityDetailType.summary,
    2 => ActivityDetailType.gpsTrack,
    _ => ActivityDetailType.unknown,
  };

  /// Summaries first, so a workout's summary is known before its GPS track.
  int get fetchOrder => switch (detail) {
    ActivityDetailType.summary => 0,
    ActivityDetailType.details => 1,
    ActivityDetailType.gpsTrack => 2,
    ActivityDetailType.unknown => 3,
  };

  static ActivityFileId fromBytes(Uint8List b, [int offset = 0]) {
    final d = ByteData.sublistView(b, offset, offset + 7);
    final flags = d.getUint8(6);
    return ActivityFileId(
      timestamp: d.getUint32(0, Endian.little),
      timezone: d.getInt8(4),
      version: d.getUint8(5),
      typeCode: (flags >> 7) & 1,
      subtype: (flags & 127) >> 2,
      detailCode: flags & 3,
    );
  }

  /// Parses a list of 7-byte ids as sent by the watch, skipping empty ones.
  static List<ActivityFileId> listFrom(List<int> bytes) {
    if (bytes.length % 7 != 0) return const [];
    final b = Uint8List.fromList(bytes);
    return [for (var o = 0; o < b.length; o += 7) ActivityFileId.fromBytes(b, o)]
        .where((f) => !(f.timestamp == 0 && f.version == 0))
        .toList();
  }

  Uint8List toBytes() {
    final d = ByteData(7)
      ..setUint32(0, timestamp, Endian.little)
      ..setInt8(4, timezone)
      ..setUint8(5, version)
      ..setUint8(6, (typeCode << 7 | subtype << 2 | detailCode) & 0xff);
    return d.buffer.asUint8List();
  }

  @override
  int compareTo(ActivityFileId o) {
    for (final c in [
      timestamp.compareTo(o.timestamp),
      timezone.compareTo(o.timezone),
      typeCode.compareTo(o.typeCode),
      subtype.compareTo(o.subtype),
      fetchOrder.compareTo(o.fetchOrder),
      version.compareTo(o.version),
    ]) {
      if (c != 0) return c;
    }
    return 0;
  }

  @override
  bool operator ==(Object other) =>
      other is ActivityFileId &&
      other.timestamp == timestamp &&
      other.timezone == timezone &&
      other.typeCode == typeCode &&
      other.subtype == subtype &&
      other.detailCode == detailCode &&
      other.version == version;

  @override
  int get hashCode => Object.hash(timestamp, timezone, typeCode, subtype, detailCode, version);

  /// File name used when the raw bytes are kept on disk.
  String get fileName {
    final t = time;
    String two(int v) => v.toString().padLeft(2, '0');
    String hex(int v) => v.toRadixString(16).toUpperCase().padLeft(2, '0');
    return '${t.year}${two(t.month)}${two(t.day)}T${two(t.hour)}${two(t.minute)}${two(t.second)}'
        '_${hex(typeCode)}_${hex(subtype)}_${hex(detailCode)}_v$version.bin';
  }

  @override
  String toString() => 'ActivityFileId($fileName)';
}
