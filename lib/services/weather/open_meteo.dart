// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/models.dart';

class GeoPlace {
  final String name;
  final String country;
  final double lat;
  final double lon;
  final String timeZone;
  const GeoPlace(this.name, this.country, this.lat, this.lon, this.timeZone);
  String get label => country.isEmpty ? name : '$name, $country';

  Map<String, Object> toJson() => {'name': name, 'country': country, 'lat': lat, 'lon': lon, 'tz': timeZone};
  factory GeoPlace.fromJson(Map<String, Object?> j) => GeoPlace(
    j['name']! as String,
    (j['country'] as String?) ?? '',
    (j['lat']! as num).toDouble(),
    (j['lon']! as num).toDouble(),
    (j['tz'] as String?) ?? 'auto',
  );
}

/// Weather from Open-Meteo (free, no API key).
class OpenMeteoClient {
  OpenMeteoClient({http.Client? client}) : _http = client ?? http.Client();
  final http.Client _http;

  Future<List<GeoPlace>> searchPlace(String query, {String language = 'es'}) async {
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': query,
      'count': '8',
      'language': language,
      'format': 'json',
    });
    final res = await _http.get(uri);
    if (res.statusCode != 200) throw http.ClientException('Geocoding ${res.statusCode}', uri);
    final body = jsonDecode(res.body) as Map<String, Object?>;
    final results = (body['results'] as List<Object?>?) ?? const [];
    return [
      for (final r in results.cast<Map<String, Object?>>())
        GeoPlace(
          r['name']! as String,
          (r['country'] as String?) ?? '',
          (r['latitude']! as num).toDouble(),
          (r['longitude']! as num).toDouble(),
          (r['timezone'] as String?) ?? 'auto',
        ),
    ];
  }

  Future<WeatherReport> forecast(GeoPlace place) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '${place.lat}',
      'longitude': '${place.lon}',
      'current': 'temperature_2m,apparent_temperature,relative_humidity_2m,wind_speed_10m,weather_code,uv_index',
      'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
      'timezone': place.timeZone,
      'forecast_days': '7',
    });
    final res = await _http.get(uri);
    if (res.statusCode != 200) throw http.ClientException('Forecast ${res.statusCode}', uri);
    return parseForecast(jsonDecode(res.body) as Map<String, Object?>, place.label);
  }

  /// Pure parser, unit-tested with a recorded response.
  static WeatherReport parseForecast(Map<String, Object?> j, String location) {
    final c = j['current']! as Map<String, Object?>;
    final d = j['daily']! as Map<String, Object?>;
    final dates = (d['time']! as List<Object?>).cast<String>();
    final codes = (d['weather_code']! as List<Object?>);
    final maxs = (d['temperature_2m_max']! as List<Object?>);
    final mins = (d['temperature_2m_min']! as List<Object?>);
    return WeatherReport(
      location: location,
      updated: DateTime.now(),
      temperatureC: (c['temperature_2m']! as num).toDouble(),
      feelsLikeC: (c['apparent_temperature'] as num? ?? c['temperature_2m']! as num).toDouble(),
      humidity: (c['relative_humidity_2m'] as num? ?? 0).toInt(),
      windKmh: (c['wind_speed_10m'] as num? ?? 0).toDouble(),
      uvIndex: (c['uv_index'] as num? ?? 0).round(),
      condition: conditionFromWmo((c['weather_code'] as num? ?? -1).toInt()),
      daily: [
        for (var i = 0; i < dates.length; i++)
          DailyForecast(
            DateTime.parse(dates[i]),
            (mins[i]! as num).toDouble(),
            (maxs[i]! as num).toDouble(),
            conditionFromWmo((codes[i]! as num).toInt()),
          ),
      ],
    );
  }

  /// WMO weather interpretation codes, as documented by Open-Meteo.
  static WeatherCondition conditionFromWmo(int code) => switch (code) {
    0 => WeatherCondition.clear,
    1 || 2 => WeatherCondition.partlyCloudy,
    3 => WeatherCondition.cloudy,
    45 || 48 => WeatherCondition.fog,
    51 || 53 || 55 || 56 || 57 => WeatherCondition.drizzle,
    61 || 63 || 65 || 66 || 67 || 80 || 81 || 82 => WeatherCondition.rain,
    71 || 73 || 75 || 77 || 85 || 86 => WeatherCondition.snow,
    95 || 96 || 99 => WeatherCondition.storm,
    _ => WeatherCondition.unknown,
  };
}

String conditionLabelEs(WeatherCondition c) => switch (c) {
  WeatherCondition.clear => 'Despejado',
  WeatherCondition.partlyCloudy => 'Parcialmente nublado',
  WeatherCondition.cloudy => 'Nublado',
  WeatherCondition.fog => 'Niebla',
  WeatherCondition.drizzle => 'Llovizna',
  WeatherCondition.rain => 'Lluvia',
  WeatherCondition.snow => 'Nieve',
  WeatherCondition.storm => 'Tormenta',
  WeatherCondition.unknown => 'Sin datos',
};
