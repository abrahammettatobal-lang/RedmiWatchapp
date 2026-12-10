// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/ics.dart';
import '../../domain/models.dart';
import '../widgets.dart';

class CalendarContactsPage extends StatefulWidget {
  const CalendarContactsPage({super.key});
  @override
  State<CalendarContactsPage> createState() => _CalendarContactsPageState();
}

class _CalendarContactsPageState extends State<CalendarContactsPage> {
  List<CalendarEntry> _events = const [];
  String? _icsName;

  Future<void> _importIcs() async {
    final f = await pickOneFile(extensions: ['ics'], title: 'Calendario exportado (.ics)');
    if (f == null) return;
    final now = DateTime.now();
    final events = parseIcs(
      utf8.decode(f.bytes, allowMalformed: true),
      from: DateUtils.dateOnly(now),
      to: now.add(const Duration(days: 14)),
    );
    setState(() {
      _events = events.take(50).toList();
      _icsName = f.name;
    });
  }

  Future<void> _saveContacts(List<WatchContact> list) async {
    final s = context.session;
    setState(() => s.prefs.contactsJson = encodeContacts(list));
    if (s.state.ready) {
      await runWithFeedback(context, () => s.watch!.setContacts(list), done: 'Contactos enviados al reloj');
    }
  }

  Future<WatchContact?> _editContact([WatchContact? c]) {
    final name = TextEditingController(text: c?.name);
    final number = TextEditingController(text: c?.number);
    return showDialog<WatchContact>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(c == null ? 'Nuevo contacto' : 'Editar contacto'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Nombre'),
              autofocus: true,
            ),
            TextField(
              controller: number,
              decoration: const InputDecoration(labelText: 'Teléfono'),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          FilledButton(
            onPressed: () {
              if (name.text.trim().isEmpty || number.text.trim().isEmpty) {
                return;
              }
              Navigator.pop(context, WatchContact(name.text.trim(), number.text.trim()));
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.session;
    final contacts = s.loadContacts();
    final fmt = DateFormat('EEE d MMM, HH:mm', 'es');
    return PageBody(
      title: 'Agenda y contactos',
      children: [
        Section(
          title: 'Contactos favoritos',
          subtitle: 'El reloj guarda hasta 10 para llamar o reconocer llamadas.',
          children: [
            for (final (i, c) in contacts.indexed)
              ListTile(
                leading: CircleAvatar(child: Text(c.name.characters.first.toUpperCase())),
                title: Text(c.name),
                subtitle: Text(c.number),
                onTap: () async {
                  final edited = await _editContact(c);
                  if (edited != null) {
                    await _saveContacts([...contacts]..[i] = edited);
                  }
                },
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _saveContacts([...contacts]..removeAt(i)),
                ),
              ),
            if (contacts.length < 10)
              ListTile(
                leading: const Icon(Icons.person_add),
                title: const Text('Agregar contacto'),
                onTap: () async {
                  final c = await _editContact();
                  if (c != null) await _saveContacts([...contacts, c]);
                },
              ),
          ],
        ),
        Section(
          title: 'Agenda en el reloj',
          subtitle:
              'Exporta tu calendario como .ics (Google Calendar, Outlook o Apple) y mando al reloj '
              'los eventos de las próximas dos semanas. Los eventos que se repiten solo salen en su primera fecha.',
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: _importIcs,
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Abrir .ics'),
                  ),
                  FilledButton.icon(
                    onPressed: _events.isEmpty || !s.state.ready
                        ? null
                        : () => runWithFeedback(
                            context,
                            () => s.watch!.setCalendar(_events),
                            done: '${_events.length} eventos enviados',
                          ),
                    icon: const Icon(Icons.send),
                    label: const Text('Enviar al reloj'),
                  ),
                ],
              ),
            ),
            if (_icsName != null) ListTile(dense: true, title: Text('$_icsName: ${_events.length} eventos próximos')),
            for (final e in _events.take(15))
              ListTile(
                leading: Icon(e.allDay ? Icons.event_available : Icons.event),
                title: Text(e.title),
                subtitle: Text(
                  [
                    e.allDay ? DateFormat('EEE d MMM', 'es').format(e.start) : fmt.format(e.start),
                    if (e.location.isNotEmpty) e.location,
                  ].join(' · '),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
