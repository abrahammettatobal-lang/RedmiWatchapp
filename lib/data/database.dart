// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../domain/models.dart' as m;

part 'database.g.dart';

@DataClassName('ActivityRow')
class ActivitySamples extends Table {
  DateTimeColumn get time => dateTime()();
  IntColumn get steps => integer().withDefault(const Constant(0))();
  IntColumn get heartRate => integer().nullable()();
  IntColumn get spo2 => integer().nullable()();
  IntColumn get stress => integer().nullable()();
  RealColumn get calories => real().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {time};
}

@DataClassName('SleepRow')
class SleepSegments extends Table {
  DateTimeColumn get start => dateTime()();
  DateTimeColumn get end => dateTime()();
  IntColumn get stage => intEnum<m.SleepStage>()();

  @override
  Set<Column<Object>> get primaryKey => {start};
}

@DataClassName('WorkoutRow')
class Workouts extends Table {
  TextColumn get id => text()();
  TextColumn get type => text()();
  DateTimeColumn get start => dateTime()();
  DateTimeColumn get end => dateTime()();
  IntColumn get calories => integer()();
  RealColumn get distanceKm => real().nullable()();
  IntColumn get avgHeartRate => integer().nullable()();

  /// GPS track as JSON: [[epochMs, lat, lon, alt?], ...]
  TextColumn get track => text().withDefault(const Constant('[]'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Per-app notification forwarding rules.
class AppRules extends Table {
  TextColumn get appId => text()();
  TextColumn get appName => text()();
  BoolColumn get forward => boolean().withDefault(const Constant(true))();
  DateTimeColumn get lastSeen => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {appId};
}

class DaySummary {
  final DateTime day;
  final int steps;
  final double calories;
  final int? restingHr;
  final int? maxHr;
  final int? avgSpo2;
  final int? avgStress;
  const DaySummary(this.day, this.steps, this.calories, this.restingHr, this.maxHr, this.avgSpo2, this.avgStress);
}

@DriftDatabase(tables: [ActivitySamples, SleepSegments, Workouts, AppRules])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'metta_watch'));

  @override
  int get schemaVersion => 1;

  // ---- health ----

  Future<void> storeHealth(m.HealthBatch batch) => transaction(() async {
    await batch1((b) {
      b.insertAllOnConflictUpdate(activitySamples, [
        for (final s in batch.samples)
          ActivitySamplesCompanion.insert(
            time: s.time,
            steps: Value(s.steps),
            heartRate: Value(s.heartRate),
            spo2: Value(s.spo2),
            stress: Value(s.stress),
            calories: Value(s.calories),
          ),
      ]);
      b.insertAllOnConflictUpdate(sleepSegments, [
        for (final s in batch.sleep) SleepSegmentsCompanion.insert(start: s.start, end: s.end, stage: s.stage),
      ]);
      b.insertAllOnConflictUpdate(workouts, [
        for (final w in batch.workouts)
          WorkoutsCompanion.insert(
            id: w.id,
            type: w.type,
            start: w.start,
            end: w.end,
            calories: w.calories,
            distanceKm: Value(w.distanceKm),
            avgHeartRate: Value(w.avgHeartRate),
            track: Value(
              jsonEncode([
                for (final p in w.track) [p.time.millisecondsSinceEpoch, p.lat, p.lon, p.altitude],
              ]),
            ),
          ),
      ]);
    });
  });

  Future<void> batch1(void Function(Batch b) fn) => batch(fn);

  Future<DateTime?> lastSampleTime() async {
    final q = selectOnly(activitySamples)..addColumns([activitySamples.time.max()]);
    return q.map((r) => r.read(activitySamples.time.max())).getSingleOrNull();
  }

  Future<List<m.ActivitySample>> samplesBetween(DateTime from, DateTime to) async {
    final rows =
        await (select(activitySamples)
              ..where((t) => t.time.isBiggerOrEqualValue(from) & t.time.isSmallerThanValue(to))
              ..orderBy([(t) => OrderingTerm.asc(t.time)]))
            .get();
    return [
      for (final r in rows)
        m.ActivitySample(
          time: r.time,
          steps: r.steps,
          heartRate: r.heartRate,
          spo2: r.spo2,
          stress: r.stress,
          calories: r.calories,
        ),
    ];
  }

