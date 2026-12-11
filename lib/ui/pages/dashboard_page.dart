// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../features/pc/pc_features.dart';
import '../app.dart';
import '../widgets.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool _finding = false;
  Future<List<DaySummary>>? _today;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final now = DateTime.now();
    _today ??= context.session.db.daySummaries(DateTime(now.year, now.month, now.day), now);
  }

  @override
  Widget build(BuildContext context) {
    final session = context.session;
    final s = session.state;
    final w = session.watch;
    final (color, phaseText) = phaseLook(context, s);
    final desktop = Platform.isWindows || Platform.isLinux || Platform.isMacOS;
    return PageBody(
      title: session.isPanel
          ? (s.simulator ? 'Reloj simulado' : 'Redmi Watch 6')
          : s.saved?.name ?? (s.simulator ? 'Reloj simulado' : 'Redmi Watch 6'),
      children: [
        Card(
          child: ListTile(
            leading: Icon(Icons.watch, color: color, size: 36),
            title: Text(phaseText),
            subtitle: Text(
              [
                if (session.isPanel) 'Vía ${session.prefs.hubName ?? 'tu teléfono'}',
                if (s.battery != null) 'Batería ${s.battery!.percent}%${s.battery!.charging ? ' (cargando)' : ''}',
                if (s.info != null) 'Firmware ${s.info!.firmware}',
                if (s.lastHealthSync != null)
                  'Salud leída a las ${TimeOfDay.fromDateTime(s.lastHealthSync!).format(context)}',
              ].join(' · '),
            ),
            trailing: s.ready ? null : FilledButton(onPressed: session.connect, child: const Text('Conectar')),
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
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Wrap(
                  spacing: 32,
                  runSpacing: 16,
                  children: [
                    _Stat('Pasos hoy', steps == null ? '—' : '$steps', Icons.directions_walk),
                    _Stat('Calorías', calories == null ? '—' : '$calories', Icons.local_fire_department),
                    if (live?.heartRate != null) _Stat('Ritmo ahora', '${live!.heartRate} lpm', Icons.monitor_heart),
                    if (live?.standingHours != null)
                      _Stat('Horas de pie', '${live!.standingHours}', Icons.accessibility_new),
                    _Stat('Ritmo en reposo', d?.restingHr == null ? '—' : '${d!.restingHr} lpm', Icons.favorite),
                    _Stat('SpO₂ promedio', d?.avgSpo2 == null ? '—' : '${d!.avgSpo2}%', Icons.air),
                  ],
                ),
              ),
            );
          },
        ),
        if (!s.ready) const NeedsWatch(),
        if (s.ready && w != null)
          Section(
            title: 'Acciones rápidas',
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: () async {
                        setState(() => _finding = !_finding);
                        await runWithFeedback(context, () => w.findWatch(_finding));
                      },
                      icon: Icon(_finding ? Icons.stop : Icons.vibration),
                      label: Text(_finding ? 'Dejar de buscar' : 'Buscar reloj'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => runWithFeedback(
                        context,
                        () => w.syncTime(DateTime.now(), DateTime.now().timeZoneName),
                        done: 'Hora sincronizada',
                      ),
                      icon: const Icon(Icons.schedule),
                      label: const Text('Sincronizar hora'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: s.syncingHealth
                          ? null
                          : () async {
                              final b = await session.syncHealth();
                              if (!context.mounted) return;
                              final now = DateTime.now();
                              setState(
                                () => _today = session.db.daySummaries(DateTime(now.year, now.month, now.day), now),
                              );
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
                    FilledButton.tonalIcon(
                      onPressed: () => runWithFeedback(context, session.sendWeather, done: 'Clima enviado'),
                      icon: const Icon(Icons.wb_sunny),
                      label: const Text('Enviar clima'),
                    ),
                    if (desktop)
                      FilledButton.tonalIcon(
                        onPressed: () => runWithFeedback(context, () async {
                          final err = await sendClipboardToWatch(w);
                          if (err != null) throw Exception(err);
                        }, done: 'Portapapeles enviado al reloj'),
                        icon: const Icon(Icons.content_paste),
                        label: const Text('Enviar portapapeles'),
                      ),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, this.icon);
  final String label;
  final String value;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: Theme.of(context).textTheme.titleLarge),
                Text(label, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
