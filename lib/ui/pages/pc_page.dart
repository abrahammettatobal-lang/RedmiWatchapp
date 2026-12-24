// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../features/pc/pc_features.dart';
import '../../platform/channels.dart' show MediaChannel;
import '../widgets.dart';
import 'claude_section.dart';

class PcPage extends StatefulWidget {
  const PcPage({super.key});
  @override
  State<PcPage> createState() => _PcPageState();
}

class _PcPageState extends State<PcPage> {
  bool get _windows => Platform.isWindows;

  /// Windows or Mac: notifications, locking and opening at login work on both.
  bool get _computer => Platform.isWindows || Platform.isMacOS;
  String get _os => Platform.isMacOS ? 'la Mac' : 'Windows';
  bool get _desktop => Platform.isWindows || Platform.isLinux || Platform.isMacOS;

  void _apply(VoidCallback change) {
    setState(change);
    context.session.restartPcFeatures();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.session;
    final p = s.prefs;
    return PageBody(
      title: 'Funciones de PC',
      children: [
        if (!_desktop)
          const Panel(
            child: ListTile(leading: Icon(Icons.info_outline), title: Text('Estas funciones son para la computadora.')),
          ),
        if (s.isPanel)
          Section(
            title: 'De esta PC al reloj',
            subtitle: 'Todo pasa por tu teléfono (${s.prefs.hubName ?? 'emparejado'}).',
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.notifications_active),
                title: Text('Mandar las notificaciones de $_os'),
                subtitle: Text(
                  'Aparecen en el reloj con "(PC)" al final del nombre de la app. '
                  '${Platform.isMacOS ? 'Necesita el Acceso total al disco.' : 'Necesita la app instalada como paquete MSIX.'}',
                ),
                value: p.forwardPcNotifications,
                onChanged: _computer ? (v) => setState(() => p.forwardPcNotifications = v) : null,
              ),
              SwitchListTile(
                secondary: const Icon(Icons.music_note),
                title: const Text('Controlar la música de la PC desde el reloj'),
                subtitle: const Text(
                  'Mientras esté encendido, los botones de música del reloj manejan la PC y no el teléfono.',
                ),
                value: p.syncPcMedia,
                onChanged: MediaChannel.supported
                    ? (v) async {
                        setState(() => p.syncPcMedia = v);
                        await s.applyPcMedia();
                      }
                    : null,
              ),
            ],
          ),
        if (s.isPanel) const ClaudeSection(),
        Section(
          title: 'Seguridad',
          children: [
            SwitchListTile(
              secondary: const Icon(Icons.lock),
              title: const Text('Bloquear la PC cuando me alejo'),
              subtitle: Text(
                !_computer
                    ? 'Solo en Windows y Mac.'
                    : s.isPanel
                    ? 'Si el reloj se desconecta de tu teléfono o el teléfono sale de la red, $_os se bloquea.'
                    : 'Si el reloj pierde la conexión Bluetooth, $_os se bloquea.',
              ),
              value: p.lockOnDisconnect,
              onChanged: _computer ? (v) => _apply(() => p.lockOnDisconnect = v) : null,
            ),
          ],
        ),
        Section(
          title: 'Bienestar',
          children: [
            ListTile(
              leading: const Icon(Icons.self_improvement),
              title: const Text('Recordatorio de descanso'),
              subtitle: const Text(
                'Cuenta el tiempo que usas el teclado o el ratón. Si paras 5 minutos, empieza de cero. '
                'Al llegar al límite, el reloj vibra.',
              ),
              trailing: DropdownButton<int>(
                value: const [0, 30, 45, 60, 90].contains(p.breakReminderMin) ? p.breakReminderMin : 0,
                items: const [
                  DropdownMenuItem(value: 0, child: Text('Apagado')),
                  DropdownMenuItem(value: 30, child: Text('30 min')),
                  DropdownMenuItem(value: 45, child: Text('45 min')),
                  DropdownMenuItem(value: 60, child: Text('1 hora')),
                  DropdownMenuItem(value: 90, child: Text('1 h 30')),
                ],
                onChanged: _desktop ? (v) => _apply(() => p.breakReminderMin = v ?? 0) : null,
              ),
            ),
            if (s.pc != null && p.breakReminderMin > 0)
              ListTile(dense: true, title: Text('Llevas ${s.pc!.activeMinutes} min seguidos en la computadora.')),
            SwitchListTile(
              secondary: const Icon(Icons.do_not_disturb_on),
              title: const Text('Concentración de Windows → No molestar del reloj'),
              subtitle: const Text('Experimental: todavía no se ha probado con un reloj real.'),
              value: p.syncFocusMode,
              onChanged: _windows ? (v) => _apply(() => p.syncFocusMode = v) : null,
            ),
          ],
        ),
        Section(
          title: 'Productividad',
          children: [
            SwitchListTile(
              secondary: const Icon(Icons.slideshow),
              title: const Text('Modo presentador'),
              subtitle: const Text(
                'Siguiente o subir volumen avanza la diapositiva, anterior o bajar volumen regresa, y pausa pone la pantalla en negro.',
              ),
              value: p.presenterMode,
              onChanged: _desktop
                  ? (v) async {
                      setState(() => p.presenterMode = v);
                      // The watch's music buttons must reach this PC, not the phone.
                      if (s.isPanel) await s.applyPcMedia();
                    }
                  : null,
            ),
            ListTile(
              leading: const Icon(Icons.content_paste_go),
              title: const Text('Mandar el portapapeles al reloj'),
              subtitle: const Text('Útil para un código, una dirección o una lista corta.'),
              trailing: FilledButton(
                onPressed: s.state.ready
                    ? () async {
                        String? problem;
                        try {
                          problem = await sendClipboardToWatch(s.watch!);
                        } catch (e) {
                          problem = 'No pude enviarlo: $e';
                        }
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(problem ?? 'Enviado al reloj.')));
                      }
                    : null,
                child: const Text('Enviar'),
              ),
            ),
          ],
        ),
        Section(
          title: 'Inicio',
          children: [
            SwitchListTile(
              secondary: const Icon(Icons.power_settings_new),
              title: Text('Abrir al iniciar ${Platform.isMacOS ? 'la Mac' : 'Windows'}'),
              subtitle: Text(
                s.isPanel
                    ? 'Se queda en segundo plano y se conecta solo a tu teléfono.'
                    : 'Se queda en segundo plano para mantener el reloj conectado.',
              ),
              value: p.autostart,
              onChanged: _computer
                  ? (v) async {
                      try {
                        await s.system.setAutostart(v);
                        setState(() => p.autostart = v);
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('No pude cambiarlo: $e')));
                        }
                      }
                    }
                  : null,
            ),
          ],
        ),
      ],
    );
  }
}
