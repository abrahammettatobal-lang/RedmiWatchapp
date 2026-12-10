// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';

import '../../core/xiaomi_watch.dart';
import '../../domain/models.dart';
import '../widgets.dart';

const _days = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

String repeatText(int mask) {
  if (mask == 0) return 'Una vez';
  if (mask == 0x7f) return 'Todos los días';
  if (mask == 0x1f) return 'Lunes a viernes';
  if (mask == 0x60) return 'Fines de semana';
  return [
    for (var i = 0; i < 7; i++)
      if (mask & (1 << i) != 0) _days[i],
  ].join(' ');
}

class AlarmsPage extends StatefulWidget {
  const AlarmsPage({super.key});
  @override
  State<AlarmsPage> createState() => _AlarmsPageState();
}

class _AlarmsPageState extends State<AlarmsPage> {
  Future<List<Alarm>>? _alarms;
  Future<List<WorldClock>>? _clocks;

  void _load() {
    final w = context.session.watch;
    if (w == null || !context.session.state.ready) return;
    _alarms = w.alarms();
    _clocks = w.worldClocks();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_alarms == null) _load();
  }

  Future<void> _edit(Alarm? a) async {
    final w = context.session.watch!;
    final result = await showDialog<Alarm>(
      context: context,
      builder: (_) => _AlarmDialog(alarm: a),
    );
    if (result == null || !mounted) return;
    await runWithFeedback(context, () => w.saveAlarm(result), done: 'Alarma guardada');
    setState(_load);
  }

  @override
  Widget build(BuildContext context) {
    final session = context.session;
    if (!session.state.ready) {
      return const PageBody(title: 'Alarmas', children: [NeedsWatch()]);
    }
    final w = session.watch!;
    return PageBody(
      title: 'Alarmas',
      actions: [IconButton(onPressed: () => setState(_load), icon: const Icon(Icons.refresh))],
      children: [
        Section(
          title: 'Alarmas del reloj',
          subtitle: 'Hasta 10.',
          children: [
            FutureBuilder<List<Alarm>>(
              future: _alarms,
              builder: (context, snap) {
                if (snap.hasError) {
                  return ListTile(title: Text('No pude leer las alarmas: ${snap.error}'));
                }
                if (!snap.hasData) return const LinearProgressIndicator();
                final list = snap.data!;
                return Column(
                  children: [
                    for (final a in list)
                      ListTile(
                        leading: Text(
                          '${a.hour.toString().padLeft(2, '0')}:${a.minute.toString().padLeft(2, '0')}',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        title: Text(repeatText(a.repeatMask)),
                        subtitle: a.smart ? const Text('Inteligente: te despierta en sueño ligero') : null,
                        onTap: () => _edit(a),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Switch(
                              value: a.enabled,
                              onChanged: (v) async {
                                await runWithFeedback(context, () => w.saveAlarm(a.copyWith(enabled: v)));
                                setState(_load);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () async {
                                await runWithFeedback(context, () => w.deleteAlarm(a.id), done: 'Alarma borrada');
                                setState(_load);
                              },
                            ),
                          ],
                        ),
                      ),
                    if (list.length < 10)
                      ListTile(
                        leading: const Icon(Icons.add),
                        title: const Text('Nueva alarma'),
                        onTap: () => _edit(null),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
        Section(
          title: 'Relojes mundiales',
          subtitle:
              'Xiaomi usa sus propios códigos de ciudad y por ahora solo se conocen '
              '${XiaomiWatch.supportedWorldClockZones.length}: Lisboa y Sídney.',
          children: [
            FutureBuilder<List<WorldClock>>(
              future: _clocks,
              builder: (context, snap) {
                final list = snap.data ?? const <WorldClock>[];
                return Column(
                  children: [
                    for (final zone in XiaomiWatch.supportedWorldClockZones)
                      CheckboxListTile(
                        title: Text(zone == 'Europe/Lisbon' ? 'Lisboa' : 'Sídney'),
                        value: list.any((c) => c.timeZone == zone),
                        onChanged: (v) async {
                          final next = [
                            ...list.where((c) => c.timeZone != zone),
                            if (v == true) WorldClock(zone, zone == 'Europe/Lisbon' ? 'Lisboa' : 'Sídney', zone),
                          ];
                          await runWithFeedback(context, () => w.setWorldClocks(next));
                          setState(_load);
                        },
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _AlarmDialog extends StatefulWidget {
  const _AlarmDialog({this.alarm});
  final Alarm? alarm;
  @override
  State<_AlarmDialog> createState() => _AlarmDialogState();
}

class _AlarmDialogState extends State<_AlarmDialog> {
  late TimeOfDay _time = TimeOfDay(hour: widget.alarm?.hour ?? 7, minute: widget.alarm?.minute ?? 0);
  late int _mask = widget.alarm?.repeatMask ?? 0x1f;
  late bool _smart = widget.alarm?.smart ?? false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.alarm == null ? 'Nueva alarma' : 'Editar alarma'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextButton(
            onPressed: () async {
              final t = await showTimePicker(context: context, initialTime: _time);
              if (t != null) setState(() => _time = t);
            },
            child: Text(_time.format(context), style: Theme.of(context).textTheme.displaySmall),
          ),
          Wrap(
            spacing: 4,
            children: [
              for (var i = 0; i < 7; i++)
                FilterChip(
                  label: Text(_days[i]),
                  selected: _mask & (1 << i) != 0,
                  onSelected: (v) => setState(() => _mask = v ? _mask | (1 << i) : _mask & ~(1 << i)),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(repeatText(_mask)),
          SwitchListTile(
            title: const Text('Alarma inteligente'),
            value: _smart,
            onChanged: (v) => setState(() => _smart = v),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            Alarm(
              id: widget.alarm?.id ?? 0,
              hour: _time.hour,
              minute: _time.minute,
              enabled: true,
              smart: _smart,
              repeatMask: _mask,
              label: widget.alarm?.label ?? '',
            ),
          ),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
