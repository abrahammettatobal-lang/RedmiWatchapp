// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiWeatherService.java, XiaomiWeatherConditions.java), AGPL-3.0-or-later.

import '../../domain/models.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/gen/xiaomi/wear_weather.pb.dart';
import '../protocol/xiaomi_link.dart';
import 'base.dart';

class WeatherService extends WatchService {
  WeatherService(super.link, super.events);

  static const cmdSetCurrent = 0;
  static const cmdDailyForecast = 1;
  static const cmdHourlyForecast = 2;
  static const cmdRequestConditions = 3;
  static const cmdAddLocation = 7;
  static const cmdSetPrefs = 10;

  @override
  int get commandType => CommandType.weather;

  // Xiaomi condition codes (XiaomiWeatherConditions.java)
  static const xClear = 0, xCloudy = 1, xOvercast = 2, xShower = 3, xThunderstorm = 4, xLightRain = 7;
  static const xModerateRain = 8, xHeavyRain = 9, xLightSnow = 14, xModerateSnow = 15, xMist = 18;

  static int conditionCode(WeatherCondition c) => switch (c) {
    WeatherCondition.clear => xClear,
    WeatherCondition.partlyCloudy => xCloudy,
    WeatherCondition.cloudy => xOvercast,
    WeatherCondition.fog => xMist,
    WeatherCondition.drizzle => xLightRain,
    WeatherCondition.rain => xModerateRain,
    WeatherCondition.snow => xModerateSnow,
    WeatherCondition.storm => xThunderstorm,
    WeatherCondition.unknown => xCloudy,
  };

  /// Beaufort number from km/h, as the watch shows wind in Beaufort.
  static int beaufort(double kmh) {
    const limits = [1, 6, 12, 20, 29, 39, 50, 62, 75, 89, 103, 118];
    for (var i = 0; i < limits.length; i++) {
      if (kmh < limits[i]) return i;
    }
    return 12;
  }

  /// Stable short key for a place name (the watch wants an "accu:" code).
  static String locationKey(String name) {
    var h = 0;
    for (final u in name.codeUnits) {
      h = (31 * h + u) & 0x7fffffff;
    }
    return 'accu:${h % 1000000}';
  }

  static WeatherUnitValue _uv(int v, String unit) => WeatherUnitValue(unit: unit, value: v);

  static WeatherMetadata metadata(WeatherReport r) => WeatherMetadata(
    publicationTimestamp: isoWithColonOffset(r.updated),
    cityName: '',
    locationName: r.location,
    locationKey: locationKey(r.location),
    isCurrentLocation: true,
  );

  static List<Command> buildCommands(WeatherReport r) {
    final current = Command(
      type: CommandType.weather,
      subtype: cmdSetCurrent,
      weather: Weather(
        current: WeatherCurrent(
          metadata: metadata(r),
          weatherCondition: conditionCode(r.condition),
          temperature: _uv(r.temperatureC.round(), '℃'),
          humidity: _uv(r.humidity, '%'),
          wind: _uv(beaufort(r.windKmh), '0'),
          uv: _uv(r.uvIndex, ''),
          aqi: _uv(0, 'Unknown'),
          warning: WeatherWarnings(),
          pressure: 0,
        ),
      ),
    );
    final entries = ForecastEntries();
    for (final d in r.daily.take(7)) {
      final code = conditionCode(d.condition);
      entries.entry.add(
        ForecastEntry(
          aqi: _uv(0, 'Unknown'),
          temperatureRange: WeatherRange(from: d.maxC.round(), to: d.minC.round()),
          conditionRange: WeatherRange(from: code, to: code),
          temperatureSymbol: '℃',
          sunriseSunset: WeatherSunriseSunset(sunrise: '', sunset: ''),
        ),
      );
    }
    final daily = Command(
      type: CommandType.weather,
      subtype: cmdDailyForecast,
      weather: Weather(
        forecast: WeatherForecast(metadata: metadata(r), entries: entries),
      ),
    );
    final location = Command(
      type: CommandType.weather,
      subtype: cmdAddLocation,
      weather: Weather(
        location: WeatherLocation(code: locationKey(r.location), name: r.location),
      ),
    );
    return [location, current, daily];
  }

  void sendReport(WeatherReport r) {
    for (final c in buildCommands(r)) {
      link.sendCommand(c);
    }
  }

  void setCelsius(bool celsius) =>
      send(cmdSetPrefs, (c) => c.weather = Weather(prefs: WeatherPrefs(temperatureScale: celsius ? 1 : 2)));

  @override
  void handle(Command cmd) {
    if (cmd.subtype == cmdRequestConditions) emit(const WeatherRequested());
  }
}
