// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge's Xiaomi activity parsers (AGPL-3.0), see NOTICE:
// DailyDetailsParser, DailySummaryParser, SleepStagesParser, SleepDetailsParser, WorkoutGpsParser,
// XiaomiComplexActivityParser and parts of WorkoutSummaryParser.

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:archive/archive.dart' show getCrc32;

import '../../domain/models.dart';
import 'activity_file_id.dart';

/// What one recorded file contributed.
class ParsedActivity {
  ParsedActivity(this.fileId);
  final ActivityFileId fileId;
  final samples = <ActivitySample>[];
  final sleep = <SleepSegment>[];
  WorkoutPart? workout;
  DailyTotals? totals;
  bool understood = true;
}

/// Part of a workout. The summary, details and GPS track arrive as separate
/// files sharing the same timestamp; [mergeWorkouts] puts them together.
class WorkoutPart {
  WorkoutPart(this.key, this.type, this.start);
  final String key;
  final String type;
  final DateTime start;
  DateTime? end;
  int? activeSeconds;
  int? calories;
  double? distanceKm;
  int? avgHeartRate;
  int? maxHeartRate;
  int? steps;
  List<GpsPoint> track = const [];
}

class ActivityParseError implements Exception {
  const ActivityParseError(this.message);
  final String message;
  @override
  String toString() => 'ActivityParseError: $message';
}

/// Little-endian reader over a byte list.
class _Reader {
  _Reader(Uint8List b, [this.pos = 0, int? limit]) : d = ByteData.sublistView(b), limit = limit ?? b.length;
  final ByteData d;
  int pos;
  int limit;
  int get remaining => limit - pos;
  void _need(int n) {
    if (pos + n > limit) throw const ActivityParseError('El archivo de actividad se cortó antes de tiempo.');
  }

  int u8() {
    _need(1);
    return d.getUint8(pos++);
  }

  int u16() {
    _need(2);
    final v = d.getUint16(pos, Endian.little);
    pos += 2;
    return v;
  }

  int u16be() {
    _need(2);
    final v = d.getUint16(pos, Endian.big);
    pos += 2;
    return v;
  }

  int i16() {
    _need(2);
    final v = d.getInt16(pos, Endian.little);
    pos += 2;
    return v;
  }

  int u32() {
    _need(4);
    final v = d.getUint32(pos, Endian.little);
    pos += 4;
    return v;
  }

  int i32() {
    _need(4);
    final v = d.getInt32(pos, Endian.little);
    pos += 4;
    return v;
  }

  int u32be() {
    _need(4);
    final v = d.getUint32(pos, Endian.big);
    pos += 4;
    return v;
  }

  int u64be() {
    _need(8);
    final v = d.getUint64(pos, Endian.big);
    pos += 8;
    return v;
  }

  double f32() {
    _need(4);
    final v = d.getFloat32(pos, Endian.little);
    pos += 4;
    return v;
  }

  Uint8List bytes(int n) {
    _need(n);
    final v = Uint8List.sublistView(d, pos, pos + n);
    pos += n;
    return Uint8List.fromList(v);
  }

  void skip(int n) {
    _need(n);
    pos += n;
  }
}

/// Header nibbles describe which value groups are present in each record.
class _ComplexActivityParser {
  _ComplexActivityParser(this.header, this._r);
  final Uint8List header;
  final _Reader _r;
  int _group = -1;
  int _bits = 0;
  int _val = 0;

  void reset() {
    _group = -1;
    _bits = 0;
    _val = 0;
  }

  int _consume(int n) => switch (n) {
    8 => _r.u8(),
    16 => _r.u16(),
    32 => _r.i32(),
    _ => throw ArgumentError('bits $n'),
  };

  int get _nibble {
    final b = header[_group ~/ 2];
    return _group.isEven ? (b & 0xf0) >> 4 : b & 0x0f;
  }

  bool nextGroup(int nBits) {
    _group++;
    if (_group >= header.length * 2) {
      _consume(nBits);
      return false;
    }
    if (_nibble & 8 == 0) return false;
    _bits = nBits;
    _val = _consume(nBits);
    return _nibble & 8 != 0;
  }

  bool isValid(int idx) => _nibble & (1 << (2 - idx)) != 0;
  bool get hasFirst => isValid(0);
  bool get hasSecond => isValid(1);
  bool get hasThird => isValid(2);

