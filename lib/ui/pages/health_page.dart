// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../data/export.dart';
import '../../domain/models.dart';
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
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _Stat('Pasos', NumberFormat.decimalPattern('es').format(steps), Icons.directions_walk),
            _Stat('Calorías', '${kcal.round()} kcal', Icons.local_fire_department),
            _Stat(
              'Ritmo cardiaco',
              hrs.isEmpty ? '–' : '${hrs.reduce((a, b) => a < b ? a : b)}–${hrs.reduce((a, b) => a > b ? a : b)} lpm',
              Icons.favorite,
            ),
            _Stat('Sueño', asleep == Duration.zero ? '–' : _dur(asleep), Icons.bedtime),
          ],
        ),
        if (d.samples.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('No hay datos de este día. Toca el botón de sincronizar con el reloj conectado.'),
          ),
        if (d.samples.isNotEmpty)
          Section(
            title: 'Pasos por hora',
            children: [SizedBox(height: 180, child: _stepsChart(context, d.samples))],
          ),
        if (hrs.isNotEmpty)
          Section(
            title: 'Ritmo cardiaco',
            children: [SizedBox(height: 180, child: _hrChart(context, d.samples))],
          ),
        if (d.sleep.isNotEmpty)
          Section(
            title: 'Sueño',
            children: [
              for (final st in SleepStage.values)
                if (sleepByStage[st] != null)
                  ListTile(
                    dense: true,
                    leading: Icon(Icons.circle, color: _stageColor(st)),
                    title: Text(_stageName(st)),
                    trailing: Text(_dur(sleepByStage[st]!)),
                  ),
            ],
          ),
        Section(
          title: 'Últimos 7 días',
          children: [SizedBox(height: 160, child: _weekChart(context, d.week))],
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
    final color = Theme.of(context).colorScheme.primary;
    return BarChart(
      BarChartData(
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: _hourTitles(),
        barGroups: [
          for (var h = 0; h < 24; h++)
            BarChartGroupData(
              x: h,
              barRods: [BarChartRodData(toY: perHour[h].toDouble(), color: color, width: 6)],
            ),
        ],
      ),
    );
  }

  Widget _hrChart(BuildContext context, List<ActivitySample> samples) {
    final spots = [
      for (final s in samples)
        if (s.heartRate != null && s.heartRate! > 0) FlSpot(s.time.hour + s.time.minute / 60, s.heartRate!.toDouble()),
    ];
    return LineChart(
      LineChartData(
        minX: 0,
        maxX: 24,
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: _hourTitles(),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            dotData: const FlDotData(show: false),
            color: Colors.redAccent,
            barWidth: 2,
          ),
        ],
      ),
    );
  }

  Widget _weekChart(BuildContext context, List<DaySummary> week) {
    final color = Theme.of(context).colorScheme.tertiary;
    final days = [for (var i = 6; i >= 0; i--) _day.subtract(Duration(days: i))];
    return BarChart(
      BarChartData(
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 44)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, meta) => SideTitleWidget(
                meta: meta,
                child: Text(DateFormat.E('es').format(days[v.toInt()]), style: const TextStyle(fontSize: 11)),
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
                  color: color,
                  width: 14,
                ),
              ],
            ),
        ],
      ),
    );
  }

  FlTitlesData _hourTitles() => FlTitlesData(
    topTitles: const AxisTitles(),
    rightTitles: const AxisTitles(),
    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        interval: 6,
        getTitlesWidget: (v, meta) => SideTitleWidget(
          meta: meta,
          child: Text('${v.toInt()}h', style: const TextStyle(fontSize: 11)),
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

Color _stageColor(SleepStage s) => switch (s) {
  SleepStage.awake => Colors.orange,
  SleepStage.light => Colors.lightBlue,
  SleepStage.deep => Colors.indigo,
  SleepStage.rem => Colors.purple,
};

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, this.icon);
  final String label;
  final String value;
  final IconData icon;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 170,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 6),
            Text(value, style: Theme.of(context).textTheme.titleMedium),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    ),
  );
}
