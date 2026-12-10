// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ActivitySamplesTable extends ActivitySamples with TableInfo<$ActivitySamplesTable, ActivityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivitySamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<DateTime> time = GeneratedColumn<DateTime>(
    'time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _heartRateMeta = const VerificationMeta('heartRate');
  @override
  late final GeneratedColumn<int> heartRate = GeneratedColumn<int>(
    'heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _spo2Meta = const VerificationMeta('spo2');
  @override
  late final GeneratedColumn<int> spo2 = GeneratedColumn<int>(
    'spo2',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stressMeta = const VerificationMeta('stress');
  @override
  late final GeneratedColumn<int> stress = GeneratedColumn<int>(
    'stress',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caloriesMeta = const VerificationMeta('calories');
  @override
  late final GeneratedColumn<double> calories = GeneratedColumn<double>(
    'calories',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [time, steps, heartRate, spo2, stress, calories];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activity_samples';
  @override
  VerificationContext validateIntegrity(Insertable<ActivityRow> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('time')) {
      context.handle(_timeMeta, time.isAcceptableOrUnknown(data['time']!, _timeMeta));
    } else if (isInserting) {
      context.missing(_timeMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(_stepsMeta, steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta));
    }
    if (data.containsKey('heart_rate')) {
      context.handle(_heartRateMeta, heartRate.isAcceptableOrUnknown(data['heart_rate']!, _heartRateMeta));
    }
    if (data.containsKey('spo2')) {
      context.handle(_spo2Meta, spo2.isAcceptableOrUnknown(data['spo2']!, _spo2Meta));
    }
    if (data.containsKey('stress')) {
      context.handle(_stressMeta, stress.isAcceptableOrUnknown(data['stress']!, _stressMeta));
    }
    if (data.containsKey('calories')) {
      context.handle(_caloriesMeta, calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {time};
  @override
  ActivityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivityRow(
      time: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}time'])!,
      steps: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}steps'])!,
      heartRate: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}heart_rate']),
      spo2: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}spo2']),
      stress: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}stress']),
      calories: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}calories'])!,
    );
  }

  @override
  $ActivitySamplesTable createAlias(String alias) {
    return $ActivitySamplesTable(attachedDatabase, alias);
  }
}