  int get(int idx, int nBits) {
    final shift = _bits - idx - nBits;
    return (_val & (((1 << nBits) - 1) << shift)) >> shift;
  }
}

/// Checks the trailing CRC32 of a fetched file.
bool activityCrcValid(Uint8List data) {
  if (data.length < 13) return false;
  final expected = ByteData.sublistView(data).getUint32(data.length - 4, Endian.little);
  return getCrc32(Uint8List.sublistView(data, 0, data.length - 4)) == expected;
}

bool _validBit(Uint8List header, int i) => header[i ~/ 8] & (1 << (7 - (i % 8))) != 0;

String workoutTypeName(int subtype) => switch (subtype) {
  0x01 => 'Carrera al aire libre',
  0x02 || 0x16 => 'Caminata al aire libre',
  0x03 => 'Caminadora',
  0x06 || 0x17 => 'Ciclismo al aire libre',
  0x07 => 'Ciclismo en interior',
  0x08 => 'Entrenamiento libre',
  0x09 => 'Natación en alberca',
  0x0B => 'Elíptica',
  0x0D => 'Remo',
  0x0E => 'Saltar la cuerda',
  0x10 => 'HIIT',
  _ => 'Entrenamiento',
};

/// Sleep stage codes as Gadgetbridge stores them: 2 deep, 3 light, 4 REM, 5 awake.
SleepStage? stageFromCode(int code) => switch (code) {
  2 => SleepStage.deep,
  3 => SleepStage.light,
  4 => SleepStage.rem,
  5 => SleepStage.awake,
  _ => null,
};

int _decodeDetailsStage(int raw) => switch (raw) {
  0 => 5,
  1 => 3,
  2 => 2,
  3 => 4,
  4 => 0,
  _ => 1,
};

/// Parses one complete file (file id, padding, body, CRC32).
ParsedActivity parseActivityFile(Uint8List data) {
  final id = ActivityFileId.fromBytes(data);
  final out = ParsedActivity(id);
  switch (id.type) {
    case ActivityFileType.activity:
      switch (id.subtype) {
        case ActivityFileId.subtypeDaily when id.detail == ActivityDetailType.details:
          _dailyDetails(id, data, out);
        case ActivityFileId.subtypeDaily when id.detail == ActivityDetailType.summary:
          _dailySummary(id, data, out);
        case ActivityFileId.subtypeSleepStages when id.detail == ActivityDetailType.details:
          _sleepStages(id, data, out);
        case ActivityFileId.subtypeSleep:
          _sleepDetails(id, data, out);
        default:
          out.understood = false;
      }
    case ActivityFileType.sports:
      switch (id.detail) {
        case ActivityDetailType.summary:
          _workoutSummary(id, data, out);
        case ActivityDetailType.gpsTrack:
          _workoutGps(id, data, out);
        default:
          out.understood = false; // per-second workout details are not parsed yet
      }
    case ActivityFileType.unknown:
      out.understood = false;
  }
  return out;
}

void _dailyDetails(ActivityFileId id, Uint8List data, ParsedActivity out) {
  final v = id.version;
  final headerSize = switch (v) {
    1 || 2 => 4,
    3 => 5,
    4 => 6,
    _ => -1,
  };
  if (headerSize < 0) {
    out.understood = false;
    return;
  }
  final r = _Reader(data, 8, data.length - 4);
  final header = r.bytes(headerSize);
  final p = _ComplexActivityParser(header, r);
  var t = id.timestamp;
  while (r.remaining > 0) {
    p.reset();
    var extra = 0;
    var steps = 0;
    var calories = 0;
    int? hr, spo2, stress;
    if (p.nextGroup(16)) {
      if (p.hasSecond) extra = p.get(1, 1);
      if (p.hasThird) steps = p.get(2, 14);
    }
    if (p.nextGroup(8) && p.hasSecond) calories = p.get(2, 6);
    p.nextGroup(8);
    p.nextGroup(16); // distance (m)
    if (p.nextGroup(8) && p.hasFirst) hr = p.get(0, 8);
    p.nextGroup(8); // energy
    p.nextGroup(16);
    if (v >= 3) {
      if (p.nextGroup(8) && p.hasFirst) spo2 = p.get(0, 8);
      if (p.nextGroup(8) && p.hasFirst) {
        final s = p.get(0, 8);
        if (s != 255) stress = s;
      }
    }
    if (extra == 1) r.u8();
    if (v >= 4) {
      p.nextGroup(16);
      p.nextGroup(16);
    }
    out.samples.add(
      ActivitySample(
        time: DateTime.fromMillisecondsSinceEpoch(t * 1000, isUtc: true),
        steps: steps,
        heartRate: hr == null || hr == 0 || hr == 255 ? null : hr,
        spo2: spo2 == null || spo2 == 0 || spo2 == 255 ? null : spo2,
        stress: stress,
        calories: calories.toDouble(),
      ),
    );
    t += 60;
  }
}

