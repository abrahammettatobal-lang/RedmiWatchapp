// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../data/export.dart';
import '../../domain/models.dart';
import '../theme.dart';
import '../widgets.dart';

class HealthPage extends StatefulWidget {
  const HealthPage({super.key});
  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _DayData {
  final List<ActivitySample> samples;
  final List<SleepSegment> sleep;
  final List<DaySummary> week;
  final List<Workout> workouts;
  const _DayData(this.samples, this.sleep, this.week, this.workouts);
}

class _HealthPageState extends State<HealthPage> {
  DateTime _day = DateUtils.dateOnly(DateTime.now());
  Future<_DayData>? _data;

  Future<_DayData> _load(AppDatabase db) async {
    final next = _day.add(const Duration(days: 1));
    // Sleep that ends this morning starts the evening before.
    final sleepFrom = _day.subtract(const Duration(hours: 6));
    return _DayData(
      await db.samplesBetween(_day, next),
      await db.sleepBetween(sleepFrom, _day.add(const Duration(hours: 18))),
      await db.daySummaries(_day.subtract(const Duration(days: 6)), next),
      await db.allWorkouts(),
    );
  }

  void _reload() => setState(() => _data = _load(context.session.db));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _data ??= _load(context.session.db);
  }

  @override
  Widget build(BuildContext context) {
    final session = context.session;
    final fmt = DateFormat.yMMMMEEEEd('es');
    return PageBody(
      title: 'Salud',
      actions: [
        IconButton(
          tooltip: 'Leer del reloj',
          icon: const Icon(Icons.sync),
          onPressed: session.state.ready
              ? () async {
                  await runWithFeedback(context, () async {
                    await session.syncHealth();
                  }, done: 'Datos de salud actualizados');
                  _reload();
                }
              : null,
        ),
      ],
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () {
                _day = _day.subtract(const Duration(days: 1));
                _reload();
              },
            ),
            Expanded(
              child: TextButton(
                onPressed: () async {
                  final d = await showDatePicker(
                    context: context,
                    initialDate: _day,
                    firstDate: DateTime(2023),
                    lastDate: DateTime.now(),
                  );
                  if (d != null) {
                    _day = d;
                    _reload();
                  }
                },
                child: Text(fmt.format(_day)),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: _day.isBefore(DateUtils.dateOnly(DateTime.now()))
                  ? () {
                      _day = _day.add(const Duration(days: 1));
                      _reload();
                    }
                  : null,
            ),
          ],
        ),
        FutureBuilder<_DayData>(
          future: _data,
          builder: (context, snap) {
            if (snap.hasError) {
              return Text('No pude leer los datos: ${snap.error}');
            }
            if (!snap.hasData) return const LinearProgressIndicator();
            return _content(context, snap.data!);
          },
        ),
      ],
    );
  }

  Widget _content(BuildContext context, _DayData d) {
    final steps = d.samples.fold<int>(0, (a, s) => a + s.steps);
    final kcal = d.samples.fold<double>(0, (a, s) => a + s.calories);
    final hrs = [
      for (final s in d.samples)
        if (s.heartRate != null && s.heartRate! > 0) s.heartRate!,
    ];
    final sleepByStage = <SleepStage, Duration>{};
    for (final s in d.sleep) {
      sleepByStage[s.stage] = (sleepByStage[s.stage] ?? Duration.zero) + s.duration;
    }
    final asleep = sleepByStage.entries
        .where((e) => e.key != SleepStage.awake)
        .fold(Duration.zero, (a, e) => a + e.value);
    final dayWorkouts = d.workouts.where((w) => DateUtils.isSameDay(w.start, _day)).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _StatStrip(
          stats: [
            (Metric.steps, 'Pasos', NumberFormat.decimalPattern('es').format(steps), null),
            (Metric.calories, 'Calorías', '${kcal.round()}', 'kcal'),
            (
              Metric.heart,
              'Ritmo',
              hrs.isEmpty ? '—' : '${hrs.reduce((a, b) => a < b ? a : b)}–${hrs.reduce((a, b) => a > b ? a : b)}',
              'lpm',
            ),
            (Metric.sleep, 'Sueño', asleep == Duration.zero ? '—' : _dur(asleep), null),
          ],
        ),
        const SizedBox(height: 28),
        if (d.samples.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('No hay datos de este día. Toca el botón de sincronizar con el reloj conectado.'),
          ),
        if (d.samples.isNotEmpty)
          Section(
            title: 'Pasos por hora',
            children: [_ChartBox(height: 190, child: _stepsChart(context, d.samples))],
          ),
        if (hrs.isNotEmpty)
          Section(
            title: 'Ritmo cardiaco',
            children: [_ChartBox(height: 190, child: _hrChart(context, d.samples))],
          ),
        if (d.sleep.isNotEmpty)
          Section(
            title: 'Sueño',
            children: [
              for (final st in SleepStage.values)
                if (sleepByStage[st] != null)
                  ListTile(
                    dense: true,
                    leading: Container(width: 10, height: 10, color: _stageColor(context, st)),
                    title: Text(_stageName(st)),
                    trailing: Text(
                      _dur(sleepByStage[st]!),
                      style: ZTheme.readout(context, color: Theme.of(context).colorScheme.onSurface),
                    ),
                  ),
            ],
          ),
        Section(
          title: 'Últimos 7 días',
          children: [_ChartBox(height: 180, child: _weekChart(context, d.week))],
        ),
        Section(
          title: 'Entrenamientos',
          children: [
            if (d.workouts.isEmpty) const ListTile(title: Text('Todavía no hay entrenamientos guardados.')),
            for (final w in (dayWorkouts.isNotEmpty ? dayWorkouts : d.workouts.take(10)))
              ListTile(
                leading: const Icon(Icons.fitness_center),
                title: Text(w.type),
                subtitle: Text(
                  [
                    DateFormat('d MMM HH:mm', 'es').format(w.start),
                    _dur(w.end.difference(w.start)),
                    if (w.distanceKm != null) '${w.distanceKm!.toStringAsFixed(2)} km',
                    '${w.calories} kcal',
                    if (w.avgHeartRate != null) '${w.avgHeartRate} lpm',
                  ].join(' · '),
                ),
                trailing: w.track.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Exportar ruta GPX',
                        icon: const Icon(Icons.route),
                        onPressed: () =>
                            saveText(context, 'entrenamiento_${w.id}.gpx', workoutToGpx(w), 'application/gpx+xml'),
                      ),
              ),
          ],
        ),
        Section(
          title: 'Exportar',
          children: [
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton.icon(
                  icon: const Icon(Icons.table_chart),
                  label: const Text('Actividad del día (CSV)'),
                  onPressed: d.samples.isEmpty
                      ? null
                      : () => saveText(
                          context,
                          'actividad_${DateFormat('yyyy-MM-dd').format(_day)}.csv',
                          samplesToCsv(d.samples),
                          'text/csv',
                        ),
                ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.bedtime),
                  label: const Text('Sueño (CSV)'),
                  onPressed: d.sleep.isEmpty
                      ? null
                      : () => saveText(
                          context,
                          'sueno_${DateFormat('yyyy-MM-dd').format(_day)}.csv',
                          sleepToCsv(d.sleep),
                          'text/csv',
                        ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _stepsChart(BuildContext context, List<ActivitySample> samples) {
    final perHour = List<int>.filled(24, 0);
    for (final s in samples) {
      perHour[s.time.hour] += s.steps;
    }
    final color = ZTheme.metric(context, Metric.steps);
    return BarChart(
      BarChartData(
        gridData: _grid(context),
        borderData: FlBorderData(show: false),
        titlesData: _hourTitles(context),
        barGroups: [
          for (var h = 0; h < 24; h++)
            BarChartGroupData(
              x: h,
              barRods: [
                BarChartRodData(
                  toY: perHour[h].toDouble(),
                  color: color,
                  width: 7,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(1)),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _hrChart(BuildContext context, List<ActivitySample> samples) {
    // Averaged over 10 minutes: minute readings are too noisy to read.
    final buckets = <int, List<int>>{};
    for (final s in samples) {
      final hr = s.heartRate;
      if (hr == null || hr <= 0) continue;
      buckets.putIfAbsent((s.time.hour * 60 + s.time.minute) ~/ 10, () => []).add(hr);
    }
    final spots = [
      for (final k in buckets.keys.toList()..sort())
        FlSpot(k * 10 / 60 + 5 / 60, buckets[k]!.reduce((a, b) => a + b) / buckets[k]!.length),
    ];
    return LineChart(
      LineChartData(
        minX: 0,
        maxX: 24,
        gridData: _grid(context),
        borderData: FlBorderData(show: false),
        titlesData: _hourTitles(context),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.2,
            dotData: const FlDotData(show: false),
            color: ZTheme.metric(context, Metric.heart),
            barWidth: 1.6,
            belowBarData: BarAreaData(show: true, color: ZTheme.metric(context, Metric.heart).withValues(alpha: 0.08)),
          ),
        ],
      ),
    );
  }

  Widget _weekChart(BuildContext context, List<DaySummary> week) {
    final color = ZTheme.metric(context, Metric.steps);
    final days = [for (var i = 6; i >= 0; i--) _day.subtract(Duration(days: i))];
    return BarChart(
      BarChartData(
        gridData: _grid(context),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 44,
              getTitlesWidget: (v, meta) => _axisValue(context, v, meta),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  DateFormat.E('es').format(days[v.toInt()]).toUpperCase(),
                  style: ZTheme.readout(context).copyWith(fontSize: 10.5),
                ),
              ),
            ),
          ),
        ),
        barGroups: [
          for (var i = 0; i < 7; i++)
            BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: (week.where((w) => DateUtils.isSameDay(w.day, days[i])).firstOrNull?.steps ?? 0).toDouble(),
                  color: DateUtils.isSameDay(days[i], _day) ? ZTheme.accent(context) : color,
                  width: 16,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(1)),
                ),
              ],
            ),
        ],
      ),
    );
  }

  /// A value on the left axis; the top one is left out when it isn't round.
  Widget _axisValue(BuildContext context, double v, TitleMeta meta) {
    if (v == meta.max && v % meta.appliedInterval != 0) return const SizedBox.shrink();
    final text = v >= 1000 ? '${(v / 1000).toStringAsFixed(v % 1000 == 0 ? 0 : 1)}k' : v.round().toString();
    return SideTitleWidget(
      meta: meta,
      child: Text(text, style: ZTheme.readout(context).copyWith(fontSize: 10.5)),
    );
  }

  FlGridData _grid(BuildContext context) => FlGridData(
    drawVerticalLine: false,
    getDrawingHorizontalLine: (_) =>
        FlLine(color: Theme.of(context).colorScheme.outlineVariant, strokeWidth: 1, dashArray: [2, 3]),
  );

  FlTitlesData _hourTitles(BuildContext context) => FlTitlesData(
    topTitles: const AxisTitles(),
    rightTitles: const AxisTitles(),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 40,
        getTitlesWidget: (v, meta) => _axisValue(context, v, meta),
      ),
    ),
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        interval: 6,
        getTitlesWidget: (v, meta) => v.toInt() % 6 != 0 || v != v.roundToDouble()
            ? const SizedBox.shrink()
            : SideTitleWidget(
                meta: meta,
                child: Text(
                  '${v.toInt().toString().padLeft(2, '0')}:00',
                  style: ZTheme.readout(context).copyWith(fontSize: 10.5),
                ),
              ),
      ),
    ),
  );
}

