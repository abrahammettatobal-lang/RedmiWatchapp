// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../domain/models.dart';
import '../../features/pc/pc_features.dart';
import '../app.dart';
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
    final (color, phaseText) = phaseLook(context, s);
    final desktop = Platform.isWindows || Platform.isLinux || Platform.isMacOS;
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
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
      subtitle: null,
      actions: [if (!s.ready) FilledButton(onPressed: session.connect, child: const Text('Conectar'))],
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Wrap(
            spacing: 16,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  Text(phaseText, style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                ],
              ),
              for (final f in facts) Text(f, style: t.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            ],
          ),
        ),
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
                  ('Calorías', calories == null ? '—' : '$calories', 'kcal'),
                  ('Ritmo ahora', live?.heartRate == null ? '—' : '${live!.heartRate}', 'lpm'),
                  ('Ritmo en reposo', d?.restingHr == null ? '—' : '${d!.restingHr}', 'lpm'),
                  ('SpO₂ promedio', d?.avgSpo2 == null ? '—' : '${d!.avgSpo2}', '%'),
                  ('Horas de pie', standing == null ? '—' : '$standing', 'h'),
                ],
                healthTime: s.lastHealthSync,
              ),
            );
          },
        ),
        const SizedBox(height: 24),
        if (!s.ready) const Card(child: NeedsWatch()),
        if (s.ready && w != null) ...[
          const BlockLabel('Acciones'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () async {
                  setState(() => _finding = !_finding);
                  await runWithFeedback(context, () => w.findWatch(_finding));
                },
                icon: Icon(_finding ? Icons.stop : Icons.vibration),
                label: Text(_finding ? 'Dejar de buscar' : 'Buscar reloj'),
              ),
              OutlinedButton.icon(
                onPressed: () => runWithFeedback(
                  context,
                  () async => w.syncTime(DateTime.now(), await context.session.timeZoneId()),
                  done: 'Hora sincronizada',
                ),
                icon: const Icon(Icons.schedule),
                label: const Text('Sincronizar hora'),
              ),
              OutlinedButton.icon(
                onPressed: s.syncingHealth
                    ? null
                    : () async {
                        final b = await session.syncHealth();
                        if (!context.mounted) return;
                        setState(() {});
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              b == null
                                  ? 'No pude leer los datos de salud.'
                                  : 'Listo: ${b.samples.length} minutos, ${b.sleep.length} tramos de sueño, ${b.workouts.length} entrenamientos.',
                            ),
                          ),
                        );
                      },
                icon: s.syncingHealth
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.sync),
                label: const Text('Leer salud'),
              ),
              OutlinedButton.icon(
                onPressed: () => runWithFeedback(context, session.sendWeather, done: 'Clima enviado'),
                icon: const Icon(Icons.wb_sunny),
                label: const Text('Enviar clima'),
              ),
              if (desktop)
                OutlinedButton.icon(
                  onPressed: () => runWithFeedback(context, () async {
                    final err = await sendClipboardToWatch(w);
                    if (err != null) throw Exception(err);
                  }, done: 'Portapapeles enviado al reloj'),
                  icon: const Icon(Icons.content_paste),
                  label: const Text('Enviar portapapeles'),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Today's numbers: steps large on the left, the rest in a ruled grid.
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
  final List<(String, String, String)> metrics;
  final DateTime? healthTime;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final g = goal;
    final progress = (steps != null && g != null && g > 0) ? (steps! / g).clamp(0.0, 1.0) : null;
    final hero = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('PASOS HOY', style: ZTheme.label(context)),
          const SizedBox(height: 14),
          Text(steps == null ? '—' : _thousands(steps!), style: ZTheme.figure(context, size: 56)),
          const SizedBox(height: 16),
          if (progress != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(value: progress),
            ),
            const SizedBox(height: 8),
            Text(
              '${(progress * 100).round()}% de tu meta de ${_thousands(g!)}',
              style: t.bodySmall?.copyWith(color: cs.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: 6),
          Text(
            live
                ? 'En vivo desde el reloj'
                : healthTime == null
                ? 'Conecta el reloj para ver tus pasos'
                : '${fromWatch ? 'Según el reloj' : 'Guardado'} a las ${TimeOfDay.fromDateTime(healthTime!).format(context)}',
            style: t.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
    Widget grid(double width) {
      final cols = width >= 420 ? 3 : 2;
      final w = (width / cols).floorToDouble();
      return Wrap(
        children: [
          for (var i = 0; i < metrics.length; i++)
            Container(
              width: w,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              decoration: BoxDecoration(
                border: Border(
                  top: i >= cols ? BorderSide(color: cs.outlineVariant) : BorderSide.none,
                  left: i % cols != 0 ? BorderSide(color: cs.outlineVariant) : BorderSide.none,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(metrics[i].$1.toUpperCase(), style: ZTheme.label(context), maxLines: 1),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(metrics[i].$2, style: ZTheme.figure(context, size: 26)),
                      const SizedBox(width: 4),
                      if (metrics[i].$2 != '—')
                        Text(metrics[i].$3, style: t.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    ],
                  ),
                ],
              ),
            ),
        ],
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      child: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth >= 760) {
            const heroWidth = 300.0;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: heroWidth, child: hero),
                SizedBox(
                  width: c.maxWidth - heroWidth,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border(left: BorderSide(color: cs.outlineVariant)),
                    ),
                    child: grid(c.maxWidth - heroWidth - 1),
                  ),
                ),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              hero,
              Divider(color: cs.outlineVariant),
              grid(c.maxWidth),
            ],
          );
        },
      ),
    );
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