/// Byte size of each slot in the daily summary, in file order. A slot always
/// takes its bytes; its value counts only when its bit in the header is set.
const _summarySlots = [4, 2, 1, 1, 1, 4, 1, 4, 1, 1, 1, 1, 3, 2, 2, 1, 1, 4, 1, 4, 1, 2, 2, 1, 1, 1, 1, 2, 1, 1, 2, 2];

void _dailySummary(ActivityFileId id, Uint8List data, ParsedActivity out) {
  final v = id.version;
  final headerSize = switch (v) {
    2 => 2,
    3 || 4 => 3,
    5 => 4,
    _ => 0,
  };
  if (headerSize == 0) {
    out.understood = false;
    return;
  }
  final slotCount = v == 2 ? 15 : (v == 5 ? 32 : 21);
  final r = _Reader(data, 8, data.length - 4);
  final header = r.bytes(headerSize);
  // The watch sends some finished days with nothing marked; those carry no data.
  if (header.every((b) => b == 0)) return;
  bool valid(int i) => (header[i ~/ 8] >> (7 - i % 8)) & 1 == 1;
  final values = <int, int>{};
  for (var i = 0; i < slotCount; i++) {
    final size = _summarySlots[i];
    final x = switch (size) {
      1 => r.u8(),
      2 => r.u16(),
      3 => r.u8() | r.u8() << 8 | r.u8() << 16,
      _ => r.u32(),
    };
    if (valid(i)) values[i] = x;
  }
  int? hr(int i) {
    final x = values[i];
    return x == null || x == 0 || x == 255 ? null : x;
  }

  final local = DateTime.fromMillisecondsSinceEpoch((id.timestamp + id.timezone * 900) * 1000, isUtc: true);
  final standing = values[12];
  var standingHours = 0;
  for (var b = standing ?? 0; b != 0; b >>= 1) {
    standingHours += b & 1;
  }
  out.totals = DailyTotals(
    day: DateTime.utc(local.year, local.month, local.day),
    steps: values[0],
    activeCalories: values[1],
    restingHr: hr(3),
    maxHr: hr(4),
    minHr: hr(6),
    avgHr: hr(8),
    avgStress: hr(9),
    calories: values[13],
    avgSpo2: slotCount > 20 ? hr(20) : null,
    standingHours: standing == null ? null : standingHours,
  );
}

List<SleepSegment> _segments(List<(int, int)> stages, int endSeconds) {
  final out = <SleepSegment>[];
  for (var i = 0; i < stages.length; i++) {
    final stage = stageFromCode(stages[i].$2);
    if (stage == null) continue;
    final startMs = stages[i].$1;
    final endMs = i + 1 < stages.length ? stages[i + 1].$1 : endSeconds * 1000;
    if (endMs <= startMs) continue;
    out.add(
      SleepSegment(
        DateTime.fromMillisecondsSinceEpoch(startMs, isUtc: true),
        DateTime.fromMillisecondsSinceEpoch(endMs, isUtc: true),
        stage,
      ),
    );
  }
  return out;
}

