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
  Future<List<WatchReminder>>? _reminders;

  void _load() {
    final w = context.session.watch;
    if (w == null || !context.session.state.ready) return;
    _alarms = w.alarms();
    _reminders = w.reminders();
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

  Future<void> _editReminder(WatchReminder? r) async {
    final w = context.session.watch!;
    final result = await showDialog<WatchReminder>(
      context: context,
      builder: (_) => _ReminderDialog(reminder: r),
    );
    if (result == null || !mounted) return;
    await runWithFeedback(context, () => w.saveReminder(result), done: 'Recordatorio guardado en el reloj');
    setState(_load);
  }

  @override
  Widget build(BuildContext context) {
    final session = context.session;
    if (!session.state.ready) {
      return const PageBody(title: 'Alarmas y recordatorios', children: [NeedsWatch()]);
    }
    final w = session.watch!;
    return PageBody(
      title: 'Alarmas y recordatorios',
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
          title: 'Recordatorios',
          subtitle: 'El reloj los muestra a su hora aunque el teléfono esté lejos.',
          children: [
            FutureBuilder<List<WatchReminder>>(
              future: _reminders,
              builder: (context, snap) {
                if (snap.hasError) {
                  return ListTile(title: Text('No pude leer los recordatorios: ${snap.error}'));
                }
                if (!snap.hasData) return const LinearProgressIndicator();
                final list = [...snap.data!]..sort((a, b) => a.when.compareTo(b.when));
                return Column(
                  children: [
                    for (final r in list)
                      ListTile(
                        leading: Text(_hhmm(r.when), style: Theme.of(context).textTheme.titleLarge),
                        title: Text(r.title.isEmpty ? 'Sin título' : r.title),
                        subtitle: Text(reminderRepeatText(r)),
                        onTap: () => _editReminder(r),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Borrar',
                          onPressed: () async {
                            await runWithFeedback(context, () => w.deleteReminder(r.id), done: 'Recordatorio borrado');
                            setState(_load);
                          },
                        ),
                      ),
                    if (list.length < 10)
                      ListTile(
                        leading: const Icon(Icons.add),
                        title: const Text('Nuevo recordatorio'),
                        onTap: () => _editReminder(null),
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

String _hhmm(DateTime t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

const _weekdays = ['lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado', 'domingo'];
const _months = ['ene', 'feb', 'mar', 'abr', 'may', 'jun', 'jul', 'ago', 'sep', 'oct', 'nov', 'dic'];

String _date(DateTime t) => '${t.day} ${_months[t.month - 1]} ${t.year}';

String reminderRepeatText(WatchReminder r) => switch (r.repeat) {
  ReminderRepeat.once => _date(r.when),
  ReminderRepeat.daily => 'Todos los días',
  ReminderRepeat.weekly => 'Cada ${_weekdays[r.when.weekday - 1]}',
  ReminderRepeat.monthly => 'El día ${r.when.day} de cada mes',
  ReminderRepeat.yearly => 'Cada ${r.when.day} ${_months[r.when.month - 1]}',
};

class _ReminderDialog extends StatefulWidget {
  const _ReminderDialog({this.reminder});
  final WatchReminder? reminder;
  @override
  State<_ReminderDialog> createState() => _ReminderDialogState();
}

class _ReminderDialogState extends State<_ReminderDialog> {
  late final _title = TextEditingController(text: widget.reminder?.title ?? '');
  late DateTime _when = widget.reminder?.when ?? _nextHour();
  late ReminderRepeat _repeat = widget.reminder?.repeat ?? ReminderRepeat.once;

  static DateTime _nextHour() {
    final n = DateTime.now().add(const Duration(hours: 1));
    return DateTime(n.year, n.month, n.day, n.hour);
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final preview = WatchReminder(id: 0, title: '', when: _when, repeat: _repeat);
    return AlertDialog(
      title: Text(widget.reminder == null ? 'Nuevo recordatorio' : 'Editar recordatorio'),
      content: SizedBox(
        width: 380,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _title,
              autofocus: widget.reminder == null,
              maxLength: 40,
              decoration: const InputDecoration(labelText: 'Qué te recuerdo'),
              onChanged: (_) => setState(() {}),
            ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final d = await showDatePicker(
                        context: context,
                        initialDate: _when,
                        firstDate: DateTime.now().subtract(const Duration(days: 1)),
                        lastDate: DateTime.now().add(const Duration(days: 3650)),
                      );
                      if (d != null) setState(() => _when = DateTime(d.year, d.month, d.day, _when.hour, _when.minute));
                    },
                    child: Text(_date(_when)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final t = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_when));
                      if (t == null) return;
                      setState(() => _when = DateTime(_when.year, _when.month, _when.day, t.hour, t.minute));
                    },
                    child: Text(_hhmm(_when)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<ReminderRepeat>(
              initialValue: _repeat,
              decoration: const InputDecoration(labelText: 'Repetir'),
              items: const [
                DropdownMenuItem(value: ReminderRepeat.once, child: Text('Una vez')),
                DropdownMenuItem(value: ReminderRepeat.daily, child: Text('Todos los días')),
                DropdownMenuItem(value: ReminderRepeat.weekly, child: Text('Cada semana')),
                DropdownMenuItem(value: ReminderRepeat.monthly, child: Text('Cada mes')),
                DropdownMenuItem(value: ReminderRepeat.yearly, child: Text('Cada año')),
              ],
              onChanged: (v) => setState(() => _repeat = v ?? _repeat),
            ),
            const SizedBox(height: 8),
            Text('${reminderRepeatText(preview)}, a las ${_hhmm(_when)}', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(
          onPressed: _title.text.trim().isEmpty
              ? null
              : () => Navigator.pop(
                  context,
                  WatchReminder(id: widget.reminder?.id ?? 0, title: _title.text.trim(), when: _when, repeat: _repeat),
                ),
          child: const Text('Guardar'),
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
