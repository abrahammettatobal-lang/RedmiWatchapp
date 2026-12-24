// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../domain/models.dart';
import '../../features/pc/pc_features.dart';
import '../theme.dart';
import '../widgets.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool _finding = false;
  Future<List<DaySummary>>? _today;
  (DateTime?, int)? _loadedFor;

  /// Reloads today's numbers after each health sync and when the day changes.
  void _loadToday(DateTime? lastSync) {
    final now = DateTime.now();
    final key = (lastSync, now.day);
    if (_today != null && _loadedFor == key) return;
    _loadedFor = key;
    _today = context.session.db.daySummaries(DateTime(now.year, now.month, now.day), now);
  }

  Future<WatchSettings>? _settings;

  @override
  Widget build(BuildContext context) {
    final session = context.session;
    final s = session.state;
    final w = session.watch;
    final desktop = Platform.isWindows || Platform.isLinux || Platform.isMacOS;
    if (s.ready && w != null) _settings ??= w.settings();
    _loadToday(s.lastHealthSync);
    final name = session.isPanel
        ? (s.simulator ? 'Reloj simulado' : 'Redmi Watch 6')
        : s.saved?.name ?? (s.simulator ? 'Reloj simulado' : 'Redmi Watch 6');
    final facts = [
      if (session.isPanel) 'Vía ${session.prefs.hubName ?? 'tu teléfono'}',
      if (s.battery != null) 'Batería ${s.battery!.percent}%${s.battery!.charging ? ', cargando' : ''}',
      if (s.info != null) 'Firmware ${s.info!.firmware}',
    ];
    return PageBody(
      title: name,
      subtitle: facts.isEmpty ? null : facts.join('  ·  '),
      actions: [
        const StatusPill(),
        if (!s.ready) FilledButton(onPressed: session.connect, child: const Text('Conectar')),
      ],
      children: [
        FutureBuilder<List<DaySummary>>(
          future: _today,
          builder: (context, snap) {
            final d = snap.data?.firstOrNull;
            // The watch's live totals match its screen; the stored files lag behind.
            final live = s.live != null && s.live!.isToday(DateTime.now()) ? s.live : null;
            final steps = live?.steps ?? d?.steps;
            final calories = live?.calories ?? d?.calories.round();
            final standing = live?.standingHours ?? d?.standingHours;
            return FutureBuilder<WatchSettings>(
              future: _settings,
              builder: (context, set) => _TodayPanel(
                steps: steps,
                goal: set.data?.stepGoal,
                live: live != null,
                fromWatch: d?.fromWatch ?? false,
                metrics: [
                  (Metric.calories, 'Calorías', calories == null ? '—' : '$calories', 'kcal'),
                  (Metric.heart, 'Ritmo ahora', live?.heartRate == null ? '—' : '${live!.heartRate}', 'lpm'),
                  (Metric.heart, 'En reposo', d?.restingHr == null ? '—' : '${d!.restingHr}', 'lpm'),
                  (Metric.spo2, 'SpO₂', d?.avgSpo2 == null ? '—' : '${d!.avgSpo2}', '%'),
                  (Metric.standing, 'De pie', standing == null ? '—' : '$standing', 'h'),
                  (Metric.heart, 'Ritmo máximo', d?.maxHr == null ? '—' : '${d!.maxHr}', 'lpm'),
                ],
                healthTime: s.lastHealthSync,
              ),
            );
          },
        ),
        const SizedBox(height: 32),
        if (!s.ready) const Section(title: 'Conexión', children: [NeedsWatch()]),
        if (s.ready && w != null) ...[
          const BlockLabel('Acciones'),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              KeyButton(
                icon: _finding ? Icons.stop_circle_outlined : Icons.vibration,
                label: _finding ? 'Dejar de buscar' : 'Buscar reloj',
                onPressed: () async {
                  setState(() => _finding = !_finding);
                  await runWithFeedback(context, () => w.findWatch(_finding));
                },
              ),
              KeyButton(
                icon: Icons.schedule,
                label: 'Sincronizar hora',
                onPressed: () => runWithFeedback(
                  context,
                  () async => w.syncTime(DateTime.now(), await context.session.timeZoneId()),
                  done: 'Hora sincronizada',
                ),
              ),
              KeyButton(
                icon: Icons.sync,
                label: 'Leer salud',
                busy: s.syncingHealth,
                onPressed: () async {
                  final b = await session.syncHealth();
                  if (!context.mounted) return;
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        b == null
                            ? 'No pude leer los datos de salud.'
                            : 'Listo: ${b.samples.length} minutos, ${b.sleep.length} tramos de sueño, '
                                  '${b.workouts.length} entrenamientos.',
                      ),
                    ),
                  );
                },
              ),
              KeyButton(
                icon: Icons.wb_sunny_outlined,
                label: 'Enviar clima',
                onPressed: () => runWithFeedback(context, session.sendWeather, done: 'Clima enviado'),
              ),
              if (desktop)
                KeyButton(
                  icon: Icons.content_paste,
                  label: 'Enviar portapapeles',
                  onPressed: () => runWithFeedback(context, () async {
                    final err = await sendClipboardToWatch(w);
                    if (err != null) throw Exception(err);
                  }, done: 'Portapapeles enviado al reloj'),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Today's numbers: steps on a watch dial, the rest as readouts in a ruled
/// grid next to it.
class _TodayPanel extends StatelessWidget {
  const _TodayPanel({
    required this.steps,
    required this.goal,
    required this.live,
    required this.fromWatch,
    required this.metrics,
    required this.healthTime,
  });
  final int? steps;
  final int? goal;
  final bool live;
  final bool fromWatch;
  final List<(Metric, String, String, String?)> metrics;
  final DateTime? healthTime;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final g = goal;
    final progress = (steps != null && g != null && g > 0) ? (steps! / g).clamp(0.0, 1.0) : null;
    final source = live
        ? 'EN VIVO'
        : healthTime == null
        ? 'SIN DATOS AÚN'
        : '${fromWatch ? 'DEL RELOJ' : 'GUARDADO'} ${TimeOfDay.fromDateTime(healthTime!).format(context)}';
    Widget dial(double size) => DialGauge(
      size: size,
      progress: progress,
      color: ZTheme.metric(context, Metric.steps),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('PASOS', style: ZTheme.label(context)),
          const SizedBox(height: 8),
          FittedBox(
            child: Text(steps == null ? '—' : _thousands(steps!), style: ZTheme.figure(context, size: size * 0.2)),
          ),
          const SizedBox(height: 8),
          Text(
            progress == null ? source : '${(progress * 100).round()}% DE ${_thousands(g!)}',
            style: ZTheme.readout(context),
          ),
        ],
      ),
    );
    Widget grid(double width) {
      final cols = width >= 520 ? 3 : 2;
      final w = (width / cols).floorToDouble();
      return Wrap(
        children: [
          for (var i = 0; i < metrics.length; i++)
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
                metric: metrics[i].$1,
                label: metrics[i].$2,
                value: metrics[i].$3,
                unit: metrics[i].$4,
                size: 26,
              ),
            ),
        ],
      );
    }

    final footer = Container(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: cs.outlineVariant)),
      ),
      child: Row(
        children: [
          if (live) ...[Container(width: 6, height: 6, color: ZTheme.accent(context)), const SizedBox(width: 8)],
          Expanded(child: Text(source, style: ZTheme.readout(context))),
          Text('HOY · ${_today()}', style: ZTheme.readout(context)),
        ],
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        border: Border.all(color: cs.outlineVariant),
        borderRadius: BorderRadius.circular(ZTheme.radius),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth >= 760) {
            const left = 300.0;
            return Column(
              children: [
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: left,
                        child: Padding(
                          padding: const EdgeInsets.all(28),
                          child: Center(child: dial(232)),
                        ),
                      ),
                      Container(width: 1, color: cs.outlineVariant),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [grid(c.maxWidth - left - 1)],
                        ),
                      ),
                    ],
                  ),
                ),
                footer,
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                child: Center(child: dial((c.maxWidth * 0.62).clamp(180.0, 240.0))),
              ),
              Divider(height: 1, color: cs.outlineVariant),
              grid(c.maxWidth),
              footer,
            ],
          );
        },
      ),
    );
  }

  static String _today() {
    final n = DateTime.now();
    const m = ['ENE', 'FEB', 'MAR', 'ABR', 'MAY', 'JUN', 'JUL', 'AGO', 'SEP', 'OCT', 'NOV', 'DIC'];
    return '${n.day} ${m[n.month - 1]}';
  }
}

String _thousands(int n) {
  final s = '$n';
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return b.toString();
}