void _sleepStages(ActivityFileId id, Uint8List data, ParsedActivity out) {
  if (id.version != 2) {
    out.understood = false;
    return;
  }
  final r = _Reader(data, 8, data.length - 4);
  r.skip(7);
  final duration = r.i16();
  final bed = r.u32();
  final wake = r.u32();
  r.skip(3 + 8); // unknown, then deep/light/REM/awake minutes
  if (bed == 0 || wake == 0 || duration == 0) return;
  r.u8();
  final stages = <(int, int)>[];
  while (r.remaining >= 5) {
    final t = r.u32();
    stages.add((t * 1000, r.u8()));
  }
  out.sleep.addAll(_segments(stages, wake));
  if (out.sleep.isEmpty) {
    out.sleep.add(
      SleepSegment(
        DateTime.fromMillisecondsSinceEpoch(bed * 1000, isUtc: true),
        DateTime.fromMillisecondsSinceEpoch(wake * 1000, isUtc: true),
        SleepStage.light,
      ),
    );
  }
}

bool _stagePacketHeader(_Reader r) {
  while (r.remaining >= 17) {
    if (r.u32be() == 0xfffcfafb) return true;
    r.pos -= 3;
  }
  return false;
}

void _sleepDetails(ActivityFileId id, Uint8List data, ParsedActivity out) {
  final v = id.version;
  final headerSize = switch (v) {
    1 || 2 || 3 || 4 => 1,
    5 => 2,
    _ => -1,
  };
  if (headerSize < 0) {
    out.understood = false;
    return;
  }
  // Some older captures lack the CRC; parse to the end in that case.
  final end = activityCrcValid(data) ? data.length - 4 : data.length;
  final r = _Reader(data, 8, end);
  final header = r.bytes(headerSize);
  var idx = 0;
  r.u8(); // still awake flag
  idx++;
  final bed = r.u32();
  idx++;
  final wake = r.u32();
  idx++;
  if (v >= 4) {
    if (_validBit(header, idx)) r.u8(); // sleep quality
    idx++;
  }
  if (v >= 5) {
    r.skip(9 + 8);
    idx += 5;
  }
  for (final (minVersion, width) in [(0, 1), (0, 1), (3, 4)]) {
    if (v < minVersion) continue;
    if (_validBit(header, idx)) {
      r.u16();
      final count = r.u16();
      if (count > 0) {
        if (v >= 2) r.u32();
        r.skip(count * width);
      }
    }
    idx++;
  }
  final stages = <(int, int)>[];
  try {
    while (r.remaining >= 17) {
      if (!_stagePacketHeader(r)) break;
      r.u8(); // header length
      final ts = r.u64be();
      r.u8(); // parity
      final type = r.u8();
      final len = r.u16be();
      if (const {0x2, 0x3, 0x9, 0xc, 0xd, 0xe, 0xf, 0x12}.contains(type)) continue;
      final body = r.bytes(len);
      if (type == 17) {
        final br = _Reader(body);
        var current = ts * 1000;
        for (var i = 0; i < len ~/ 2; i++) {
          final val = br.u16be();
          stages.add((current, _decodeDetailsStage(val >> 12)));
          current += (val & 0xfff) * 60000;
        }
      }
    }
  } on ActivityParseError {
    // keep what was read
  }
  if (bed == 0 || wake == 0) return;
  out.sleep.addAll(_segments(stages, wake));
  if (out.sleep.isEmpty && wake > bed) {
    out.sleep.add(
      SleepSegment(
        DateTime.fromMillisecondsSinceEpoch(bed * 1000, isUtc: true),
        DateTime.fromMillisecondsSinceEpoch(wake * 1000, isUtc: true),
        SleepStage.light,
      ),
    );
  }
}

String workoutKey(ActivityFileId id) => '${id.timestamp}-${id.subtype}';

