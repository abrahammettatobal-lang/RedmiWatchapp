// SPDX-License-Identifier: AGPL-3.0-or-later

import '../domain/models.dart';

/// Minimal iCalendar (.ics) reader: enough to take events from an export of
/// Google Calendar, Outlook or Apple Calendar and show them on the watch.
/// Recurring events (RRULE) are not expanded; only their first date is used.
List<CalendarEntry> parseIcs(String text, {DateTime? from, DateTime? to}) {
  // Unfold continuation lines (RFC 5545 3.1).
  final lines = text.replaceAll('\r\n', '\n').replaceAll(RegExp(r'\n[ \t]'), '').split('\n');
  final out = <CalendarEntry>[];
  Map<String, ({String params, String value})>? ev;
  for (final raw in lines) {
    final line = raw.trimRight();
    if (line == 'BEGIN:VEVENT') {
      ev = {};
    } else if (line == 'END:VEVENT') {
      final e = ev;
      ev = null;
      if (e == null || e['DTSTART'] == null) continue;
      final start = _date(e['DTSTART']!);
      if (start == null) continue;
      final allDay = e['DTSTART']!.params.contains('VALUE=DATE') || e['DTSTART']!.value.length == 8;
      var end = e['DTEND'] == null ? null : _date(e['DTEND']!);
      end ??= allDay ? start.add(const Duration(days: 1)) : start.add(const Duration(hours: 1));
      if (from != null && end.isBefore(from)) continue;
      if (to != null && start.isAfter(to)) continue;
      out.add(
        CalendarEntry(
          e['UID']?.value ?? '${start.millisecondsSinceEpoch}',
          _text(e['SUMMARY']?.value ?? '(sin título)'),
          start,
          end,
          location: _text(e['LOCATION']?.value ?? ''),
          allDay: allDay,
        ),
      );
    } else if (ev != null) {
      final colon = line.indexOf(':');
      if (colon <= 0) continue;
      final head = line.substring(0, colon);
      final semi = head.indexOf(';');
      final name = (semi < 0 ? head : head.substring(0, semi)).toUpperCase();
      ev[name] = (params: semi < 0 ? '' : head.substring(semi + 1).toUpperCase(), value: line.substring(colon + 1));
    }
  }
  out.sort((a, b) => a.start.compareTo(b.start));
  return out;
}

String _text(String v) => v
    .replaceAll(r'\n', ' ')
    .replaceAll(r'\N', ' ')
    .replaceAll(r'\,', ',')
    .replaceAll(r'\;', ';')
    .replaceAll(r'\\', r'\');

DateTime? _date(({String params, String value}) p) {
  final v = p.value.trim();
  final m = RegExp(r'^(\d{4})(\d{2})(\d{2})(?:T(\d{2})(\d{2})(\d{2})(Z)?)?$').firstMatch(v);
  if (m == null) return null;
  final parts = [for (var i = 1; i <= 6; i++) int.tryParse(m.group(i) ?? '') ?? 0];
  if (m.group(7) == 'Z') {
    return DateTime.utc(parts[0], parts[1], parts[2], parts[3], parts[4], parts[5]).toLocal();
  }
  // TZID times and floating times are read as local time.
  return DateTime(parts[0], parts[1], parts[2], parts[3], parts[4], parts[5]);
}
