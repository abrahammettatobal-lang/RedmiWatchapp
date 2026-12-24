// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart' show isComputer;
import '../../remote/discovery.dart';
import '../../remote/secure_link.dart';
import '../theme.dart';
import '../widgets.dart';

/// PC side: find the phone on the local network and pair with the code it shows.
class PanelConnectPage extends StatefulWidget {
  const PanelConnectPage({super.key});

  /// Finds phones on the network. Tests replace it.
  static Future<List<DiscoveryAnswer>> Function() discover = discoverHubs;
  @override
  State<PanelConnectPage> createState() => _PanelConnectPageState();
}

class _PanelConnectPageState extends State<PanelConnectPage> {
  final _host = TextEditingController();
  final _port = TextEditingController(text: '$defaultHubPort');
  final _code = TextEditingController();
  List<DiscoveryAnswer> _found = const [];
  bool _searching = false;
  bool _pairing = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _search();
  }

  @override
  void dispose() {
    _host.dispose();
    _port.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    setState(() {
      _searching = true;
      _error = null;
    });
    try {
      final found = await PanelConnectPage.discover();
      if (!mounted) return;
      setState(() {
        _found = found;
        if (found.length == 1 && _host.text.isEmpty) _choose(found.first);
      });
    } catch (e) {
      if (mounted) setState(() => _error = 'No pude buscar en la red: $e');
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  void _choose(DiscoveryAnswer a) {
    _host.text = a.host;
    _port.text = '${a.port}';
  }

  Future<void> _pair() async {
    final host = _host.text.trim();
    final port = int.tryParse(_port.text.trim());
    final code = PairingCode.normalize(_code.text);
    if (host.isEmpty) {
      setState(() => _error = 'Elige tu teléfono o escribe su dirección IP.');
      return;
    }
    if (port == null || port <= 0 || port > 65535) {
      setState(() => _error = 'El puerto no es válido.');
      return;
    }
    if (!PairingCode.looksValid(code)) {
      setState(() => _error = 'El código tiene 12 letras y números. Lo ves en el teléfono, en "Panel de PC".');
      return;
    }
    setState(() {
      _pairing = true;
      _error = null;
    });
    try {
      final name = await context.session.pairPhone(host, port, code);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Esta PC quedó emparejada con $name')));
      }
    } on LinkException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (e) {
      if (mounted) {
        setState(
          () => _error =
              'No pude llegar al teléfono en $host:$port. Revisa que estén en la misma red Wi-Fi '
              'y que "Panel de PC" esté encendido en el teléfono.',
        );
      }
    } finally {
      if (mounted) setState(() => _pairing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final s = context.session.state;
    return SetupFrame(
      title: 'Conecta esta PC con tu teléfono',
      intro: 'El teléfono habla con el reloj y esta PC lo controla todo a través de él, por tu red local.',
      children: [
        if (isComputer) ...[
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
            decoration: BoxDecoration(
              color: cs.surfaceContainer,
              border: Border.all(color: cs.outlineVariant),
              borderRadius: BorderRadius.circular(ZTheme.radius),
            ),
            child: Row(
              children: [
                Icon(Icons.bluetooth, color: cs.onSurfaceVariant),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('¿Sin teléfono? Conecta el reloj directo', style: theme.textTheme.titleSmall),
                      const SizedBox(height: 2),
                      Text(
                        'Por Bluetooth. Mientras tanto el teléfono no puede estar conectado al reloj.',
                        style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(onPressed: () => switchPcMode(context, direct: true), child: const Text('Usar esta PC')),
              ],
            ),
          ),
          const SizedBox(height: 28),
        ],
        const StepHeader(number: 1, title: 'Abre el Panel de PC en el teléfono'),
        const Text('En la app del teléfono abre "Panel de PC" y toca "Emparejar una PC". Ahí sale un código.'),
        const SizedBox(height: 28),
        StepHeader(
          number: 2,
          title: 'Elige tu teléfono',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_searching)
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                ),
              IconButton(
                tooltip: 'Buscar otra vez',
                onPressed: _searching ? null : _search,
                icon: const Icon(Icons.refresh, size: 20),
              ),
            ],
          ),
        ),
        Panel(
          child: Column(
            children: [
              if (_found.isEmpty && !_searching)
                const ListTile(
                  leading: Icon(Icons.wifi_find),
                  title: Text('No encontré ningún teléfono'),
                  subtitle: Text('Escribe abajo la dirección IP que muestra el teléfono en "Panel de PC".'),
                ),
              for (var i = 0; i < _found.length; i++) ...[
                if (i > 0) Divider(height: 1, indent: 18, color: cs.outlineVariant),
                ListTile(
                  leading: const Icon(Icons.smartphone_outlined),
                  title: Text(_found[i].name),
                  subtitle: Text('${_found[i].host}:${_found[i].port}', style: ZTheme.readout(context)),
                  selected: _host.text == _found[i].host,
                  selectedColor: cs.onSurface,
                  trailing: _host.text == _found[i].host ? Icon(Icons.check, color: cs.tertiary) : null,
                  onTap: () => setState(() => _choose(_found[i])),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: TextField(
                controller: _host,
                style: const TextStyle(fontFamily: ZTheme.mono),
                decoration: const InputDecoration(labelText: 'Dirección IP del teléfono', hintText: '192.168.1.20'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _port,
                style: const TextStyle(fontFamily: ZTheme.mono),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Puerto'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        const StepHeader(number: 3, title: 'Escribe el código'),
        TextField(
          controller: _code,
          autocorrect: false,
          enableSuggestions: false,
          textCapitalization: TextCapitalization.characters,
          onSubmitted: (_) => _pair(),
          style: const TextStyle(fontFamily: ZTheme.mono, fontSize: 18, letterSpacing: 2),
          decoration: const InputDecoration(labelText: 'Código del teléfono', hintText: 'ABCD-EFGH-JKMN'),
        ),
        const SizedBox(height: 8),
        Text(
          'La conexión va cifrada de punta a punta. El código sirve una sola vez y caduca en 5 minutos.',
          style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
        ),
        if (_error != null || s.error != null) ...[const SizedBox(height: 16), ErrorNote(_error ?? s.error!)],
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: _pairing ? null : _pair,
          icon: _pairing
              ? SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: cs.onPrimary))
              : const Icon(Icons.link),
          label: const Text('Emparejar'),
        ),
      ],
    );
  }
}
