// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../app/session.dart' show isComputer;
import '../../remote/discovery.dart';
import '../../remote/hub_server.dart';
import '../widgets.dart';
import 'claude_section.dart';

/// Phone side: lets PCs on the same network control the watch through this phone.
class HubPage extends StatefulWidget {
  const HubPage({super.key});
  @override
  State<HubPage> createState() => _HubPageState();
}

class _HubPageState extends State<HubPage> {
  List<String> _addresses = const [];
  Timer? _tick;
  HubServer? _listening;

  @override
  void initState() {
    super.initState();
    _loadAddresses();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _listening?.activeCode != null) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    _listening?.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  void _follow(HubServer? hub) {
    if (identical(hub, _listening)) return;
    _listening?.removeListener(_changed);
    _listening = hub;
    hub?.addListener(_changed);
  }

  Future<void> _loadAddresses() async {
    final all = await localAddresses();
    if (mounted) setState(() => _addresses = all.where(isPrivateIPv4).toList());
  }

  Future<void> _setEnabled(bool on) async {
    final s = context.session;
    s.prefs.hubEnabled = on;
    if (on) {
      await s.startHub();
      await _loadAddresses();
    } else {
      await s.stopHub();
    }
  }

  static String _pretty(String code) =>
      [for (var i = 0; i < code.length; i += 4) code.substring(i, (i + 4).clamp(0, code.length))].join('-');

  @override
  Widget build(BuildContext context) {
    final session = context.session;
    final hub = session.hub;
    _follow(hub);
    final theme = Theme.of(context);
    final code = hub?.activeCode;
    final left = hub?.codeExpires?.difference(DateTime.now());
    final connected = hub?.connectedPcNames ?? const <String>[];
    return PageBody(
      title: 'Panel de PC',
      children: [
        // A computer that talks to the watch itself answers on its own.
        if (isComputer) const ClaudeSection(),
        Section(
          title: 'Controlar el reloj desde una PC',
          subtitle:
              'El teléfono sigue siendo el único que habla con el reloj. '
              'Las PC que emparejes pueden manejar todo desde la app de Windows.',
          children: [
            SwitchListTile(
              title: const Text('Permitir PC en esta red'),
              subtitle: Text(
                hub?.running == true
                    ? 'Activo en ${_addresses.isEmpty ? 'este teléfono' : _addresses.join(', ')} · puerto ${hub!.boundPort}'
                    : 'Apagado',
              ),
              value: session.prefs.hubEnabled && hub != null,
              onChanged: _setEnabled,
            ),
          ],
        ),
        if (hub != null)
          Section(
            title: 'Emparejar una PC',
            children: [
              if (code == null)
                ListTile(
                  leading: const Icon(Icons.add_link),
                  title: const Text('Mostrar un código'),
                  subtitle: const Text('Escríbelo en la app de Windows. Sirve una vez y dura 5 minutos.'),
                  onTap: () => setState(hub.startPairing),
                )
              else ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: SelectableText(
                    _pretty(code),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontFamily: 'PlexMono',
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (_addresses.isNotEmpty) Center(child: Text('Dirección: ${_addresses.first}:${hub.boundPort}')),
                ListTile(
                  title: Text(
                    left == null || left.isNegative
                        ? 'Caducó'
                        : 'Caduca en ${left.inMinutes}:${(left.inSeconds % 60).toString().padLeft(2, '0')}',
                  ),
                  trailing: TextButton(onPressed: hub.cancelPairing, child: const Text('Cancelar')),
                ),
              ],
            ],
          ),
        if (hub != null)
          Section(
            title: 'PC emparejadas',
            children: [
              if (hub.pairedPcs.isEmpty) const ListTile(title: Text('Todavía no hay ninguna.')),
              for (final pc in hub.pairedPcs)
                ListTile(
                  leading: Icon(connected.contains(pc.name) ? Icons.computer : Icons.desktop_access_disabled),
                  title: Text(pc.name),
                  subtitle: Text(
                    connected.contains(pc.name)
                        ? 'Conectada ahora'
                        : 'Emparejada el ${MaterialLocalizations.of(context).formatShortDate(pc.pairedAt)}',
                  ),
                  trailing: IconButton(
                    tooltip: 'Quitar',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (c) => AlertDialog(
                          title: Text('¿Quitar ${pc.name}?'),
                          content: const Text('Esa PC ya no podrá controlar el reloj hasta que la emparejes otra vez.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
                            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Quitar')),
                          ],
                        ),
                      );
                      if (ok == true) await hub.removePc(pc.id);
                    },
                  ),
                ),
            ],
          ),
        Panel(
          child: ListTile(
            leading: const Icon(Icons.shield_outlined),
            title: const Text('Fuera de casa'),
            subtitle: Text(
              'Esto solo funciona en tu red local. Para usarlo desde fuera no abras puertos en el router: '
              'instala una VPN como Tailscale en el teléfono y en la PC y escribe en la PC la IP de Tailscale del teléfono.',
              style: theme.textTheme.bodySmall,
            ),
          ),
        ),
      ],
    );
  }
}
