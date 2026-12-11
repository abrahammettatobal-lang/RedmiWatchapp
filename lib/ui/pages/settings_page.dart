// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';

import '../../app/brand.dart';
import '../../domain/models.dart';
import '../update_ui.dart';
import '../widgets.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  Future<WatchSettings>? _settings;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final s = context.session;
    if (_settings == null && s.state.ready) _settings = s.watch!.settings();
  }

  Future<void> _update(WatchSettings change) async {
    final s = context.session;
    await runWithFeedback(context, () => s.watch!.updateSettings(change), done: 'Ajuste guardado en el reloj');
    setState(() => _settings = s.watch!.settings());
  }

  @override
  Widget build(BuildContext context) {
    final s = context.session;
    final st = s.state;
    return PageBody(
      title: 'Ajustes',
      children: [
        Section(
          title: 'Reloj',
          children: [
            ListTile(
              leading: const Icon(Icons.watch),
              title: Text(st.simulator ? 'Reloj simulado' : (st.saved?.name ?? 'Sin reloj')),
              subtitle: Text(
                [
                  if (st.info != null) 'Firmware ${st.info!.firmware}',
                  if (st.battery != null)
                    'Batería ${st.battery!.percent} %${st.battery!.charging ? ' (cargando)' : ''}',
                ].join(' · '),
              ),
            ),
            if (!st.ready) const NeedsWatch(),
            if (st.ready)
              FutureBuilder<WatchSettings>(
                future: _settings,
                builder: (context, snap) {
                  if (snap.hasError) {
                    return ListTile(title: Text('No pude leer los ajustes: ${snap.error}'));
                  }
                  if (!snap.hasData) return const LinearProgressIndicator();
                  final w = snap.data!;
                  return Column(
                    children: [
                      SwitchListTile(
                        title: const Text('Formato de 24 horas'),
                        value: w.use24h ?? true,
                        onChanged: (v) => _update(WatchSettings(use24h: v)),
                      ),
                      ListTile(
                        title: const Text('Idioma del reloj'),
                        trailing: DropdownButton<String>(
                          value: const ['es_ES', 'en_US'].contains(w.language) ? w.language : null,
                          hint: Text(w.language ?? '–'),
                          items: const [
                            DropdownMenuItem(value: 'es_ES', child: Text('Español')),
                            DropdownMenuItem(value: 'en_US', child: Text('English')),
                          ],
                          onChanged: (v) => v == null ? null : _update(WatchSettings(language: v)),
                        ),
                      ),
                      SwitchListTile(
                        title: const Text('Medir ritmo cardiaco todo el día'),
                        value: w.heartRateMonitoring ?? false,
                        onChanged: (v) => _update(WatchSettings(heartRateMonitoring: v)),
                      ),
                      ListTile(
                        title: const Text('Cada cuánto medir'),
                        enabled: w.heartRateMonitoring ?? false,
                        trailing: DropdownButton<int>(
                          value: const [1, 10, 30].contains(w.heartRateIntervalMin) ? w.heartRateIntervalMin : null,
                          hint: const Text('–'),
                          items: const [
                            DropdownMenuItem(value: 1, child: Text('1 min')),
                            DropdownMenuItem(value: 10, child: Text('10 min')),
                            DropdownMenuItem(value: 30, child: Text('30 min')),
                          ],
                          onChanged: (w.heartRateMonitoring ?? false)
                              ? (v) => v == null ? null : _update(WatchSettings(heartRateIntervalMin: v))
                              : null,
                        ),
                      ),
                      SwitchListTile(
                        title: const Text('Medir oxígeno en sangre todo el día'),
                        value: w.spo2Monitoring ?? false,
                        onChanged: (v) => _update(WatchSettings(spo2Monitoring: v)),
                      ),
                      SwitchListTile(
                        title: const Text('Medir estrés todo el día'),
                        value: w.stressMonitoring ?? false,
                        onChanged: (v) => _update(WatchSettings(stressMonitoring: v)),
                      ),
                    ],
                  );
                },
              ),
          ],
        ),
        Section(
          title: 'Conexión',
          children: [
            if (!st.ready && st.paired)
              ListTile(
                leading: const Icon(Icons.bluetooth_searching),
                title: const Text('Conectar ahora'),
                onTap: s.connect,
              ),
            if (st.ready)
              ListTile(
                leading: const Icon(Icons.bluetooth_disabled),
                title: const Text('Desconectar'),
                onTap: s.disconnect,
              ),
            if (s.isPanel)
              ListTile(
                leading: const Icon(Icons.smartphone),
                title: Text('Teléfono: ${s.prefs.hubName ?? 'sin nombre'}'),
                subtitle: Text('${s.prefs.hubHost ?? '?'}:${s.prefs.hubPort}'),
              ),
            if (s.isPanel && s.remote != null)
              ListTile(
                leading: const Icon(Icons.sync),
                title: const Text('Pedir al teléfono que reconecte el reloj'),
                onTap: () =>
                    runWithFeedback(context, s.remote!.reconnectWatch, done: 'Le pedí al teléfono que reconecte'),
              ),
            ListTile(
              leading: const Icon(Icons.link_off, color: Colors.red),
              title: Text(s.isPanel ? 'Desemparejar este teléfono' : 'Olvidar este reloj'),
              subtitle: Text(
                s.isPanel
                    ? 'Esta PC deja de controlar el reloj. Para volver, empareja otra vez con un código nuevo.'
                    : 'Borra la clave guardada. Para volver a conectarlo necesitas la clave otra vez.',
              ),
              onTap: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (c) => AlertDialog(
                    title: Text(s.isPanel ? '¿Desemparejar el teléfono?' : '¿Olvidar el reloj?'),
                    content: Text(
                      s.isPanel
                          ? 'La llave de esta PC se borra. En el teléfono puedes quitarla también desde "Panel de PC".'
                          : 'La clave de autenticación se borra de este teléfono. Tus datos de salud se quedan.',
                    ),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
                      FilledButton(
                        onPressed: () => Navigator.pop(c, true),
                        child: Text(s.isPanel ? 'Desemparejar' : 'Olvidar'),
                      ),
                    ],
                  ),
                );
                if (ok == true) await s.forget();
              },
            ),
          ],
        ),
        if (updatesSupported)
          Section(
            title: 'Actualizaciones',
            children: [
              ListTile(
                leading: const Icon(Icons.system_update),
                title: const Text('Buscar actualización'),
                subtitle: const Text('Tienes la versión $appVersion. Las nuevas salen de GitHub.'),
                onTap: () => checkForUpdates(context, s.prefs),
              ),
              SwitchListTile(
                secondary: const Icon(Icons.update),
                title: const Text('Avisarme al abrir la app'),
                value: s.prefs.autoUpdateCheck,
                onChanged: (v) => setState(() => s.prefs.autoUpdateCheck = v),
              ),
            ],
          ),
        Section(
          title: 'Acerca de',
          children: [
            ListTile(
              leading: const BrandMark(size: 32),
              title: const Text('$appName $appVersion'),
              subtitle: const Text('Software libre bajo la licencia GNU AGPL 3.0 o posterior.'),
              onTap: () => showLicensePage(
                context: context,
                applicationName: appName,
                applicationVersion: appVersion,
                applicationLegalese: _credits,
              ),
            ),
            const ListTile(
              leading: Icon(Icons.favorite_outline),
              title: Text('Basado en Gadgetbridge'),
              subtitle: Text(_credits),
            ),
          ],
        ),
      ],
    );
  }
}

const _credits =
    'El protocolo de los relojes Xiaomi viene del proyecto Gadgetbridge '
    '(https://codeberg.org/Freeyourgadget/Gadgetbridge), también bajo AGPL 3.0. '
    'Gracias a sus colaboradores. Esta app no tiene relación con Xiaomi.';
