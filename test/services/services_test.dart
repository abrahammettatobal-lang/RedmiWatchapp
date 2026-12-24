// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:metta_watch/app/session.dart' show WatchSession;
import 'package:metta_watch/core/health/activity_file_id.dart';
import 'package:metta_watch/core/health/activity_parsers.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi.pb.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_clock.pb.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_common.pb.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_fitness.pb.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_mass.pb.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_system.pb.dart' as sys;
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_thirdparty_app.pb.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_watch_face.pb.dart';
import 'package:metta_watch/core/protocol/xiaomi_link.dart';
import 'package:metta_watch/core/services/health_service.dart';
import 'package:metta_watch/core/services/install_service.dart';
import 'package:metta_watch/core/services/notification_service.dart';
import 'package:metta_watch/core/services/schedule_service.dart';
import 'package:metta_watch/core/services/system_service.dart';
import 'package:metta_watch/core/services/weather_service.dart';
import 'package:metta_watch/core/transport/loopback_transport.dart';
import 'package:metta_watch/core/xiaomi_watch.dart';
import 'package:metta_watch/data/database.dart' show summarize;
import 'package:metta_watch/domain/models.dart';
import 'package:metta_watch/remote/codec.dart';
import 'package:metta_watch/services/watch_api.dart';
import 'package:metta_watch/services/notification_bridge.dart' show NotificationBridge;

import '../protocol/upload_vectors.dart';
import '../support/fake_watch.dart';

Uint8List h(String s) =>
    Uint8List.fromList([for (var i = 0; i < s.length; i += 2) int.parse(s.substring(i, i + 2), radix: 16)]);
String hexOf(List<int> b) => b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
final secret = h('0123456789abcdeffedcba9876543210');

Uint8List rpkFile({String pkg = 'com.metta.hola', String name = 'Hola'}) {
  final a = Archive()
    ..addFile(
      ArchiveFile.bytes(
        'manifest.json',
        utf8.encode(jsonEncode({'package': pkg, 'name': name, 'versionName': '1.2.0', 'versionCode': 3})),
      ),
    )
    ..addFile(ArchiveFile.bytes('app.js', utf8.encode('console.log(1)')));
  return Uint8List.fromList(ZipEncoder().encode(a));
}

Uint8List watchfaceV1({int id = 123456, String name = 'Mi carátula'}) {
  final b = Uint8List(0x200);
  b[0] = 0x5a;
  b[1] = 0xa5;
  final idBytes = utf8.encode('$id');
  b.setRange(0x28, 0x28 + idBytes.length, idBytes);
  final n = utf8.encode(name);
  b.setRange(0x68, 0x68 + n.length, n);
  return b;
}

/// Builds a fetched activity file: id, padding, body, CRC32.
Uint8List activityFile(ActivityFileId id, List<int> body) {
  final b = BytesBuilder()
    ..add(id.toBytes())
    ..addByte(0)
    ..add(body);
  final data = b.takeBytes();
  final crc = getCrc32(data);
  return Uint8List.fromList([...data, ...(ByteData(4)..setUint32(0, crc, Endian.little)).buffer.asUint8List()]);
}

List<int> u16(int v) => (ByteData(2)..setUint16(0, v, Endian.little)).buffer.asUint8List();
List<int> u32(int v) => (ByteData(4)..setUint32(0, v, Endian.little)).buffer.asUint8List();
List<int> f32(double v) => (ByteData(4)..setFloat32(0, v, Endian.little)).buffer.asUint8List();

const t0 = 1765360800; // 2025-12-10T10:00:00Z

ActivityFileId dailyId() =>
    const ActivityFileId(timestamp: t0, timezone: -24, typeCode: 0, subtype: 0, detailCode: 0, version: 2);

Uint8List dailyFile() {
  // groups: steps(16) cal(8) ?(8) distance(16) hr(8) energy(8) ?(16)
  final header = [0xBA, 0x8C, 0xC8, 0x80];
  final body = <int>[...header];
  for (final (steps, cal, hr) in [(12, 3, 70), (40, 5, 95), (0, 0, 0)]) {
    body
      ..addAll(u16(steps))
      ..add(cal)
      ..add(0)
      ..addAll(u16(30))
      ..add(hr)
      ..add(0)
      ..addAll(u16(0));
  }
  return activityFile(dailyId(), body);
}

Uint8List gpsFile() {
  const id = ActivityFileId(timestamp: t0, timezone: -24, typeCode: 1, subtype: 1, detailCode: 2, version: 1);
  final body = <int>[0x80];
  for (var i = 0; i < 3; i++) {
    body
      ..addAll(u32(t0 + i * 10))
      ..addAll(f32(-99.1332 + i * 0.001))
      ..addAll(f32(19.4326));
  }
  return activityFile(id, body);
}

