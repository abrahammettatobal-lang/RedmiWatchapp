// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';

import '../../app/brand.dart';
import '../../domain/models.dart';
import '../update_ui.dart';
import '../widgets.dart';
import '../../app/session.dart' show isComputer;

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

  static String _clockFixText(int m) {
    if (m == 0) return 'Usa la hora del teléfono. Si el reloj marca otra, toca aquí y dime cuál marca.';
    final h = m.abs() ~/ 60, min = m.abs() % 60;
    final amount = [if (h > 0) '$h h', if (min > 0) '$min min'].join(' ');
    return 'Corregida a mano: $amount ${m < 0 ? 'menos' : 'más'} que el teléfono.';
  }

  /// Asks what time the watch shows and moves the watch's time by the gap.
  Future<void> _fixClock(int current) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      helpText: '¿Qué hora marca tu reloj ahora?',
      confirmText: 'Corregir',
      cancelText: 'Cancelar',
    );
    if (picked == null || !mounted) return;
    final fix = clockCorrectionAfter(
      current: current,
      shownMinuteOfDay: picked.hour * 60 + picked.minute,
      now: DateTime.now(),
    );
    await _update(WatchSettings(clockCorrectionMin: fix));
  }

  List<Widget> _watchSections(WatchSettings w) {
    final hrOn = w.heartRateMonitoring ?? false;
    final adaptive = context.session.prefs.hrAdaptive;
    final sitOn = w.sedentaryReminder ?? false;
    final profile = w.profile ?? const UserProfile();
    return [
      Section(
        title: 'General',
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
            title: const Text('Encender la pantalla con cada aviso'),
            value: w.screenOnNotifications ?? true,
            onChanged: (v) => _update(WatchSettings(screenOnNotifications: v)),
          ),
          ListTile(
            title: const Text('Corregir la hora del reloj'),
            subtitle: Text(_clockFixText(w.clockCorrectionMin ?? 0)),
            trailing: const Icon(Icons.schedule),
            onTap: () => _fixClock(w.clockCorrectionMin ?? 0),
          ),
          if ((w.clockCorrectionMin ?? 0) != 0)
            ListTile(
              title: const Text('Usar otra vez la hora del teléfono'),
              trailing: const Icon(Icons.restore),
              onTap: () => _update(const WatchSettings(clockCorrectionMin: 0)),
            ),
        ],
      ),
      Section(
        title: 'Modo sueño',
        subtitle: 'En ese horario el reloj se queda en silencio para no despertarte.',
        children: [
          SwitchListTile(
            title: const Text('Activarlo a la misma hora cada día'),
            value: w.sleepModeScheduled ?? false,
            onChanged: (v) => _update(WatchSettings(sleepModeScheduled: v)),
          ),
          if (w.sleepModeScheduled ?? false)
            ListTile(
              title: const Text('Horario'),
              trailing: Wrap(
                spacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  TextButton(
                    onPressed: () => _pickTime(w.sleepStartMin ?? 1380, (m) => WatchSettings(sleepStartMin: m)),
                    child: Text(_hhmm(w.sleepStartMin ?? 1380)),
                  ),
                  const Text('a'),
                  TextButton(
                    onPressed: () => _pickTime(w.sleepEndMin ?? 420, (m) => WatchSettings(sleepEndMin: m)),
                    child: Text(_hhmm(w.sleepEndMin ?? 420)),
                  ),
                ],
              ),
            ),
        ],
      ),
      Section(
        title: 'Mediciones',
        subtitle: 'Medir más seguido da datos más finos y gasta más batería.',
        children: [
          SwitchListTile(
            title: const Text('Ritmo cardiaco todo el día'),
            value: hrOn,
            onChanged: (v) async {
              if (!v && adaptive) await context.session.setHeartRateAdaptive(false);
              await _update(WatchSettings(heartRateMonitoring: v));
            },
          ),
          SwitchListTile(
            title: const Text('Según tu actividad'),
            subtitle: const Text(
              'Cada 10 min en reposo y cada minuto cuando te mueves. En un entrenamiento el reloj lo mide seguido.',
            ),
            value: adaptive,
            onChanged: (v) async {
              await context.session.setHeartRateAdaptive(v);
              if (mounted) setState(() => _settings = context.session.watch!.settings());
            },
          ),
          _Choice<int>(
            title: 'Cada cuánto medir',
            enabled: hrOn && !adaptive,
            value: w.heartRateIntervalMin == 0 && hrOn ? 0 : w.heartRateIntervalMin,
            options: const {0: 'Automático', 1: '1 min', 10: '10 min', 30: '30 min'},
            onChanged: (v) => _update(WatchSettings(heartRateMonitoring: true, heartRateIntervalMin: v)),
          ),
          SwitchListTile(
            title: const Text('Usar el ritmo cardiaco para detectar el sueño'),
            subtitle: const Text('Distingue mejor sueño ligero, profundo y REM.'),
            value: w.sleepHeartRate ?? false,
            onChanged: hrOn ? (v) => _update(WatchSettings(sleepHeartRate: v)) : null,
          ),
          SwitchListTile(
            title: const Text('Oxígeno en sangre todo el día'),
            value: w.spo2Monitoring ?? false,
            onChanged: (v) => _update(WatchSettings(spo2Monitoring: v)),
          ),
          SwitchListTile(
            title: const Text('Estrés todo el día'),
            value: w.stressMonitoring ?? false,
            onChanged: (v) => _update(WatchSettings(stressMonitoring: v)),
          ),
        ],
      ),
      Section(
        title: 'Alertas de salud',
        subtitle: 'El reloj vibra cuando una lectura sale del rango, aunque estés en reposo.',
        children: [
          _Choice<int>(
            title: 'Ritmo cardiaco alto',
            enabled: hrOn,
            value: w.heartRateHighAlert ?? 0,
            options: {0: 'Apagada', for (var b = 100; b <= 150; b += 10) b: 'Más de $b lpm'},
            onChanged: (v) => _update(WatchSettings(heartRateHighAlert: v)),
          ),
          _Choice<int>(
            title: 'Ritmo cardiaco bajo',
            enabled: hrOn,
            value: w.heartRateLowAlert ?? 0,
            options: {0: 'Apagada', for (var b = 40; b <= 50; b += 5) b: 'Menos de $b lpm'},
            onChanged: (v) => _update(WatchSettings(heartRateLowAlert: v)),
          ),
          _Choice<int>(
            title: 'Oxígeno bajo',
            enabled: w.spo2Monitoring ?? false,
            value: w.spo2LowAlert ?? 0,
            options: {0: 'Apagada', for (var p = 80; p <= 90; p += 5) p: 'Menos de $p %'},
            onChanged: (v) => _update(WatchSettings(spo2LowAlert: v)),
          ),
          if (!hrOn || !(w.spo2Monitoring ?? false))
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Text(
                'Cada alerta necesita que su medición de todo el día esté encendida.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
        ],
      ),
      Section(
        title: 'Recordatorios',
        children: [
          SwitchListTile(
            title: const Text('Levantarte cada hora'),
            subtitle: Text(
              sitOn
                  ? 'Si llevas una hora sentado, entre ${_hhmm(w.sedentaryStartMin ?? 480)} y ${_hhmm(w.sedentaryEndMin ?? 1320)}.'
                  : 'Si llevas una hora sentado, el reloj te pide moverte.',
            ),
            value: sitOn,
            onChanged: (v) => _update(WatchSettings(sedentaryReminder: v)),
          ),
          if (sitOn)
            ListTile(
              title: const Text('Horario'),
              trailing: Wrap(
                spacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  TextButton(
                    onPressed: () => _pickTime(w.sedentaryStartMin ?? 480, (m) => WatchSettings(sedentaryStartMin: m)),
                    child: Text(_hhmm(w.sedentaryStartMin ?? 480)),
                  ),
                  const Text('a'),
                  TextButton(
                    onPressed: () => _pickTime(w.sedentaryEndMin ?? 1320, (m) => WatchSettings(sedentaryEndMin: m)),
                    child: Text(_hhmm(w.sedentaryEndMin ?? 1320)),
                  ),
                ],
              ),
            ),
          SwitchListTile(
            title: const Text('Respirar cuando el estrés sube'),
            value: w.relaxReminder ?? false,
            onChanged: (w.stressMonitoring ?? false) ? (v) => _update(WatchSettings(relaxReminder: v)) : null,
          ),
          SwitchListTile(
            title: const Text('Avisarme al cumplir una meta'),
            value: w.goalNotification ?? false,
            onChanged: (v) => _update(WatchSettings(goalNotification: v)),
          ),
        ],
      ),
      Section(
        title: 'Perfil y metas',
        subtitle: w.profile == null
            ? 'El reloj los usa para calcular calorías, distancia y tu ritmo cardiaco máximo. Todavía no los has llenado.'
            : 'El reloj los usa para calcular calorías, distancia y tu ritmo cardiaco máximo.',
        children: [
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(
              w.profile == null
                  ? 'Llenar mi perfil'
                  : '${profile.heightCm} cm · ${_kg(profile.weightKg)} kg · nacido en ${profile.birthYear}',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _editProfile(profile),
          ),
          ListTile(
            leading: const Icon(Icons.flag_outlined),
            title: Text(
              '${profile.stepGoal} pasos · ${profile.calorieGoal} kcal · '
              '${profile.standingGoalHours} h de pie · ${profile.movingGoalMin} min de ejercicio',
            ),
            subtitle: const Text('Metas de cada día'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _editProfile(profile),
          ),
        ],
      ),
    ];
  }

  static String _hhmm(int m) => '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';
  static String _kg(double kg) => kg == kg.roundToDouble() ? kg.toInt().toString() : kg.toStringAsFixed(1);

  Future<void> _pickTime(int current, WatchSettings Function(int minutes) change) async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (t != null && mounted) await _update(change(t.hour * 60 + t.minute));
  }

  Future<void> _editProfile(UserProfile current) async {
    final p = await showDialog<UserProfile>(
      context: context,
      builder: (_) => _ProfileDialog(initial: current),
    );
    if (p != null && mounted) await _update(WatchSettings(profile: p));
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
          ],
        ),
        if (st.ready)
          FutureBuilder<WatchSettings>(
            future: _settings,
            builder: (context, snap) {
              if (snap.hasError) {
                return Section(
                  title: 'Ajustes del reloj',
                  children: [ListTile(title: Text('No pude leer los ajustes: ${snap.error}'))],
                );
              }
              if (!snap.hasData) {
                return const Padding(padding: EdgeInsets.only(bottom: 24), child: LinearProgressIndicator());
              }
              return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: _watchSections(snap.data!));
            },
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
            if (isComputer)
              ListTile(
                leading: Icon(s.isPanel ? Icons.bluetooth : Icons.smartphone),
                title: Text(s.isPanel ? 'Conectar el reloj directo a esta PC' : 'Conectar esta PC con mi teléfono'),
                subtitle: Text(
                  s.isPanel
                      ? 'Por Bluetooth, sin el teléfono.'
                      : 'Ahora esta PC habla directo con el reloj. Cámbialo para usarlo a través del teléfono.',
                ),
                onTap: () => switchPcMode(context, direct: s.isPanel),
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
              leading: Icon(Icons.link_off, color: Theme.of(context).colorScheme.error),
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
                title: const Text('Actualizarse sola'),
                subtitle: const Text('Descarga e instala cada versión nueva sin preguntar.'),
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

/// A setting with a few fixed values, shown as a dropdown on the right.
class _Choice<T> extends StatelessWidget {
  const _Choice({
    required this.title,
    required this.value,
    required this.options,
    required this.onChanged,
    this.enabled = true,
  });
  final String title;
  final T? value;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      enabled: enabled,
      trailing: DropdownButton<T>(
        value: options.containsKey(value) ? value : null,
        hint: Text(value == null ? '–' : '$value'),
        items: [for (final e in options.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
        onChanged: enabled ? (v) => v == null ? null : onChanged(v) : null,
      ),
    );
  }
}

class _ProfileDialog extends StatefulWidget {
  const _ProfileDialog({required this.initial});
  final UserProfile initial;
  @override
  State<_ProfileDialog> createState() => _ProfileDialogState();
}

class _ProfileDialogState extends State<_ProfileDialog> {
  final _form = GlobalKey<FormState>();
  late final _height = TextEditingController(text: '${widget.initial.heightCm}');
  late final _weight = TextEditingController(text: _SettingsPageState._kg(widget.initial.weightKg));
  late final _year = TextEditingController(text: '${widget.initial.birthYear}');
  late final _steps = TextEditingController(text: '${widget.initial.stepGoal}');
  late final _kcal = TextEditingController(text: '${widget.initial.calorieGoal}');
  late final _standing = TextEditingController(text: '${widget.initial.standingGoalHours}');
  late final _moving = TextEditingController(text: '${widget.initial.movingGoalMin}');
  late bool _female = widget.initial.female;

  @override
  void dispose() {
    for (final c in [_height, _weight, _year, _steps, _kcal, _standing, _moving]) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _number(TextEditingController c, String label, String unit, num min, num max, {bool decimal = false}) {
    return TextFormField(
      controller: c,
      decoration: InputDecoration(labelText: label, suffixText: unit),
      keyboardType: TextInputType.numberWithOptions(decimal: decimal),
      validator: (v) {
        final n = num.tryParse((v ?? '').replaceAll(',', '.'));
        if (n == null) return 'Escribe un número';
        if (n < min || n > max) return 'Entre $min y $max';
        return null;
      },
    );
  }

  num _n(TextEditingController c) => num.parse(c.text.replaceAll(',', '.'));

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    return AlertDialog(
      title: const Text('Perfil y metas'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const BlockLabel('Tú'),
                Row(
                  children: [
                    Expanded(child: _number(_height, 'Estatura', 'cm', 100, 230)),
                    const SizedBox(width: 12),
                    Expanded(child: _number(_weight, 'Peso', 'kg', 25, 250, decimal: true)),
                  ],
                ),
                const SizedBox(height: 8),
                _number(_year, 'Año de nacimiento', '', year - 100, year - 5),
                const SizedBox(height: 12),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Hombre')),
                    ButtonSegment(value: true, label: Text('Mujer')),
                  ],
                  selected: {_female},
                  onSelectionChanged: (v) => setState(() => _female = v.first),
                ),
                const SizedBox(height: 20),
                const BlockLabel('Metas de cada día'),
                Row(
                  children: [
                    Expanded(child: _number(_steps, 'Pasos', '', 1000, 50000)),
                    const SizedBox(width: 12),
                    Expanded(child: _number(_kcal, 'Calorías activas', 'kcal', 50, 3000)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: _number(_standing, 'De pie', 'h', 1, 16)),
                    const SizedBox(width: 12),
                    Expanded(child: _number(_moving, 'Ejercicio', 'min', 5, 300)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(
          onPressed: () {
            if (!_form.currentState!.validate()) return;
            Navigator.pop(
              context,
              UserProfile(
                heightCm: _n(_height).round(),
                weightKg: (_n(_weight) * 10).round() / 10,
                birthYear: _n(_year).round(),
                female: _female,
                stepGoal: _n(_steps).round(),
                calorieGoal: _n(_kcal).round(),
                standingGoalHours: _n(_standing).round(),
                movingGoalMin: _n(_moving).round(),
              ),
            );
          },
          child: const Text('Guardar en el reloj'),
        ),
      ],
    );
  }
}

const _credits =
    'El protocolo de los relojes Xiaomi viene del proyecto Gadgetbridge '
    '(https://codeberg.org/Freeyourgadget/Gadgetbridge), también bajo AGPL 3.0. '
    'Gracias a sus colaboradores. Esta app no tiene relación con Xiaomi.';
