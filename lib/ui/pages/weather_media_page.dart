// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../platform/channels.dart';
import '../../services/weather/open_meteo.dart';
import '../widgets.dart';

class WeatherMediaPage extends StatefulWidget {
  const WeatherMediaPage({super.key});
  @override
  State<WeatherMediaPage> createState() => _WeatherMediaPageState();
}

class _WeatherMediaPageState extends State<WeatherMediaPage> {
  final _query = TextEditingController();
  List<GeoPlace> _results = const [];
  bool _searching = false;
  String? _error;
  Future<WeatherReport>? _preview;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final s = context.session;
    final place = s.prefs.weatherPlace;
    if (_preview == null && place != null) {
      _preview = s.weatherClient.forecast(place);
    }
  }

  Future<void> _search() async {
    final q = _query.text.trim();
    if (q.isEmpty) return;
    setState(() {
      _searching = true;
      _error = null;
    });
    try {
      final r = await context.session.weatherClient.searchPlace(q);
      setState(() => _results = r);
      if (r.isEmpty) setState(() => _error = 'No encontré "$q".');
    } catch (e) {
      setState(() => _error = 'No pude buscar: $e');
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  void _choose(GeoPlace p) {
    final s = context.session;
    setState(() {
      s.prefs.weatherPlace = p;
      _results = const [];
      _query.clear();
      _preview = s.weatherClient.forecast(p);
    });
    s.restartWeather();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.session;
    final place = s.prefs.weatherPlace;
    return PageBody(
      title: 'Clima y música',
      children: [
        Section(
          title: 'Clima en el reloj',
          subtitle: 'El pronóstico viene de Open-Meteo, que es gratis y no pide cuenta.',
          children: [
            ListTile(
              leading: const Icon(Icons.place),
              title: Text(place?.label ?? 'Sin ciudad elegida'),
              trailing: place == null
                  ? null
                  : TextButton(
                      onPressed: s.state.ready
                          ? () => runWithFeedback(context, s.sendWeather, done: 'Clima enviado')
                          : null,
                      child: const Text('Enviar ahora'),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _query,
                decoration: InputDecoration(
                  labelText: 'Buscar ciudad',
                  suffixIcon: _searching
                      ? const Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator(strokeWidth: 2))
                      : IconButton(icon: const Icon(Icons.search), onPressed: _search),
                ),
                onSubmitted: (_) => _search(),
              ),
            ),
            if (_error != null) ListTile(title: Text(_error!)),
            for (final p in _results)
              ListTile(
                leading: const Icon(Icons.location_city),
                title: Text(p.label),
                subtitle: Text('${p.lat.toStringAsFixed(2)}, ${p.lon.toStringAsFixed(2)}'),
                onTap: () => _choose(p),
              ),
            ListTile(
              title: const Text('Actualizar cada'),
              trailing: DropdownButton<int>(
                value: const [30, 60, 120, 180].contains(s.prefs.weatherIntervalMin) ? s.prefs.weatherIntervalMin : 60,
                items: const [
                  DropdownMenuItem(value: 30, child: Text('30 min')),
                  DropdownMenuItem(value: 60, child: Text('1 hora')),
                  DropdownMenuItem(value: 120, child: Text('2 horas')),
                  DropdownMenuItem(value: 180, child: Text('3 horas')),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => s.prefs.weatherIntervalMin = v);
                  s.restartWeather();
                },
              ),
            ),
            if (_preview != null)
              FutureBuilder<WeatherReport>(
                future: _preview,
                builder: (context, snap) {
                  if (snap.hasError) {
                    return ListTile(title: Text('No pude leer el pronóstico: ${snap.error}'));
                  }
                  if (!snap.hasData) return const LinearProgressIndicator();
                  final r = snap.data!;
                  return ListTile(
                    leading: const Icon(Icons.wb_sunny_outlined),
                    title: Text('${r.temperatureC.round()} °C, ${conditionLabelEs(r.condition)}'),
                    subtitle: Text(
                      'Sensación ${r.feelsLikeC.round()} °C · humedad ${r.humidity} % · viento ${r.windKmh.round()} km/h · UV ${r.uvIndex}',
                    ),
                  );
                },
              ),
          ],
        ),
        Section(
          title: 'Música',
          subtitle: MediaChannel.supported
              ? 'El reloj muestra lo que suena y lo controla: pausa, siguiente, anterior y volumen.'
              : 'El control de música necesita Windows o Android.',
          children: [
            SwitchListTile(
              title: const Text('Mostrar y controlar la música'),
              subtitle: const Text('Se aplica la próxima vez que se conecte el reloj.'),
              value: s.prefs.syncMedia,
              onChanged: MediaChannel.supported ? (v) => setState(() => s.prefs.syncMedia = v) : null,
            ),
            SwitchListTile(
              title: const Text('Modo presentador'),
              subtitle: const Text('Los botones de música del reloj cambian diapositivas en la computadora.'),
              value: s.prefs.presenterMode,
              onChanged: (v) => setState(() => s.prefs.presenterMode = v),
            ),
          ],
        ),
      ],
    );
  }
}