class ActivityRow extends DataClass implements Insertable<ActivityRow> {
  final DateTime time;
  final int steps;
  final int? heartRate;
  final int? spo2;
  final int? stress;
  final double calories;
  const ActivityRow({
    required this.time,
    required this.steps,
    this.heartRate,
    this.spo2,
    this.stress,
    required this.calories,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['time'] = Variable<DateTime>(time);
    map['steps'] = Variable<int>(steps);
    if (!nullToAbsent || heartRate != null) {
      map['heart_rate'] = Variable<int>(heartRate);
    }
    if (!nullToAbsent || spo2 != null) {
      map['spo2'] = Variable<int>(spo2);
    }
    if (!nullToAbsent || stress != null) {
      map['stress'] = Variable<int>(stress);
    }
    map['calories'] = Variable<double>(calories);
    return map;
  }

  ActivitySamplesCompanion toCompanion(bool nullToAbsent) {
    return ActivitySamplesCompanion(
      time: Value(time),
      steps: Value(steps),
      heartRate: heartRate == null && nullToAbsent ? const Value.absent() : Value(heartRate),
      spo2: spo2 == null && nullToAbsent ? const Value.absent() : Value(spo2),
      stress: stress == null && nullToAbsent ? const Value.absent() : Value(stress),
      calories: Value(calories),
    );
  }

  factory ActivityRow.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivityRow(
      time: serializer.fromJson<DateTime>(json['time']),
      steps: serializer.fromJson<int>(json['steps']),
      heartRate: serializer.fromJson<int?>(json['heartRate']),
      spo2: serializer.fromJson<int?>(json['spo2']),
      stress: serializer.fromJson<int?>(json['stress']),
      calories: serializer.fromJson<double>(json['calories']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'time': serializer.toJson<DateTime>(time),
      'steps': serializer.toJson<int>(steps),
      'heartRate': serializer.toJson<int?>(heartRate),
      'spo2': serializer.toJson<int?>(spo2),
      'stress': serializer.toJson<int?>(stress),
      'calories': serializer.toJson<double>(calories),
    };
  }

  ActivityRow copyWith({
    DateTime? time,
    int? steps,
    Value<int?> heartRate = const Value.absent(),
    Value<int?> spo2 = const Value.absent(),
    Value<int?> stress = const Value.absent(),
    double? calories,
  }) => ActivityRow(
    time: time ?? this.time,
    steps: steps ?? this.steps,
    heartRate: heartRate.present ? heartRate.value : this.heartRate,
    spo2: spo2.present ? spo2.value : this.spo2,
    stress: stress.present ? stress.value : this.stress,
    calories: calories ?? this.calories,
  );
  ActivityRow copyWithCompanion(ActivitySamplesCompanion data) {
    return ActivityRow(
      time: data.time.present ? data.time.value : this.time,
      steps: data.steps.present ? data.steps.value : this.steps,
      heartRate: data.heartRate.present ? data.heartRate.value : this.heartRate,
      spo2: data.spo2.present ? data.spo2.value : this.spo2,
      stress: data.stress.present ? data.stress.value : this.stress,
      calories: data.calories.present ? data.calories.value : this.calories,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivityRow(')
          ..write('time: $time, ')
          ..write('steps: $steps, ')
          ..write('heartRate: $heartRate, ')
          ..write('spo2: $spo2, ')
          ..write('stress: $stress, ')
          ..write('calories: $calories')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(time, steps, heartRate, spo2, stress, calories);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivityRow &&
          other.time == this.time &&
          other.steps == this.steps &&
          other.heartRate == this.heartRate &&
          other.spo2 == this.spo2 &&
          other.stress == this.stress &&
          other.calories == this.calories);
}

class ActivitySamplesCompanion extends UpdateCompanion<ActivityRow> {
  final Value<DateTime> time;
  final Value<int> steps;
  final Value<int?> heartRate;
  final Value<int?> spo2;
  final Value<int?> stress;
  final Value<double> calories;
  final Value<int> rowid;
  const ActivitySamplesCompanion({
    this.time = const Value.absent(),
    this.steps = const Value.absent(),
    this.heartRate = const Value.absent(),
    this.spo2 = const Value.absent(),
    this.stress = const Value.absent(),
    this.calories = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActivitySamplesCompanion.insert({
    required DateTime time,
    this.steps = const Value.absent(),
    this.heartRate = const Value.absent(),
    this.spo2 = const Value.absent(),
    this.stress = const Value.absent(),
    this.calories = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : time = Value(time);
  static Insertable<ActivityRow> custom({
    Expression<DateTime>? time,
    Expression<int>? steps,
    Expression<int>? heartRate,
    Expression<int>? spo2,
    Expression<int>? stress,
    Expression<double>? calories,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (time != null) 'time': time,
      if (steps != null) 'steps': steps,
      if (heartRate != null) 'heart_rate': heartRate,
      if (spo2 != null) 'spo2': spo2,
      if (stress != null) 'stress': stress,
      if (calories != null) 'calories': calories,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActivitySamplesCompanion copyWith({
    Value<DateTime>? time,
    Value<int>? steps,
    Value<int?>? heartRate,
    Value<int?>? spo2,
    Value<int?>? stress,
    Value<double>? calories,
    Value<int>? rowid,
  }) {
    return ActivitySamplesCompanion(
      time: time ?? this.time,
      steps: steps ?? this.steps,
      heartRate: heartRate ?? this.heartRate,
      spo2: spo2 ?? this.spo2,
      stress: stress ?? this.stress,
      calories: calories ?? this.calories,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (time.present) {
      map['time'] = Variable<DateTime>(time.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (heartRate.present) {
      map['heart_rate'] = Variable<int>(heartRate.value);
    }
    if (spo2.present) {
      map['spo2'] = Variable<int>(spo2.value);
    }
    if (stress.present) {
      map['stress'] = Variable<int>(stress.value);
    }
    if (calories.present) {
      map['calories'] = Variable<double>(calories.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivitySamplesCompanion(')
          ..write('time: $time, ')
          ..write('steps: $steps, ')
          ..write('heartRate: $heartRate, ')
          ..write('spo2: $spo2, ')
          ..write('stress: $stress, ')
          ..write('calories: $calories, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepSegmentsTable extends SleepSegments with TableInfo<$SleepSegmentsTable, SleepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepSegmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<DateTime> end = GeneratedColumn<DateTime>(
    'end',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<m.SleepStage, int> stage = GeneratedColumn<int>(
    'stage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  ).withConverter<m.SleepStage>($SleepSegmentsTable.$converterstage);
  @override
  List<GeneratedColumn> get $columns => [start, end, stage];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_segments';
  @override
  VerificationContext validateIntegrity(Insertable<SleepRow> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('start')) {
      context.handle(_startMeta, start.isAcceptableOrUnknown(data['start']!, _startMeta));
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('end')) {
      context.handle(_endMeta, end.isAcceptableOrUnknown(data['end']!, _endMeta));
    } else if (isInserting) {
      context.missing(_endMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {start};
  @override
  SleepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepRow(
      start: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}start'])!,
      end: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}end'])!,
      stage: $SleepSegmentsTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}stage'])!,
      ),
    );
  }

  @override
  $SleepSegmentsTable createAlias(String alias) {
    return $SleepSegmentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<m.SleepStage, int, int> $converterstage = const EnumIndexConverter<m.SleepStage>(
    m.SleepStage.values,
  );
}

class SleepRow extends DataClass implements Insertable<SleepRow> {
  final DateTime start;
  final DateTime end;
  final m.SleepStage stage;
  const SleepRow({required this.start, required this.end, required this.stage});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['start'] = Variable<DateTime>(start);
    map['end'] = Variable<DateTime>(end);
    {
      map['stage'] = Variable<int>($SleepSegmentsTable.$converterstage.toSql(stage));
    }
    return map;
  }

  SleepSegmentsCompanion toCompanion(bool nullToAbsent) {
    return SleepSegmentsCompanion(start: Value(start), end: Value(end), stage: Value(stage));
  }

  factory SleepRow.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepRow(
      start: serializer.fromJson<DateTime>(json['start']),
      end: serializer.fromJson<DateTime>(json['end']),
      stage: $SleepSegmentsTable.$converterstage.fromJson(serializer.fromJson<int>(json['stage'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'start': serializer.toJson<DateTime>(start),
      'end': serializer.toJson<DateTime>(end),
      'stage': serializer.toJson<int>($SleepSegmentsTable.$converterstage.toJson(stage)),
    };
  }

  SleepRow copyWith({DateTime? start, DateTime? end, m.SleepStage? stage}) =>
      SleepRow(start: start ?? this.start, end: end ?? this.end, stage: stage ?? this.stage);
  SleepRow copyWithCompanion(SleepSegmentsCompanion data) {
    return SleepRow(
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      stage: data.stage.present ? data.stage.value : this.stage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepRow(')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('stage: $stage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(start, end, stage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepRow && other.start == this.start && other.end == this.end && other.stage == this.stage);
}

class SleepSegmentsCompanion extends UpdateCompanion<SleepRow> {
  final Value<DateTime> start;
  final Value<DateTime> end;
  final Value<m.SleepStage> stage;
  final Value<int> rowid;
  const SleepSegmentsCompanion({
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.stage = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepSegmentsCompanion.insert({
    required DateTime start,
    required DateTime end,
    required m.SleepStage stage,
    this.rowid = const Value.absent(),
  }) : start = Value(start),
       end = Value(end),
       stage = Value(stage);
  static Insertable<SleepRow> custom({
    Expression<DateTime>? start,
    Expression<DateTime>? end,
    Expression<int>? stage,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (stage != null) 'stage': stage,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepSegmentsCompanion copyWith({
    Value<DateTime>? start,
    Value<DateTime>? end,
    Value<m.SleepStage>? stage,
    Value<int>? rowid,
  }) {
    return SleepSegmentsCompanion(
      start: start ?? this.start,
      end: end ?? this.end,
      stage: stage ?? this.stage,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<DateTime>(end.value);
    }
    if (stage.present) {
      map['stage'] = Variable<int>($SleepSegmentsTable.$converterstage.toSql(stage.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepSegmentsCompanion(')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('stage: $stage, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutsTable extends Workouts with TableInfo<$WorkoutsTable, WorkoutRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<DateTime> end = GeneratedColumn<DateTime>(
    'end',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _caloriesMeta = const VerificationMeta('calories');
  @override
  late final GeneratedColumn<int> calories = GeneratedColumn<int>(
    'calories',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceKmMeta = const VerificationMeta('distanceKm');
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
    'distance_km',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avgHeartRateMeta = const VerificationMeta('avgHeartRate');
  @override
  late final GeneratedColumn<int> avgHeartRate = GeneratedColumn<int>(
    'avg_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trackMeta = const VerificationMeta('track');
  @override
  late final GeneratedColumn<String> track = GeneratedColumn<String>(
    'track',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, type, start, end, calories, distanceKm, avgHeartRate, track];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workouts';
  @override
  VerificationContext validateIntegrity(Insertable<WorkoutRow> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(_typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('start')) {
      context.handle(_startMeta, start.isAcceptableOrUnknown(data['start']!, _startMeta));
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('end')) {
      context.handle(_endMeta, end.isAcceptableOrUnknown(data['end']!, _endMeta));
    } else if (isInserting) {
      context.missing(_endMeta);
    }
    if (data.containsKey('calories')) {
      context.handle(_caloriesMeta, calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta));
    } else if (isInserting) {
      context.missing(_caloriesMeta);
    }
    if (data.containsKey('distance_km')) {
      context.handle(_distanceKmMeta, distanceKm.isAcceptableOrUnknown(data['distance_km']!, _distanceKmMeta));
    }
    if (data.containsKey('avg_heart_rate')) {
      context.handle(_avgHeartRateMeta, avgHeartRate.isAcceptableOrUnknown(data['avg_heart_rate']!, _avgHeartRateMeta));
    }
    if (data.containsKey('track')) {
      context.handle(_trackMeta, track.isAcceptableOrUnknown(data['track']!, _trackMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutRow(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      type: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      start: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}start'])!,
      end: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}end'])!,
      calories: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}calories'])!,
      distanceKm: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}distance_km']),
      avgHeartRate: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}avg_heart_rate']),
      track: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}track'])!,
    );
  }

  @override
  $WorkoutsTable createAlias(String alias) {
    return $WorkoutsTable(attachedDatabase, alias);
  }
}

class WorkoutRow extends DataClass implements Insertable<WorkoutRow> {
  final String id;
  final String type;
  final DateTime start;
  final DateTime end;
  final int calories;
  final double? distanceKm;
  final int? avgHeartRate;

  /// GPS track as JSON: [[epochMs, lat, lon, alt?], ...]
  final String track;
  const WorkoutRow({
    required this.id,
    required this.type,
    required this.start,
    required this.end,
    required this.calories,
    this.distanceKm,
    this.avgHeartRate,
    required this.track,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['start'] = Variable<DateTime>(start);
    map['end'] = Variable<DateTime>(end);
    map['calories'] = Variable<int>(calories);
    if (!nullToAbsent || distanceKm != null) {
      map['distance_km'] = Variable<double>(distanceKm);
    }
    if (!nullToAbsent || avgHeartRate != null) {
      map['avg_heart_rate'] = Variable<int>(avgHeartRate);
    }
    map['track'] = Variable<String>(track);
    return map;
  }

  WorkoutsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutsCompanion(
      id: Value(id),
      type: Value(type),
      start: Value(start),
      end: Value(end),
      calories: Value(calories),
      distanceKm: distanceKm == null && nullToAbsent ? const Value.absent() : Value(distanceKm),
      avgHeartRate: avgHeartRate == null && nullToAbsent ? const Value.absent() : Value(avgHeartRate),
      track: Value(track),
    );
  }

  factory WorkoutRow.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutRow(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      start: serializer.fromJson<DateTime>(json['start']),
      end: serializer.fromJson<DateTime>(json['end']),
      calories: serializer.fromJson<int>(json['calories']),
      distanceKm: serializer.fromJson<double?>(json['distanceKm']),
      avgHeartRate: serializer.fromJson<int?>(json['avgHeartRate']),
      track: serializer.fromJson<String>(json['track']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'start': serializer.toJson<DateTime>(start),
      'end': serializer.toJson<DateTime>(end),
      'calories': serializer.toJson<int>(calories),
      'distanceKm': serializer.toJson<double?>(distanceKm),
      'avgHeartRate': serializer.toJson<int?>(avgHeartRate),
      'track': serializer.toJson<String>(track),
    };
  }

  WorkoutRow copyWith({
    String? id,
    String? type,
    DateTime? start,
    DateTime? end,
    int? calories,
    Value<double?> distanceKm = const Value.absent(),
    Value<int?> avgHeartRate = const Value.absent(),
    String? track,
  }) => WorkoutRow(
    id: id ?? this.id,
    type: type ?? this.type,
    start: start ?? this.start,
    end: end ?? this.end,
    calories: calories ?? this.calories,
    distanceKm: distanceKm.present ? distanceKm.value : this.distanceKm,
    avgHeartRate: avgHeartRate.present ? avgHeartRate.value : this.avgHeartRate,
    track: track ?? this.track,
  );
  WorkoutRow copyWithCompanion(WorkoutsCompanion data) {
    return WorkoutRow(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      calories: data.calories.present ? data.calories.value : this.calories,
      distanceKm: data.distanceKm.present ? data.distanceKm.value : this.distanceKm,
      avgHeartRate: data.avgHeartRate.present ? data.avgHeartRate.value : this.avgHeartRate,
      track: data.track.present ? data.track.value : this.track,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRow(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('calories: $calories, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('track: $track')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, start, end, calories, distanceKm, avgHeartRate, track);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutRow &&
          other.id == this.id &&
          other.type == this.type &&
          other.start == this.start &&
          other.end == this.end &&
          other.calories == this.calories &&
          other.distanceKm == this.distanceKm &&
          other.avgHeartRate == this.avgHeartRate &&
          other.track == this.track);
}

class WorkoutsCompanion extends UpdateCompanion<WorkoutRow> {
  final Value<String> id;
  final Value<String> type;
  final Value<DateTime> start;
  final Value<DateTime> end;
  final Value<int> calories;
  final Value<double?> distanceKm;
  final Value<int?> avgHeartRate;
  final Value<String> track;
  final Value<int> rowid;
  const WorkoutsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.calories = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.track = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutsCompanion.insert({
    required String id,
    required String type,
    required DateTime start,
    required DateTime end,
    required int calories,
    this.distanceKm = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.track = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       start = Value(start),
       end = Value(end),
       calories = Value(calories);
  static Insertable<WorkoutRow> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<DateTime>? start,
    Expression<DateTime>? end,
    Expression<int>? calories,
    Expression<double>? distanceKm,
    Expression<int>? avgHeartRate,
    Expression<String>? track,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (calories != null) 'calories': calories,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (avgHeartRate != null) 'avg_heart_rate': avgHeartRate,
      if (track != null) 'track': track,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<DateTime>? start,
    Value<DateTime>? end,
    Value<int>? calories,
    Value<double?>? distanceKm,
    Value<int?>? avgHeartRate,
    Value<String>? track,
    Value<int>? rowid,
  }) {
    return WorkoutsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      start: start ?? this.start,
      end: end ?? this.end,
      calories: calories ?? this.calories,
      distanceKm: distanceKm ?? this.distanceKm,
      avgHeartRate: avgHeartRate ?? this.avgHeartRate,
      track: track ?? this.track,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<DateTime>(end.value);
    }
    if (calories.present) {
      map['calories'] = Variable<int>(calories.value);
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
    }
    if (avgHeartRate.present) {
      map['avg_heart_rate'] = Variable<int>(avgHeartRate.value);
    }
    if (track.present) {
      map['track'] = Variable<String>(track.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('calories: $calories, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('track: $track, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppRulesTable extends AppRules with TableInfo<$AppRulesTable, AppRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _appIdMeta = const VerificationMeta('appId');
  @override
  late final GeneratedColumn<String> appId = GeneratedColumn<String>(
    'app_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appNameMeta = const VerificationMeta('appName');
  @override
  late final GeneratedColumn<String> appName = GeneratedColumn<String>(
    'app_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _forwardMeta = const VerificationMeta('forward');
  @override
  late final GeneratedColumn<bool> forward = GeneratedColumn<bool>(
    'forward',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("forward" IN (0, 1))'),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _lastSeenMeta = const VerificationMeta('lastSeen');
  @override
  late final GeneratedColumn<DateTime> lastSeen = GeneratedColumn<DateTime>(
    'last_seen',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [appId, appName, forward, lastSeen];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_rules';
  @override
  VerificationContext validateIntegrity(Insertable<AppRule> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('app_id')) {
      context.handle(_appIdMeta, appId.isAcceptableOrUnknown(data['app_id']!, _appIdMeta));
    } else if (isInserting) {
      context.missing(_appIdMeta);
    }
    if (data.containsKey('app_name')) {
      context.handle(_appNameMeta, appName.isAcceptableOrUnknown(data['app_name']!, _appNameMeta));
    } else if (isInserting) {
      context.missing(_appNameMeta);
    }
    if (data.containsKey('forward')) {
      context.handle(_forwardMeta, forward.isAcceptableOrUnknown(data['forward']!, _forwardMeta));
    }
    if (data.containsKey('last_seen')) {
      context.handle(_lastSeenMeta, lastSeen.isAcceptableOrUnknown(data['last_seen']!, _lastSeenMeta));
    } else if (isInserting) {
      context.missing(_lastSeenMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {appId};
  @override
  AppRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppRule(
      appId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}app_id'])!,
      appName: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}app_name'])!,
      forward: attachedDatabase.typeMapping.read(DriftSqlType.bool, data['${effectivePrefix}forward'])!,
      lastSeen: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}last_seen'])!,
    );
  }

  @override
  $AppRulesTable createAlias(String alias) {
    return $AppRulesTable(attachedDatabase, alias);
  }
}

class AppRule extends DataClass implements Insertable<AppRule> {
  final String appId;
  final String appName;
  final bool forward;
  final DateTime lastSeen;
  const AppRule({required this.appId, required this.appName, required this.forward, required this.lastSeen});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['app_id'] = Variable<String>(appId);
    map['app_name'] = Variable<String>(appName);
    map['forward'] = Variable<bool>(forward);
    map['last_seen'] = Variable<DateTime>(lastSeen);
    return map;
  }

  AppRulesCompanion toCompanion(bool nullToAbsent) {
    return AppRulesCompanion(
      appId: Value(appId),
      appName: Value(appName),
      forward: Value(forward),
      lastSeen: Value(lastSeen),
    );
  }

  factory AppRule.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppRule(
      appId: serializer.fromJson<String>(json['appId']),
      appName: serializer.fromJson<String>(json['appName']),
      forward: serializer.fromJson<bool>(json['forward']),
      lastSeen: serializer.fromJson<DateTime>(json['lastSeen']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'appId': serializer.toJson<String>(appId),
      'appName': serializer.toJson<String>(appName),
      'forward': serializer.toJson<bool>(forward),
      'lastSeen': serializer.toJson<DateTime>(lastSeen),
    };
  }

  AppRule copyWith({String? appId, String? appName, bool? forward, DateTime? lastSeen}) => AppRule(
    appId: appId ?? this.appId,
    appName: appName ?? this.appName,
    forward: forward ?? this.forward,
    lastSeen: lastSeen ?? this.lastSeen,
  );
  AppRule copyWithCompanion(AppRulesCompanion data) {
    return AppRule(
      appId: data.appId.present ? data.appId.value : this.appId,
      appName: data.appName.present ? data.appName.value : this.appName,
      forward: data.forward.present ? data.forward.value : this.forward,
      lastSeen: data.lastSeen.present ? data.lastSeen.value : this.lastSeen,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppRule(')
          ..write('appId: $appId, ')
          ..write('appName: $appName, ')
          ..write('forward: $forward, ')
          ..write('lastSeen: $lastSeen')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(appId, appName, forward, lastSeen);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppRule &&
          other.appId == this.appId &&
          other.appName == this.appName &&
          other.forward == this.forward &&
          other.lastSeen == this.lastSeen);
}

class AppRulesCompanion extends UpdateCompanion<AppRule> {
  final Value<String> appId;
  final Value<String> appName;
  final Value<bool> forward;
  final Value<DateTime> lastSeen;
  final Value<int> rowid;
  const AppRulesCompanion({
    this.appId = const Value.absent(),
    this.appName = const Value.absent(),
    this.forward = const Value.absent(),
    this.lastSeen = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppRulesCompanion.insert({
    required String appId,
    required String appName,
    this.forward = const Value.absent(),
    required DateTime lastSeen,
    this.rowid = const Value.absent(),
  }) : appId = Value(appId),
       appName = Value(appName),
       lastSeen = Value(lastSeen);
  static Insertable<AppRule> custom({
    Expression<String>? appId,
    Expression<String>? appName,
    Expression<bool>? forward,
    Expression<DateTime>? lastSeen,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (appId != null) 'app_id': appId,
      if (appName != null) 'app_name': appName,
      if (forward != null) 'forward': forward,
      if (lastSeen != null) 'last_seen': lastSeen,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppRulesCompanion copyWith({
    Value<String>? appId,
    Value<String>? appName,
    Value<bool>? forward,
    Value<DateTime>? lastSeen,
    Value<int>? rowid,
  }) {
    return AppRulesCompanion(
      appId: appId ?? this.appId,
      appName: appName ?? this.appName,
      forward: forward ?? this.forward,
      lastSeen: lastSeen ?? this.lastSeen,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (appId.present) {
      map['app_id'] = Variable<String>(appId.value);
    }
    if (appName.present) {
      map['app_name'] = Variable<String>(appName.value);
    }
    if (forward.present) {
      map['forward'] = Variable<bool>(forward.value);
    }
    if (lastSeen.present) {
      map['last_seen'] = Variable<DateTime>(lastSeen.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppRulesCompanion(')
          ..write('appId: $appId, ')
          ..write('appName: $appName, ')
          ..write('forward: $forward, ')
          ..write('lastSeen: $lastSeen, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ActivitySamplesTable activitySamples = $ActivitySamplesTable(this);
  late final $SleepSegmentsTable sleepSegments = $SleepSegmentsTable(this);
  late final $WorkoutsTable workouts = $WorkoutsTable(this);
  late final $AppRulesTable appRules = $AppRulesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [activitySamples, sleepSegments, workouts, appRules];
}

typedef $$ActivitySamplesTableCreateCompanionBuilder = ActivitySamplesCompanion Function({
  required DateTime time,
  Value<int> steps,
  Value<int?> heartRate,
  Value<int?> spo2,
  Value<int?> stress,
  Value<double> calories,
  Value<int> rowid,
});
typedef $$ActivitySamplesTableUpdateCompanionBuilder = ActivitySamplesCompanion Function({
  Value<DateTime> time,
  Value<int> steps,
  Value<int?> heartRate,
  Value<int?> spo2,
  Value<int?> stress,
  Value<double> calories,
  Value<int> rowid,
});

class $$ActivitySamplesTableFilterComposer extends Composer<_$AppDatabase, $ActivitySamplesTable> {
  $$ActivitySamplesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get time =>
      $composableBuilder(column: $table.time, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get steps => $composableBuilder(column: $table.steps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get heartRate =>
      $composableBuilder(column: $table.heartRate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get spo2 => $composableBuilder(column: $table.spo2, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get stress =>
      $composableBuilder(column: $table.stress, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => ColumnFilters(column));
}

class $$ActivitySamplesTableOrderingComposer extends Composer<_$AppDatabase, $ActivitySamplesTable> {
  $$ActivitySamplesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get time =>
      $composableBuilder(column: $table.time, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get heartRate =>
      $composableBuilder(column: $table.heartRate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get spo2 =>
      $composableBuilder(column: $table.spo2, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get stress =>
      $composableBuilder(column: $table.stress, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => ColumnOrderings(column));
}

class $$ActivitySamplesTableAnnotationComposer extends Composer<_$AppDatabase, $ActivitySamplesTable> {
  $$ActivitySamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get time => $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<int> get steps => $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<int> get heartRate => $composableBuilder(column: $table.heartRate, builder: (column) => column);

  GeneratedColumn<int> get spo2 => $composableBuilder(column: $table.spo2, builder: (column) => column);

  GeneratedColumn<int> get stress => $composableBuilder(column: $table.stress, builder: (column) => column);

  GeneratedColumn<double> get calories => $composableBuilder(column: $table.calories, builder: (column) => column);
}

class $$ActivitySamplesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActivitySamplesTable,
          ActivityRow,
          $$ActivitySamplesTableFilterComposer,
          $$ActivitySamplesTableOrderingComposer,
          $$ActivitySamplesTableAnnotationComposer,
          $$ActivitySamplesTableCreateCompanionBuilder,
          $$ActivitySamplesTableUpdateCompanionBuilder,
          (ActivityRow, BaseReferences<_$AppDatabase, $ActivitySamplesTable, ActivityRow>),
          ActivityRow,
          PrefetchHooks Function()
        > {
  $$ActivitySamplesTableTableManager(_$AppDatabase db, $ActivitySamplesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ActivitySamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ActivitySamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ActivitySamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> time = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<int?> heartRate = const Value.absent(),
                Value<int?> spo2 = const Value.absent(),
                Value<int?> stress = const Value.absent(),
                Value<double> calories = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActivitySamplesCompanion(
                time: time,
                steps: steps,
                heartRate: heartRate,
                spo2: spo2,
                stress: stress,
                calories: calories,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime time,
                Value<int> steps = const Value.absent(),
                Value<int?> heartRate = const Value.absent(),
                Value<int?> spo2 = const Value.absent(),
                Value<int?> stress = const Value.absent(),
                Value<double> calories = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActivitySamplesCompanion.insert(
                time: time,
                steps: steps,
                heartRate: heartRate,
                spo2: spo2,
                stress: stress,
                calories: calories,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ActivitySamplesTable, ActivityRow>(table),
                  BaseReferences<_$AppDatabase, $ActivitySamplesTable, ActivityRow>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActivitySamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActivitySamplesTable,
      ActivityRow,
      $$ActivitySamplesTableFilterComposer,
      $$ActivitySamplesTableOrderingComposer,
      $$ActivitySamplesTableAnnotationComposer,
      $$ActivitySamplesTableCreateCompanionBuilder,
      $$ActivitySamplesTableUpdateCompanionBuilder,
      (ActivityRow, BaseReferences<_$AppDatabase, $ActivitySamplesTable, ActivityRow>),
      ActivityRow,
      PrefetchHooks Function()
    >;
typedef $$SleepSegmentsTableCreateCompanionBuilder = SleepSegmentsCompanion Function({
  required DateTime start,
  required DateTime end,
  required m.SleepStage stage,
  Value<int> rowid,
});
typedef $$SleepSegmentsTableUpdateCompanionBuilder = SleepSegmentsCompanion Function({
  Value<DateTime> start,
  Value<DateTime> end,
  Value<m.SleepStage> stage,
  Value<int> rowid,
});

class $$SleepSegmentsTableFilterComposer extends Composer<_$AppDatabase, $SleepSegmentsTable> {
  $$SleepSegmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get end => $composableBuilder(column: $table.end, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<m.SleepStage, m.SleepStage, int> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$SleepSegmentsTableOrderingComposer extends Composer<_$AppDatabase, $SleepSegmentsTable> {
  $$SleepSegmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get end =>
      $composableBuilder(column: $table.end, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => ColumnOrderings(column));
}

class $$SleepSegmentsTableAnnotationComposer extends Composer<_$AppDatabase, $SleepSegmentsTable> {
  $$SleepSegmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get start => $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<DateTime> get end => $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumnWithTypeConverter<m.SleepStage, int> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);
}

class $$SleepSegmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepSegmentsTable,
          SleepRow,
          $$SleepSegmentsTableFilterComposer,
          $$SleepSegmentsTableOrderingComposer,
          $$SleepSegmentsTableAnnotationComposer,
          $$SleepSegmentsTableCreateCompanionBuilder,
          $$SleepSegmentsTableUpdateCompanionBuilder,
          (SleepRow, BaseReferences<_$AppDatabase, $SleepSegmentsTable, SleepRow>),
          SleepRow,
          PrefetchHooks Function()
        > {
  $$SleepSegmentsTableTableManager(_$AppDatabase db, $SleepSegmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SleepSegmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SleepSegmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$SleepSegmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<DateTime> start = const Value.absent(),
            Value<DateTime> end = const Value.absent(),
            Value<m.SleepStage> stage = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SleepSegmentsCompanion(start: start, end: end, stage: stage, rowid: rowid),
          createCompanionCallback: ({
            required DateTime start,
            required DateTime end,
            required m.SleepStage stage,
            Value<int> rowid = const Value.absent(),
          }) => SleepSegmentsCompanion.insert(start: start, end: end, stage: stage, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepSegmentsTable, SleepRow>(table),
                  BaseReferences<_$AppDatabase, $SleepSegmentsTable, SleepRow>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepSegmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepSegmentsTable,
      SleepRow,
      $$SleepSegmentsTableFilterComposer,
      $$SleepSegmentsTableOrderingComposer,
      $$SleepSegmentsTableAnnotationComposer,
      $$SleepSegmentsTableCreateCompanionBuilder,
      $$SleepSegmentsTableUpdateCompanionBuilder,
      (SleepRow, BaseReferences<_$AppDatabase, $SleepSegmentsTable, SleepRow>),
      SleepRow,
      PrefetchHooks Function()
    >;
typedef $$WorkoutsTableCreateCompanionBuilder = WorkoutsCompanion Function({
  required String id,
  required String type,
  required DateTime start,
  required DateTime end,
  required int calories,
  Value<double?> distanceKm,
  Value<int?> avgHeartRate,
  Value<String> track,
  Value<int> rowid,
});
typedef $$WorkoutsTableUpdateCompanionBuilder = WorkoutsCompanion Function({
  Value<String> id,
  Value<String> type,
  Value<DateTime> start,
  Value<DateTime> end,
  Value<int> calories,
  Value<double?> distanceKm,
  Value<int?> avgHeartRate,
  Value<String> track,
  Value<int> rowid,
});

class $$WorkoutsTableFilterComposer extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get end => $composableBuilder(column: $table.end, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get distanceKm =>
      $composableBuilder(column: $table.distanceKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get avgHeartRate =>
      $composableBuilder(column: $table.avgHeartRate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get track =>
      $composableBuilder(column: $table.track, builder: (column) => ColumnFilters(column));
}

class $$WorkoutsTableOrderingComposer extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get end =>
      $composableBuilder(column: $table.end, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get distanceKm =>
      $composableBuilder(column: $table.distanceKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get avgHeartRate =>
      $composableBuilder(column: $table.avgHeartRate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get track =>
      $composableBuilder(column: $table.track, builder: (column) => ColumnOrderings(column));
}

class $$WorkoutsTableAnnotationComposer extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get start => $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<DateTime> get end => $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumn<int> get calories => $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get distanceKm => $composableBuilder(column: $table.distanceKm, builder: (column) => column);

  GeneratedColumn<int> get avgHeartRate => $composableBuilder(column: $table.avgHeartRate, builder: (column) => column);

  GeneratedColumn<String> get track => $composableBuilder(column: $table.track, builder: (column) => column);
}

class $$WorkoutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutsTable,
          WorkoutRow,
          $$WorkoutsTableFilterComposer,
          $$WorkoutsTableOrderingComposer,
          $$WorkoutsTableAnnotationComposer,
          $$WorkoutsTableCreateCompanionBuilder,
          $$WorkoutsTableUpdateCompanionBuilder,
          (WorkoutRow, BaseReferences<_$AppDatabase, $WorkoutsTable, WorkoutRow>),
          WorkoutRow,
          PrefetchHooks Function()
        > {
  $$WorkoutsTableTableManager(_$AppDatabase db, $WorkoutsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$WorkoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$WorkoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$WorkoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> start = const Value.absent(),
                Value<DateTime> end = const Value.absent(),
                Value<int> calories = const Value.absent(),
                Value<double?> distanceKm = const Value.absent(),
                Value<int?> avgHeartRate = const Value.absent(),
                Value<String> track = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutsCompanion(
                id: id,
                type: type,
                start: start,
                end: end,
                calories: calories,
                distanceKm: distanceKm,
                avgHeartRate: avgHeartRate,
                track: track,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                required DateTime start,
                required DateTime end,
                required int calories,
                Value<double?> distanceKm = const Value.absent(),
                Value<int?> avgHeartRate = const Value.absent(),
                Value<String> track = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutsCompanion.insert(
                id: id,
                type: type,
                start: start,
                end: end,
                calories: calories,
                distanceKm: distanceKm,
                avgHeartRate: avgHeartRate,
                track: track,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkoutsTable, WorkoutRow>(table),
                  BaseReferences<_$AppDatabase, $WorkoutsTable, WorkoutRow>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutsTable,
      WorkoutRow,
      $$WorkoutsTableFilterComposer,
      $$WorkoutsTableOrderingComposer,
      $$WorkoutsTableAnnotationComposer,
      $$WorkoutsTableCreateCompanionBuilder,
      $$WorkoutsTableUpdateCompanionBuilder,
      (WorkoutRow, BaseReferences<_$AppDatabase, $WorkoutsTable, WorkoutRow>),
      WorkoutRow,
      PrefetchHooks Function()
    >;
typedef $$AppRulesTableCreateCompanionBuilder = AppRulesCompanion Function({
  required String appId,
  required String appName,
  Value<bool> forward,
  required DateTime lastSeen,
  Value<int> rowid,
});
typedef $$AppRulesTableUpdateCompanionBuilder = AppRulesCompanion Function({
  Value<String> appId,
  Value<String> appName,
  Value<bool> forward,
  Value<DateTime> lastSeen,
  Value<int> rowid,
});

class $$AppRulesTableFilterComposer extends Composer<_$AppDatabase, $AppRulesTable> {
  $$AppRulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get appId =>
      $composableBuilder(column: $table.appId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get appName =>
      $composableBuilder(column: $table.appName, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get forward =>
      $composableBuilder(column: $table.forward, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSeen =>
      $composableBuilder(column: $table.lastSeen, builder: (column) => ColumnFilters(column));
}

class $$AppRulesTableOrderingComposer extends Composer<_$AppDatabase, $AppRulesTable> {
  $$AppRulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get appId =>
      $composableBuilder(column: $table.appId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get appName =>
      $composableBuilder(column: $table.appName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get forward =>
      $composableBuilder(column: $table.forward, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSeen =>
      $composableBuilder(column: $table.lastSeen, builder: (column) => ColumnOrderings(column));
}

class $$AppRulesTableAnnotationComposer extends Composer<_$AppDatabase, $AppRulesTable> {
  $$AppRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get appId => $composableBuilder(column: $table.appId, builder: (column) => column);

  GeneratedColumn<String> get appName => $composableBuilder(column: $table.appName, builder: (column) => column);

  GeneratedColumn<bool> get forward => $composableBuilder(column: $table.forward, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSeen => $composableBuilder(column: $table.lastSeen, builder: (column) => column);
}

class $$AppRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppRulesTable,
          AppRule,
          $$AppRulesTableFilterComposer,
          $$AppRulesTableOrderingComposer,
          $$AppRulesTableAnnotationComposer,
          $$AppRulesTableCreateCompanionBuilder,
          $$AppRulesTableUpdateCompanionBuilder,
          (AppRule, BaseReferences<_$AppDatabase, $AppRulesTable, AppRule>),
          AppRule,
          PrefetchHooks Function()
        > {
  $$AppRulesTableTableManager(_$AppDatabase db, $AppRulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$AppRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$AppRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$AppRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> appId = const Value.absent(),
            Value<String> appName = const Value.absent(),
            Value<bool> forward = const Value.absent(),
            Value<DateTime> lastSeen = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AppRulesCompanion(appId: appId, appName: appName, forward: forward, lastSeen: lastSeen, rowid: rowid),
          createCompanionCallback:
              ({
                required String appId,
                required String appName,
                Value<bool> forward = const Value.absent(),
                required DateTime lastSeen,
                Value<int> rowid = const Value.absent(),
              }) => AppRulesCompanion.insert(
                appId: appId,
                appName: appName,
                forward: forward,
                lastSeen: lastSeen,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppRulesTable, AppRule>(table),
                  BaseReferences<_$AppDatabase, $AppRulesTable, AppRule>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppRulesTable,
      AppRule,
      $$AppRulesTableFilterComposer,
      $$AppRulesTableOrderingComposer,
      $$AppRulesTableAnnotationComposer,
      $$AppRulesTableCreateCompanionBuilder,
      $$AppRulesTableUpdateCompanionBuilder,
      (AppRule, BaseReferences<_$AppDatabase, $AppRulesTable, AppRule>),
      AppRule,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ActivitySamplesTableTableManager get activitySamples =>
      $$ActivitySamplesTableTableManager(_db, _db.activitySamples);
  $$SleepSegmentsTableTableManager get sleepSegments => $$SleepSegmentsTableTableManager(_db, _db.sleepSegments);
  $$WorkoutsTableTableManager get workouts => $$WorkoutsTableTableManager(_db, _db.workouts);
  $$AppRulesTableTableManager get appRules => $$AppRulesTableTableManager(_db, _db.appRules);
}