/// Reads the fields every summary layout starts with (start, end, active
/// seconds), plus calories, distance and heart rate for the layouts whose
/// offsets are known. The header length varies by model and version, so it is
/// found by locating the start time, which always equals the file timestamp.
void _workoutSummary(ActivityFileId id, Uint8List data, ParsedActivity out) {
  final w = WorkoutPart(workoutKey(id), workoutTypeName(id.subtype), id.time);
  out.workout = w;
  final d = ByteData.sublistView(data);
  int? base;
  for (var h = 1; h <= 12 && 8 + h + 12 <= data.length; h++) {
    if (d.getUint32(8 + h, Endian.little) == id.timestamp) {
      base = 8 + h;
      break;
    }
  }
  if (base == null) {
    out.understood = false;
    return;
  }
  final r = _Reader(data, base);
  r.u32();
  final end = r.u32();
  final active = r.u32();
  if (end > id.timestamp) w.end = DateTime.fromMillisecondsSinceEpoch(end * 1000, isUtc: true);
  w.activeSeconds = active;
  try {
    switch (id.subtype) {
      case 0x01 || 0x02 when id.version == 4:
        w.distanceKm = r.u32() / 1000;
        w.calories = r.u32();
        r.skip(12);
        w.steps = r.u32();
        r.skip(2);
        w.avgHeartRate = r.u8();
        w.maxHeartRate = r.u8();
      case 0x08 when const {7, 8, 9, 10, 11}.contains(id.version):
        w.calories = r.u16();
        w.avgHeartRate = r.u8();
        w.maxHeartRate = r.u8();
      case 0x07 when id.version == 8 || id.version == 9:
        r.skip(4);
        w.calories = r.u16();
        r.skip(4);
        w.avgHeartRate = r.u8();
        w.maxHeartRate = r.u8();
    }
  } on ActivityParseError {
    // keep the times
  }
  if (w.avgHeartRate == 0) w.avgHeartRate = null;
  if (w.maxHeartRate == 0) w.maxHeartRate = null;
}

void _workoutGps(ActivityFileId id, Uint8List data, ParsedActivity out) {
  final size = switch (id.version) {
    1 => 12,
    2 => 18,
    3 => 26,
    _ => -1,
  };
  final w = WorkoutPart(workoutKey(id), workoutTypeName(id.subtype), id.time);
  out.workout = w;
  if (size < 0) {
    out.understood = false;
    return;
  }
  final r = _Reader(data, 9, data.length - 4);
  final pts = <GpsPoint>[];
  while (r.remaining >= size) {
    final t = r.u32();
    final lon = r.f32();
    final lat = r.f32();
    double? alt;
    if (id.version >= 2) r.skip(6);
    if (id.version == 3) {
      alt = r.f32();
      r.skip(4);
    }
    if (lat == 0 && lon == 0) continue; // no fix
    pts.add(GpsPoint(DateTime.fromMillisecondsSinceEpoch(t * 1000, isUtc: true), lat, lon, altitude: alt));
  }
  w.track = pts;
}

/// Combines summary and GPS parts that belong to the same workout.
List<Workout> mergeWorkouts(Iterable<WorkoutPart> parts) {
  final byKey = <String, WorkoutPart>{};
  for (final p in parts) {
    final e = byKey[p.key];
    if (e == null) {
      byKey[p.key] = p;
      continue;
    }
    e.end ??= p.end;
    e.activeSeconds ??= p.activeSeconds;
    e.calories ??= p.calories;
    e.distanceKm ??= p.distanceKm;
    e.avgHeartRate ??= p.avgHeartRate;
    e.maxHeartRate ??= p.maxHeartRate;
    e.steps ??= p.steps;
    if (e.track.isEmpty) e.track = p.track;
  }
  return [
    for (final p in byKey.values)
      Workout(
        id: p.key,
        type: p.type,
        start: p.start,
        end:
            p.end ??
            (p.activeSeconds != null
                ? p.start.add(Duration(seconds: p.activeSeconds!))
                : (p.track.isNotEmpty ? p.track.last.time : p.start)),
        calories: p.calories ?? 0,
        distanceKm: p.distanceKm ?? (p.track.length > 1 ? trackDistanceKm(p.track) : null),
        avgHeartRate: p.avgHeartRate,
        track: p.track,
      ),
  ]..sort((a, b) => a.start.compareTo(b.start));
}

/// Great-circle length of a track.
double trackDistanceKm(List<GpsPoint> t) {
  var sum = 0.0;
  for (var i = 1; i < t.length; i++) {
    sum += _haversineKm(t[i - 1].lat, t[i - 1].lon, t[i].lat, t[i].lon);
  }
  return sum;
}

double _haversineKm(double lat1, double lon1, double lat2, double lon2) {
  const r = 6371.0;
  double rad(double d) => d * math.pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLon = rad(lon2 - lon1);
  final a =
      math.pow(math.sin(dLat / 2), 2) + math.cos(rad(lat1)) * math.cos(rad(lat2)) * math.pow(math.sin(dLon / 2), 2);
  return 2 * r * math.asin(math.sqrt(a));
}