  Future<List<m.SleepSegment>> sleepBetween(DateTime from, DateTime to) async {
    final rows =
        await (select(sleepSegments)
              ..where((t) => t.start.isBiggerOrEqualValue(from) & t.start.isSmallerThanValue(to))
              ..orderBy([(t) => OrderingTerm.asc(t.start)]))
            .get();
    return [for (final r in rows) m.SleepSegment(r.start, r.end, r.stage)];
  }

  Future<List<m.Workout>> allWorkouts() async {
    final rows = await (select(workouts)..orderBy([(t) => OrderingTerm.desc(t.start)])).get();
    return [
      for (final r in rows)
        m.Workout(
          id: r.id,
          type: r.type,
          start: r.start,
          end: r.end,
          calories: r.calories,
          distanceKm: r.distanceKm,
          avgHeartRate: r.avgHeartRate,
          track: [
            for (final p in (jsonDecode(r.track) as List<Object?>).cast<List<Object?>>())
              m.GpsPoint(
                DateTime.fromMillisecondsSinceEpoch((p[0]! as num).toInt()),
                (p[1]! as num).toDouble(),
                (p[2]! as num).toDouble(),
                altitude: (p.length > 3 && p[3] != null) ? (p[3]! as num).toDouble() : null,
              ),
          ],
        ),
    ];
  }

  Future<List<DaySummary>> daySummaries(DateTime from, DateTime to) async {
    final samples = await samplesBetween(from, to);
    return summarize(samples);
  }

  // ---- notification rules ----

  Future<bool> shouldForward(String appId, String appName) async {
    final row = await (select(appRules)..where((t) => t.appId.equals(appId))).getSingleOrNull();
    if (row == null) {
      await into(appRules).insert(AppRulesCompanion.insert(appId: appId, appName: appName, lastSeen: DateTime.now()));
      return true;
    }
    await (update(
      appRules,
    )..where((t) => t.appId.equals(appId))).write(AppRulesCompanion(lastSeen: Value(DateTime.now())));
    return row.forward;
  }

  Stream<List<AppRule>> watchRules() => (select(appRules)..orderBy([(t) => OrderingTerm.asc(t.appName)])).watch();

  Future<void> setForward(String appId, bool forward) =>
      (update(appRules)..where((t) => t.appId.equals(appId))).write(AppRulesCompanion(forward: Value(forward)));
}

/// Groups minute samples into calendar days. Resting HR is the 10th percentile
/// of the day's readings, which is less noisy than the minimum.
List<DaySummary> summarize(List<m.ActivitySample> samples) {
  final byDay = <DateTime, List<m.ActivitySample>>{};
  for (final s in samples) {
    final d = DateTime(s.time.year, s.time.month, s.time.day);
    byDay.putIfAbsent(d, () => []).add(s);
  }
  final days = byDay.keys.toList()..sort();
  return [
    for (final d in days)
      () {
        final list = byDay[d]!;
        final hr = [
          for (final s in list)
            if (s.heartRate != null && s.heartRate! > 0) s.heartRate!,
        ]..sort();
        final spo2 = [
          for (final s in list)
            if (s.spo2 != null) s.spo2!,
        ];
        final stress = [
          for (final s in list)
            if (s.stress != null) s.stress!,
        ];
        int? avg(List<int> v) => v.isEmpty ? null : (v.reduce((a, b) => a + b) / v.length).round();
        return DaySummary(
          d,
          list.fold(0, (a, s) => a + s.steps),
          list.fold(0.0, (a, s) => a + s.calories),
          hr.isEmpty ? null : hr[(hr.length * 0.1).floor()],
          hr.isEmpty ? null : hr.last,
          avg(spo2),
          avg(stress),
        );
      }(),
  ];
}