Uint8List runSummaryFile() {
  const id = ActivityFileId(timestamp: t0, timezone: -24, typeCode: 1, subtype: 1, detailCode: 1, version: 4);
  final body = <int>[
    0xff, 0xff, 0xff, 0xff, // header
    ...u32(t0), ...u32(t0 + 1800), ...u32(1750), // start, end, active
    ...u32(5230), ...u32(410), // distance m, kcal
    ...u32(0), ...u32(0), ...u32(0), // pace max/min, unknown
    ...u32(6100), ...u16(0), // steps, unknown
    148, 171, 90, // HR avg/max/min
  ];
  return activityFile(id, body);
}

Uint8List sleepStagesFile() {
  const id = ActivityFileId(timestamp: t0, timezone: -24, typeCode: 0, subtype: 3, detailCode: 0, version: 2);
  const bed = t0 - 8 * 3600;
  const wake = t0 - 1 * 3600;
  final body = <int>[
    ...List.filled(7, 0),
    ...u16(420),
    ...u32(bed),
    ...u32(wake),
    0,
    0,
    0,
    ...u16(90),
    ...u16(240),
    ...u16(80),
    ...u16(10),
    0,
    ...u32(bed),
    3,
    ...u32(bed + 3600),
    2,
    ...u32(bed + 7200),
    4,
    ...u32(wake - 600),
    5,
  ];
  return activityFile(id, body);
}

List<Uint8List> chunked(Uint8List data, int size) {
  final parts = <Uint8List>[];
  final total = (data.length + size - 1) ~/ size;
  for (var i = 0; i < total; i++) {
    final end = (i + 1) * size < data.length ? (i + 1) * size : data.length;
    parts.add(Uint8List.fromList([...u16(total), ...u16(i + 1), ...data.sublist(i * size, end)]));
  }
  return parts;
}