String _dur(Duration d) => d.inHours > 0 ? '${d.inHours} h ${d.inMinutes % 60} min' : '${d.inMinutes} min';

String _stageName(SleepStage s) => switch (s) {
  SleepStage.awake => 'Despierto',
  SleepStage.light => 'Ligero',
  SleepStage.deep => 'Profundo',
  SleepStage.rem => 'REM',
};

Color _stageColor(BuildContext context, SleepStage s) {
  final base = ZTheme.metric(context, Metric.sleep);
  return switch (s) {
    SleepStage.awake => ZTheme.metric(context, Metric.calories),
    SleepStage.light => base.withValues(alpha: 0.45),
    SleepStage.deep => base,
    SleepStage.rem => ZTheme.metric(context, Metric.spo2),
  };
}

/// The day's four main numbers in one ruled strip.
class _StatStrip extends StatelessWidget {
  const _StatStrip({required this.stats});
  final List<(Metric, String, String, String?)> stats;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        border: Border.all(color: cs.outlineVariant),
        borderRadius: BorderRadius.circular(ZTheme.radius),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final cols = c.maxWidth >= 640 ? 4 : 2;
          final w = (c.maxWidth / cols).floorToDouble();
          return Wrap(
            children: [
              for (var i = 0; i < stats.length; i++)
                Container(
                  width: w,
                  padding: const EdgeInsets.fromLTRB(18, 16, 14, 18),
                  decoration: BoxDecoration(
                    border: Border(
                      top: i >= cols ? BorderSide(color: cs.outlineVariant) : BorderSide.none,
                      left: i % cols != 0 ? BorderSide(color: cs.outlineVariant) : BorderSide.none,
                    ),
                  ),
                  child: Readout(
                    metric: stats[i].$1,
                    label: stats[i].$2,
                    value: stats[i].$3,
                    unit: stats[i].$4,
                    size: 24,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// A chart inside a section, with room around it.
class _ChartBox extends StatelessWidget {
  const _ChartBox({required this.height, required this.child});
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 18, 18, 10),
    child: SizedBox(height: height, child: child),
  );
}
