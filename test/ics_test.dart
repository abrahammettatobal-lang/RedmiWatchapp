import 'package:flutter_test/flutter_test.dart';
import 'package:metta_watch/data/ics.dart';

void main() {
  test('parses timed, all-day and folded events', () {
    const ics =
        'BEGIN:VCALENDAR\r\n'
        'BEGIN:VEVENT\r\nUID:a1\r\nDTSTART:20261212T150000Z\r\nDTEND:20261212T160000Z\r\n'
        'SUMMARY:Junta con\r\n  equipo\\, revisión\r\nLOCATION:Oficina\r\nEND:VEVENT\r\n'
        'BEGIN:VEVENT\r\nUID:b2\r\nDTSTART;VALUE=DATE:20261214\r\nSUMMARY:Janucá\r\nEND:VEVENT\r\n'
        'BEGIN:VEVENT\r\nUID:c3\r\nDTSTART;TZID=America/Mexico_City:20261213T090000\r\nSUMMARY:Gimnasio\r\nEND:VEVENT\r\n'
        'END:VCALENDAR\r\n';
    final ev = parseIcs(ics);
    expect(ev, hasLength(3));
    expect(ev[0].title, 'Junta con equipo, revisión');
    expect(ev[0].location, 'Oficina');
    expect(ev[0].start, DateTime.utc(2026, 12, 12, 15).toLocal());
    expect(ev[1].title, 'Gimnasio');
    expect(ev[1].end.difference(ev[1].start), const Duration(hours: 1));
    expect(ev[2].allDay, isTrue);
    expect(ev[2].end, DateTime(2026, 12, 15));
  });

  test('filters by range', () {
    const ics =
        'BEGIN:VEVENT\nDTSTART:20200101T100000\nSUMMARY:Viejo\nEND:VEVENT\n'
        'BEGIN:VEVENT\nDTSTART:20261220T100000\nSUMMARY:Nuevo\nEND:VEVENT\n';
    final ev = parseIcs(ics, from: DateTime(2026, 12, 1));
    expect(ev.map((e) => e.title), ['Nuevo']);
  });
}
