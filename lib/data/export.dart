// SPDX-License-Identifier: AGPL-3.0-or-later

import '../domain/models.dart';

/// CSV of minute samples, ready for Excel or Google Sheets.
String samplesToCsv(List<ActivitySample> samples) {
  final b = StringBuffer('fecha_hora,pasos,ritmo_cardiaco,spo2,estres,calorias\n');
  for (final s in samples) {
    b.writeln(
      [
        s.time.toIso8601String(),
        s.steps,
        s.heartRate ?? '',
        s.spo2 ?? '',
        s.stress ?? '',
        s.calories.toStringAsFixed(2),
      ].join(','),
    );
  }
  return b.toString();
}

String sleepToCsv(List<SleepSegment> sleep) {
  final b = StringBuffer('inicio,fin,etapa,minutos\n');
  for (final s in sleep) {
    b.writeln('${s.start.toIso8601String()},${s.end.toIso8601String()},${s.stage.name},${s.duration.inMinutes}');
  }
  return b.toString();
}

String _xml(String s) =>
    s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;');

/// GPX 1.1 track for a workout, readable by Strava, Komoot, Google Earth, etc.
String workoutToGpx(Workout w) {
  final b = StringBuffer()
    ..writeln('<?xml version="1.0" encoding="UTF-8"?>')
    ..writeln('<gpx version="1.1" creator="Zinarix Watch" xmlns="http://www.topografix.com/GPX/1/1">')
    ..writeln('  <metadata><name>${_xml(w.type)}</name><time>${w.start.toUtc().toIso8601String()}</time></metadata>')
    ..writeln('  <trk><name>${_xml(w.type)}</name><trkseg>');
  for (final p in w.track) {
    b.write('    <trkpt lat="${p.lat.toStringAsFixed(7)}" lon="${p.lon.toStringAsFixed(7)}">');
    if (p.altitude != null) b.write('<ele>${p.altitude!.toStringAsFixed(1)}</ele>');
    b.writeln('<time>${p.time.toUtc().toIso8601String()}</time></trkpt>');
  }
  b
    ..writeln('  </trkseg></trk>')
    ..writeln('</gpx>');
  return b.toString();
}