void main() {
  group('data upload', () {
    test('chunks match the Python reference', () {
      final data = h(uploadData);
      expect(DataUploadService.buildChunks(64, data, 64).map(hexOf).toList(), rpk64);
      expect(DataUploadService.buildChunks(16, data, 100, resumePosition: 120).map(hexOf).toList(), face100resume);
    });
  });

  group('file inspector', () {
    test('reads an rpk manifest', () {
      final f = FileInspector.inspect(rpkFile(), fileName: 'hola.rpk');
      expect(f.kind, InstallableKind.quickApp);
      expect(f.id, 'com.metta.hola');
      expect(f.name, 'Hola');
      expect(f.version, '1.2.0');
      expect(f.versionCode, 3);
    });

    test('reads a v1 watchface', () {
      final f = FileInspector.inspect(watchfaceV1(), fileName: 'cara.bin');
      expect(f.kind, InstallableKind.watchface);
      expect(f.id, '123456');
      expect(f.name, 'Mi carátula');
    });

    test('v3 watchface needs digits in the file name', () {
      final b = Uint8List(200)..setRange(0, 8, [0, 0, 6, 7, 0, 2, 0, 1]);
      b[20] = 4;
      b.setRange(21, 25, utf8.encode('Azul'));
      expect(FileInspector.inspect(b, fileName: '998877.face').id, '998877');
      expect(() => FileInspector.inspect(b, fileName: 'azul.face'), throwsA(isA<InvalidInstallFile>()));
    });

    test('refuses firmware and unknown files', () {
      expect(
        () => FileInspector.inspect(Uint8List.fromList([96, 90, 90, 1, 126, 0, 0, 0])),
        throwsA(isA<InvalidInstallFile>()),
      );
      expect(() => FileInspector.inspect(Uint8List.fromList(List.filled(64, 7))), throwsA(isA<InvalidInstallFile>()));
    });
  });

  group('builders', () {
    test('alarm repeat modes round-trip', () {
      for (final mask in [0, 0x7f, 0x1f, 0x60, 0x41]) {
        final a = Alarm(id: 4, hour: 6, minute: 45, repeatMask: mask, smart: mask == 0x1f);
        final back = ScheduleService.alarmFrom(AlarmInfo(id: 4, alarmDetails: ScheduleService.detailsFor(a)));
        expect(back.repeatMask, mask);
        expect(back.hour, 6);
        expect(back.minute, 45);
        expect(back.smart, mask == 0x1f);
      }
      expect(
        ScheduleService.detailsFor(const Alarm(id: 1, hour: 7, minute: 0, repeatMask: 0x7f)).repeatMode,
        ScheduleService.repeatDaily,
      );
    });

    test('clock carries the offset in 15-minute units', () {
      final now = DateTime.now();
      final c = SystemService.buildClock(now, 'America/Mexico_City', use24h: false);
      expect(c.system.clock.timezone.zoneOffset, now.timeZoneOffset.inMinutes ~/ 15);
      expect(c.system.clock.timezone.name, 'America/Mexico_City');
      expect(c.system.clock.isNot24hour, isTrue);
    });

    test('clock uses the phone offset even when Dart thinks it is UTC', () {
      // 23:05 UTC is 17:05 in Mexico City.
      final now = DateTime.utc(2026, 12, 11, 23, 5);
      final c = SystemService.buildClock(now, 'America/Mexico_City', offsetMinutes: -360).system.clock;
      expect([c.date.day, c.time.hour, c.time.minute], [11, 17, 5]);
      expect(c.timezone.zoneOffset, -24);
      expect(SystemService.describeClock(c), '17:05 del 11/12, zona America/Mexico_City (UTC-6)');
      // Past midnight UTC the local date is still the day before.
      final late = SystemService.buildClock(DateTime.utc(2026, 12, 12, 2), 'x', offsetMinutes: -360).system.clock;
      expect([late.date.day, late.time.hour], [11, 20]);
    });

    test('hand correction of the watch clock', () {
      // Phone 17:06, watch shows 23:07: send the time 6 hours back.
      final now = DateTime(2026, 12, 12, 17, 6);
      final fix = clockCorrectionAfter(current: 0, shownMinuteOfDay: 23 * 60 + 7, now: now);
      expect(fix, -360);
      final c = SystemService.buildClock(
        DateTime.utc(2026, 12, 12, 23, 6),
        'America/Mexico_City',
        offsetMinutes: -360,
        correctionMinutes: fix,
      ).system.clock;
      expect([c.time.hour, c.time.minute], [11, 6]);
      expect(c.timezone.zoneOffset, -24);
      // Already corrected and still 1 hour behind: the corrections add up.
      expect(clockCorrectionAfter(current: -360, shownMinuteOfDay: 16 * 60 + 6, now: now), -300);
      // Across midnight: phone 23:50, watch 05:50 next day.
      expect(
        clockCorrectionAfter(current: 0, shownMinuteOfDay: 5 * 60 + 50, now: DateTime(2026, 12, 12, 23, 50)),
        -360,
      );
      // Right time: nothing changes.
      expect(clockCorrectionAfter(current: -360, shownMinuteOfDay: 17 * 60 + 6, now: now), -360);
    });

    test('weather sends location, current and forecast', () {
      final r = WeatherReport(
        location: 'Ciudad de México',
        updated: DateTime(2026, 12, 10, 8),
        temperatureC: 14.6,
        feelsLikeC: 13,
        humidity: 55,
        windKmh: 20,
        uvIndex: 6,
        condition: WeatherCondition.rain,
        daily: [for (var i = 0; i < 9; i++) DailyForecast(DateTime(2026, 12, 10 + i), 8, 22, WeatherCondition.clear)],
      );
      final cmds = WeatherService.buildCommands(r);
      expect(cmds.map((c) => c.subtype).toList(), [7, 0, 1]);
      expect(cmds[1].weather.current.weatherCondition, WeatherService.conditionCode(WeatherCondition.rain));
      expect(cmds[1].weather.current.temperature.value, 15);
      expect(cmds[2].weather.forecast.entries.entry.length, 7);
      expect(WeatherService.beaufort(20), 4);
      expect(WeatherService.locationKey('Ciudad de México'), WeatherService.locationKey('Ciudad de México'));
    });
  });

  group('activity files', () {
    test('file id round-trips', () {
      const id = ActivityFileId(timestamp: t0, timezone: -24, typeCode: 1, subtype: 0x17, detailCode: 2, version: 3);
      expect(ActivityFileId.fromBytes(id.toBytes()), id);
      expect(ActivityFileId.listFrom([...id.toBytes(), ...List.filled(7, 0)]), [id]);
    });

    test('daily details give per-minute samples', () {
      final p = parseActivityFile(dailyFile());
      expect(p.understood, isTrue);
      expect(p.samples.map((s) => s.steps).toList(), [12, 40, 0]);
      expect(p.samples.map((s) => s.heartRate).toList(), [70, 95, null]);
      expect(p.samples[1].calories, 5);
      expect(p.samples[1].time.difference(p.samples[0].time), const Duration(minutes: 1));
    });

    // Midnight of Dec 11 2026 in Mexico City (UTC-6, timezone -24 quarters).
    final midnight = DateTime.utc(2026, 12, 11, 6).millisecondsSinceEpoch ~/ 1000;
    Uint8List summaryFile(List<int> header) => activityFile(
      ActivityFileId(timestamp: midnight, timezone: -24, typeCode: 0, subtype: 0, detailCode: 1, version: 5),
      [
        ...header,
        ...u32(892), ...u16(35), 0, 62, 120, ...u32(0), 50, ...u32(0), 70, // steps .. avg HR
        30, 60, 10, 0x07, 0, 0, ...u16(169), ...u16(0), 0, // stress, standing, calories, recovery
        ...List.filled(27, 0), // SpO2, training load, vitality and reserved slots
      ],
    );

    test('daily summary gives the totals the watch face shows', () {
      // Valid: steps, active calories, resting HR, standing, calories. Max HR is not.
      final p = parseActivityFile(summaryFile([0xD0, 0x0C, 0, 0]));
      expect(p.understood, isTrue);
      final t = p.totals!;
      expect(t.key, '2026-12-11');
      expect(t.steps, 892);
      expect(t.calories, 169);
      expect(t.activeCalories, 35);
      expect(t.restingHr, 62);
      expect(t.maxHr, isNull);
      expect(t.standingHours, 3);
      expect(parseActivityFile(summaryFile([0, 0, 0, 0])).totals, isNull);

      final back = Codec.toHealth(Codec.health(HealthBatch(totals: [t]))).totals.single;
      expect((back.key, back.steps, back.calories, back.standingHours), ('2026-12-11', 892, 169, 3));

      final day = summarize([ActivitySample(time: DateTime(2026, 12, 11, 9), steps: 100, calories: 4)], [t]).single;
      expect((day.steps, day.calories, day.restingHr, day.fromWatch), (892, 169.0, 62, true));
    });

    test('sleep stages become segments', () {
      final p = parseActivityFile(sleepStagesFile());
      expect(p.sleep.map((s) => s.stage).toList(), [
        SleepStage.light,
        SleepStage.deep,
        SleepStage.rem,
        SleepStage.awake,
      ]);
      expect(p.sleep.first.duration, const Duration(hours: 1));
      expect(p.sleep.last.end, DateTime.fromMillisecondsSinceEpoch((t0 - 3600) * 1000, isUtc: true));
    });

    test('workout summary and GPS merge into one workout', () {
      final s = parseActivityFile(runSummaryFile());
      final g = parseActivityFile(gpsFile());
      final w = mergeWorkouts([s.workout!, g.workout!]).single;
      expect(w.type, 'Carrera al aire libre');
      expect(w.end.difference(w.start), const Duration(minutes: 30));
      expect(w.calories, 410);
      expect(w.distanceKm, closeTo(5.23, 1e-9));
      expect(w.avgHeartRate, 148);
      expect(w.track.length, 3);
      expect(w.track.first.lat, closeTo(19.4326, 1e-4));
    });

    test('bad CRC is detected', () {
      final f = dailyFile();
      f[10] ^= 0xff;
      expect(activityCrcValid(f), isFalse);
      expect(activityCrcValid(dailyFile()), isTrue);
    });
  });

  group('time zone sent to the watch', () {
    test('uses the phone zone id and never a short name like CST', () {
      final now = DateTime.now();
      expect(WatchSession.zoneIdFor('America/Mexico_City', now), 'America/Mexico_City');
      final fallback = WatchSession.zoneIdFor(null, now);
      expect(fallback.contains('/'), isTrue);
      expect(WatchSession.zoneIdFor('CST', now).contains('/'), isTrue);
    });
  });

  group('replies from the watch', () {
    test('only something shaped like a phone number can become an SMS', () {
      expect(NotificationService.looksLikePhoneNumber('+52 55 1234 5678'), isTrue);
      expect(NotificationService.looksLikePhoneNumber('5512345678'), isTrue);
      expect(NotificationService.looksLikePhoneNumber('0|com.whatsapp|7|null|7'), isFalse);
      expect(NotificationService.looksLikePhoneNumber(''), isFalse);
    });

    test('the reply tests each ask for replies in another way and are told apart', () {
      final when = DateTime(2026, 12, 11, 8);
      final tests = [
        for (var v = 1; v <= NotificationService.replyTestCount; v++) NotificationService.buildReplyTest(v, when),
      ];
      final n3 = [for (final c in tests) c.notification.notification2.notification3];
      expect(n3.every((n) => n.repliesAllowed), isTrue);
      expect(n3[0].hasKey() && !n3[0].openOnPhone, isTrue);
      expect(n3[1].openOnPhone, isTrue);
      expect(n3[2].hasKey(), isFalse);
      expect(n3[3].package, 'com.android.mms');
      expect(n3.map((n) => n.id).every(NotificationService.isReplyTest), isTrue);
      expect(NotificationService.isReplyTest(7), isFalse);
      // A test's key never looks like a number to text.
      expect(n3.where((n) => n.hasKey()).any((n) => NotificationService.looksLikePhoneNumber(n.key)), isFalse);
    });

    test('a phone message is sent the way Gadgetbridge sends it', () {
      final c = NotificationService.buildNotification(
        WatchNotification(
          id: 42,
          appId: 'com.whatsapp',
          appName: 'WhatsApp',
          title: 'Ana',
          body: 'Hola',
          when: DateTime(2026, 12, 10),
          quickReplies: const ['Ok'],
          osKey: '0|com.whatsapp|1|null|10123',
        ),
      );
      final n3 = c.notification.notification2.notification3;
      // "repliesAllowed" together with "Open on phone" made the watch drop it.
      expect(n3.hasRepliesAllowed(), isFalse);
      expect(n3.key, '0|com.whatsapp|1|null|10123');
      expect(n3.openOnPhone, isTrue);
      expect(n3.title, 'Ana');
      expect(n3.body, 'Hola');
    });

    test('a notification without an Android key goes plain, like the PC ones that arrive', () {
      final c = NotificationService.buildNotification(
        WatchNotification(
          id: 0x20100003,
          appId: 'Microsoft.Outlook',
          appName: 'Outlook (PC)',
          title: 'Correo',
          body: 'Hola',
          when: DateTime(2026, 12, 10),
          osKey: 'mac-77',
        ),
      );
      final n3 = c.notification.notification2.notification3;
      expect(n3.hasKey(), isFalse);
      expect(n3.hasOpenOnPhone(), isFalse);
      expect(n3.hasRepliesAllowed(), isFalse);
    });

    test('a reply with Android\'s key finds its message by that key', () {
      expect(
        NotificationService.replyTarget('0|com.whatsapp|7|null|10123', [5, 7], {5: '0|com.whatsapp|7|null|10123'}),
        5,
      );
      // Android's own id in the key is not ours, so it is not taken as one.
      expect(NotificationService.replyTarget('0|com.whatsapp|7|null|10123', [7]), isNull);
    });

    test('notification ids start somewhere new and stay below the PC range', () {
      final a = NotificationBridge.firstId(DateTime(2026, 12, 14, 8));
      final b = NotificationBridge.firstId(DateTime(2026, 12, 14, 9));
      expect(a, isNot(b));
      for (final id in [a, b]) {
        expect(id, greaterThan(0));
        expect(id, lessThan(0x1000000));
      }
    });

    test('finds the message a reply answers, or nothing when unsure', () {
      expect(NotificationService.replyTarget('42', [7, 42]), 42);
      expect(NotificationService.replyTarget('0|com.whatsapp|42|null|42', [42]), 42);
      expect(NotificationService.replyTarget('+525512345678', [42]), isNull);
      expect(NotificationService.replyTarget('', [42]), isNull);
      expect(NotificationService.replyTarget('9', [42]), isNull);
    });
  });

  group('XiaomiWatch over the fake watch', () {
    late LoopbackTransport t;
    late FakeWatch fake;
    late XiaomiWatch watch;

    Future<void> connect(int version) async {
      t = LoopbackTransport(maxWriteSize: 512);
      fake = FakeWatch(t, secret, protocolVersion: version);
      watch = XiaomiWatch(transport: t, deviceId: 'x', secretKey: secret, connectTransport: false);
      await watch.connect().timeout(const Duration(seconds: 3));
    }

    for (final version in [1, 2]) {
      test('connects and sends the time (protocol $version)', () async {
        await connect(version);
        await Future<void>.delayed(const Duration(milliseconds: 50));
        final clock = fake.received.where((c) => c.type == CommandType.system && c.subtype == 3);
        expect(clock, isNotEmpty);
        await watch.dispose();
      });
    }

    test('live totals start only when asked, and pass on the watch face step count', () async {
      await connect(2);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      // Not on by itself: while they stream the watch measures the heart rate nonstop.
      expect(fake.received.where((c) => c.type == CommandType.health && c.subtype == 45), isEmpty);
      watch.health.setLive(true);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(fake.received.where((c) => c.type == CommandType.health && c.subtype == 45), isNotEmpty);
      final got = watch.events.firstWhere((e) => e is LiveStatsChanged);
      fake.sendCommand(
        Command(
          type: CommandType.health,
          subtype: 47,
          health: Health(realTimeStats: RealTimeStats(steps: 8421, calories: 312, heartRate: 74, standingHours: 6)),
        ),
      );
      final live = (await got.timeout(const Duration(seconds: 2)) as LiveStatsChanged).stats;
      expect(live.steps, 8421);
      expect(live.calories, 312);
      expect(live.heartRate, 74);
      expect(live.standingHours, 6);
      await watch.dispose();
    });

    test('a health fetch ends with an error when the watch goes away, instead of hanging', () async {
      await connect(2);
      final f = watch.health.fetch();
      watch.health.abortFetch();
      await expectLater(f, throwsA(isA<WatchException>()));
      // A new fetch can start afterwards.
      final again = watch.health.fetch();
      watch.health.abortFetch();
      await expectLater(again, throwsA(isA<WatchException>()));
      await watch.dispose();
    });

    test('battery, notification and alarms', () async {
      await connect(2);
      fake.onCommand = (c) {
        if (c.type == CommandType.system && c.subtype == 1) {
          return [
            Command(
              type: 2,
              subtype: 1,
              system: sys.System(power: sys.Power(battery: sys.Battery(level: 64))),
            ),
          ];
        }
        if (c.type == CommandType.schedule && c.subtype == 0) {
          return [
            Command(
              type: CommandType.schedule,
              subtype: 0,
              schedule: Schedule(
                alarms: Alarms(
                  maxAlarms: 10,
                  alarm: [
                    AlarmInfo(
                      id: 2,
                      alarmDetails: ScheduleService.detailsFor(
                        const Alarm(id: 2, hour: 6, minute: 30, repeatMask: 0x1f),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        }
        return const [];
      };
      expect((await watch.battery()).percent, 64);
      await watch.showNotification(
        WatchNotification(
          id: 7,
          appId: 'com.whatsapp',
          appName: 'WhatsApp',
          title: 'Ana',
          body: 'Hola',
          when: DateTime(2026, 12, 10),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 30));
      final n = fake.received
          .lastWhere((c) => c.type == CommandType.notification)
          .notification
          .notification2
          .notification3;
      expect(n.title, 'Ana');
      expect(n.package, 'com.whatsapp');
      final alarms = await watch.alarms();
      expect(alarms.single.repeatMask, 0x1f);
      await watch.dispose();
    });

    test('world clocks outside the known codes give a clear error', () async {
      await connect(1);
      expect(
        () => watch.setWorldClocks(const [WorldClock('ny', 'Nueva York', 'America/New_York')]),
        throwsA(isA<WatchException>()),
      );
      await watch.setWorldClocks(const [WorldClock('l', 'Lisboa', 'Europe/Lisbon')]);
      await watch.dispose();
    });

    test('installs a quick app end to end', () async {
      await connect(2);
      final file = rpkFile();
      fake.onCommand = (c) {
        if (c.type == CommandType.rpk && c.subtype == RpkService.cmdInstall) {
          return [
            Command(
              type: CommandType.rpk,
              subtype: RpkService.cmdInstall,
              rpk: Rpk(rpkInstallStart: RpkInstallStart(cmd: 0)),
            ),
          ];
        }
        if (c.type == CommandType.dataUpload) {
          return [
            Command(
              type: CommandType.dataUpload,
              subtype: 0,
              dataUpload: DataUpload(dataUploadAck: DataUploadAck(errno: 0, resumePosition: 0, chunkSize: 128)),
            ),
          ];
        }
        if (c.type == CommandType.rpk && c.subtype == RpkService.cmdList) {
          return [
            Command(
              type: CommandType.rpk,
              subtype: RpkService.cmdList,
              rpk: Rpk(
                rpkList: RpkList(
                  rpkInfo: [
                    RpkInfoList(id: 'com.metta.hola', name: 'Hola', sha: [1, 2]),
                  ],
                ),
              ),
            ),
          ];
        }
        if (c.type == CommandType.watchface && c.subtype == 0) {
          return [
            Command(
              type: CommandType.watchface,
              subtype: 0,
              watchface: Watchface(
                watchfaceList: WatchfaceList(
                  watchface: [WatchfaceInfo(id: '1', name: 'Clásica', active: true)],
                ),
              ),
            ),
          ];
        }
        return const [];
      };
      final events = await watch.install(file, InstallableKind.quickApp, fileName: 'hola.rpk').toList();
      expect(events.last.stage, 'done');
      final expected = DataUploadService.buildChunks(64, file, 128);
      expect(fake.receivedData.map(hexOf).toList(), expected.map(hexOf).toList());
      final apps = await watch.installedApps();
      expect(apps.map((a) => a.packageName), containsAll(['1', 'com.metta.hola']));
      await expectLater(
        watch.install(file, InstallableKind.watchface, fileName: 'hola.rpk'),
        emitsError(isA<WatchException>()),
      );
      await watch.dispose();
    });

    test('tells the watch the phone side of the mailbox is connected, so it can send', () async {
      await connect(2);
      const box = 'dev.zinarix.watchbox';
      Command rpk(int subtype, Rpk body) => Command(type: CommandType.rpk, subtype: subtype, rpk: body);
      List<Command> sent(int subtype) =>
          fake.received.where((c) => c.type == CommandType.rpk && c.subtype == subtype).toList();
      Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 50));

      // The person opens the app on the watch; nothing was pending.
      fake.sendCommand(
        rpk(
          6,
          Rpk(
            rpkDel: RpkInfoList(id: box, sha: [1, 2]),
          ),
        ),
      );
      await settle();
      final status = sent(RpkService.cmdAppStatus).single.rpk.rpkSessionEnd;
      expect(status.app.id, box);
      expect(status.app.sha, [1, 2]);
      expect(status.unknown2, 1);

      // It is open, so answers go straight to it, without launching again.
      await watch.sendAppMessage(box, Uint8List.fromList([7]));
      await settle();
      expect(sent(RpkService.cmdLaunch), isEmpty);
      expect(sent(RpkService.cmdMessage).single.rpk.rpkMessage.payload, [7]);

      // Asked to bring it up, it launches and sends once the watch answers.
      await watch.sendAppMessage(box, Uint8List.fromList([8]), open: true);
      await settle();
      expect(sent(RpkService.cmdLaunch), hasLength(1));
      expect(sent(RpkService.cmdMessage), hasLength(1));
      fake.sendCommand(
        rpk(
          6,
          Rpk(
            rpkDel: RpkInfoList(id: box, sha: [1, 2]),
          ),
        ),
      );
      await settle();
      expect(sent(RpkService.cmdMessage).last.rpk.rpkMessage.payload, [8]);

      // What the watch app sends comes on its own subtype.
      final heard = <WatchAppMessage>[];
      final sub = watch.events.listen((e) {
        if (e is WatchAppMessage) heard.add(e);
      });
      fake.sendCommand(
        rpk(
          9,
          Rpk(
            rpkMessage: RpkMessage(
              app: RpkInfoList(id: box, sha: [1, 2]),
              payload: [9, 9],
            ),
          ),
        ),
      );
      await settle();
      expect(heard.single.app, box);
      expect(heard.single.payload, [9, 9]);
      await sub.cancel();
      await watch.dispose();
    });

    test('health settings start from the watch and only changed groups are sent back', () async {
      await connect(1);
      fake
        ..sendCommand(
          Command(
            type: CommandType.health,
            subtype: 10,
            health: Health(
              heartRate: HeartRate(
                disabled: false,
                interval: 10,
                alarmHighEnabled: true,
                alarmHighThreshold: 120,
                advancedMonitoring: AdvancedMonitoring(enabled: true),
                breathingScore: 1,
              ),
            ),
          ),
        )
        ..sendCommand(
          Command(
            type: CommandType.health,
            subtype: 12,
            health: Health(
              standingReminder: StandingReminder(
                enabled: true,
                start: HourMinute(hour: 9, minute: 0),
                end: HourMinute(hour: 21, minute: 30),
                dnd: true,
              ),
            ),
          ),
        );
      await Future<void>.delayed(const Duration(milliseconds: 100));
      final s = await watch.settings();
      expect(s.heartRateHighAlert, 120);
      expect(s.heartRateIntervalMin, 10);
      expect(s.sedentaryReminder, isTrue);
      expect(s.sedentaryStartMin, 9 * 60);
      expect(s.sedentaryEndMin, 21 * 60 + 30);
      expect(s.profile, isNull);

      fake.received.clear();
      await watch.updateSettings(const WatchSettings(heartRateLowAlert: 45));
      await Future<void>.delayed(const Duration(milliseconds: 100));
      final health = fake.received.where((c) => c.type == CommandType.health).toList();
      expect(health.map((c) => c.subtype), [11]);
      final hr = health.single.health.heartRate;
      expect(hr.heartRateAlarmLow.alarmLowThreshold, 45);
      expect(hr.alarmHighThreshold, 120);
      expect(hr.breathingScore, 1, reason: 'what the watch reported is kept');

      fake.received.clear();
      UserProfile? kept;
      watch.onProfileChanged = (p) => kept = p;
      await watch.updateSettings(const WatchSettings(profile: UserProfile(stepGoal: 10000, heightCm: 180)));
      await watch.updateSettings(const WatchSettings(sedentaryEndMin: 20 * 60));
      await Future<void>.delayed(const Duration(milliseconds: 100));
      final sent = fake.received.where((c) => c.type == CommandType.health).toList();
      expect(sent.map((c) => c.subtype), [0, 13]);
      expect(sent[0].health.userInfo.goalSteps, 10000);
      expect(sent[0].health.userInfo.height, 180);
      expect(sent[1].health.standingReminder.end.hour, 20);
      expect(sent[1].health.standingReminder.dnd, isTrue);
      expect(kept?.stepGoal, 10000);
      expect((await watch.settings()).stepGoal, 10000);
      await watch.dispose();
    });

    test('reminders go to the watch in UTC and come back in local time', () async {
      await connect(1);
      final when = DateTime(2026, 12, 14, 9, 30); // a Monday
      fake.onCommand = (c) {
        if (c.type == CommandType.schedule && c.subtype == 14) {
          return [
            Command(
              type: CommandType.schedule,
              subtype: 14,
              schedule: Schedule(
                reminders: Reminders(
                  maxReminders: 10,
                  reminder: [
                    ReminderInfo(
                      id: 3,
                      reminderDetails: ScheduleService.reminderDetails(
                        WatchReminder(id: 3, title: 'Junta', when: when, repeat: ReminderRepeat.weekly),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        }
        return const [];
      };
      final list = await watch.reminders();
      expect(list.single.when, when);
      expect(list.single.repeat, ReminderRepeat.weekly);
      expect(list.single.title, 'Junta');
      fake.received.clear();
      await watch.saveReminder(WatchReminder(id: 0, title: 'Agua', when: when, repeat: ReminderRepeat.daily));
      final create = fake.received.firstWhere((c) => c.type == CommandType.schedule && c.subtype == 15);
      final d = create.schedule.createReminder;
      expect(d.time.hour, when.toUtc().hour);
      expect(d.repeatMode, ScheduleService.reminderDaily);
      expect(d.title, 'Agua');
      await watch.deleteReminder(3);
      expect(fake.received.any((c) => c.type == CommandType.schedule && c.subtype == 18), isTrue);

      fake.received.clear();
      await watch.updateSettings(const WatchSettings(sleepModeScheduled: true, screenOnNotifications: false));
      await Future<void>.delayed(const Duration(milliseconds: 100));
      final sleep = fake.received.firstWhere((c) => c.type == CommandType.schedule && c.subtype == 9);
      expect(sleep.schedule.sleepMode.enabled, isTrue);
      expect(sleep.schedule.sleepMode.schedule.start.hour, 23);
      expect(fake.received.any((c) => c.type == CommandType.notification && c.subtype == 7), isTrue);
      final s = await watch.settings();
      expect(s.sleepModeScheduled, isTrue);
      expect(s.screenOnNotifications, isFalse);
      await watch.dispose();
    });

    test('automatic heart rate and turning it off', () {
      const h = HealthSettings(heartRateIntervalMinutes: 10);
      final auto = XiaomiWatch.mergeHealth(h, const WatchSettings(heartRateMonitoring: true, heartRateIntervalMin: 0));
      expect(auto.heartRateSmart, isTrue);
      expect(auto.heartRateIntervalMinutes, 0);
      final off = XiaomiWatch.mergeHealth(auto, const WatchSettings(heartRateMonitoring: false));
      expect(off.heartRateSmart, isFalse);
      expect(off.heartRateIntervalMinutes, 0);
      final on = XiaomiWatch.mergeHealth(off, const WatchSettings(heartRateMonitoring: true));
      expect(on.heartRateIntervalMinutes, 10);
      final same = XiaomiWatch.mergeHealth(auto, const WatchSettings(relaxReminder: true));
      expect(same.heartRateSmart, isTrue);
    });

    test('settings and the profile survive the trip to the PC', () {
      const s = WatchSettings(
        heartRateHighAlert: 130,
        sedentaryStartMin: 600,
        goalNotification: true,
        clockCorrectionMin: -360,
        profile: UserProfile(weightKg: 72.5, female: true, birthYear: 1995),
      );
      final back = Codec.toSettings(jsonDecode(jsonEncode(Codec.settings(s))));
      expect(back.clockCorrectionMin, -360);
      expect(back.heartRateHighAlert, 130);
      expect(back.sedentaryStartMin, 600);
      expect(back.goalNotification, isTrue);
      expect(back.profile?.weightKg, 72.5);
      expect(back.profile?.female, isTrue);
      expect(back.profile?.birthYear, 1995);
      expect(back.spo2LowAlert, isNull);
    });

    test('fetches health files and acknowledges them', () async {
      await connect(1);
      final files = [dailyFile(), runSummaryFile(), gpsFile(), sleepStagesFile()];
      final ids = files.map((f) => ActivityFileId.fromBytes(f)).toList();
      final byId = {for (final f in files) ActivityFileId.fromBytes(f): f};
      fake.onCommand = (c) {
        if (c.type != CommandType.health) return const [];
        switch (c.subtype) {
          case 1:
            return [
              Command(
                type: CommandType.health,
                subtype: 1,
                health: Health(activityRequestFileIds: [...ids[0].toBytes(), ...ids[3].toBytes()]),
              ),
            ];
          case 2:
            return [
              Command(
                type: CommandType.health,
                subtype: 2,
                health: Health(activityRequestFileIds: [...ids[2].toBytes(), ...ids[1].toBytes()]),
              ),
            ];
          case 3:
            final want = ActivityFileId.fromBytes(Uint8List.fromList(c.health.activityRequestFileIds));
            for (final part in chunked(byId[want]!, 40)) {
              fake.sendActivity(part);
            }
        }
        return const [];
      };
      final batch = await watch.fetchHealth().timeout(const Duration(seconds: 5));
      expect(batch.samples.length, 3);
      expect(batch.sleep.length, 4);
      expect(batch.workouts.single.track.length, 3);
      expect(batch.workouts.single.calories, 410);
      final acks = fake.received.where((c) => c.type == CommandType.health && c.subtype == 5).toList();
      expect(acks.length, 4);
      // summary is fetched before the GPS track of the same workout
      final order = fake.received
          .where((c) => c.type == CommandType.health && c.subtype == 3)
          .map((c) => ActivityFileId.fromBytes(Uint8List.fromList(c.health.activityRequestFileIds)).detail)
          .toList();
      expect(order.indexOf(ActivityDetailType.summary), lessThan(order.indexOf(ActivityDetailType.gpsTrack)));
      await watch.dispose();
    });
  });
}
