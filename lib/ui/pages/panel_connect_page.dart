// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../remote/discovery.dart';
import '../../remote/secure_link.dart';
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
    final s = context.session.state;
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(24),
            shrinkWrap: true,
            children: [
              Text('Conecta esta PC con tu teléfono', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              const Text(
                'El teléfono es el que habla con el reloj. Esta PC lo controla todo a través del teléfono.\n\n'
                '1. En la app del teléfono abre "Panel de PC" y toca "Emparejar una PC".\n'
                '2. Elige tu teléfono aquí abajo.\n'
                '3. Escribe el código que aparece en el teléfono.',
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.bluetooth),
                  title: const Text('¿Sin teléfono? Conecta el reloj directo a esta PC'),
                  subtitle: const Text('Por Bluetooth. Mientras tanto el teléfono no puede estar conectado al reloj.'),
                  trailing: FilledButton(
                    onPressed: () => switchPcMode(context, direct: true),
                    child: const Text('Usar esta PC'),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Expanded(child: Text('Teléfonos en esta red')),
                  if (_searching)
                    const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                  IconButton(
                    tooltip: 'Buscar otra vez',
                    onPressed: _searching ? null : _search,
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
              if (_found.isEmpty && !_searching)
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('No encontré ningún teléfono'),
                  subtitle: Text('Escribe abajo la dirección IP que muestra el teléfono en "Panel de PC".'),
                ),
              for (final a in _found)
                ListTile(
                  leading: const Icon(Icons.smartphone),
                  title: Text(a.name),
                  subtitle: Text('${a.host}:${a.port}'),
                  selected: _host.text == a.host,
                  onTap: () => setState(() => _choose(a)),
                ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: _host,
                      decoration: const InputDecoration(
                        labelText: 'Dirección IP del teléfono',
                        hintText: '192.168.1.20',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _port,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(labelText: 'Puerto', border: OutlineInputBorder()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _code,
                autocorrect: false,
                enableSuggestions: false,
                textCapitalization: TextCapitalization.characters,
                onSubmitted: (_) => _pair(),
                decoration: const InputDecoration(
                  labelText: 'Código del teléfono',
                  hintText: 'ABCD-EFGH-JKMN',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'La conexión va cifrada de punta a punta. El código sirve una sola vez y caduca en 5 minutos.',
                style: theme.textTheme.bodySmall,
              ),
              if (_error != null || s.error != null) ...[
                const SizedBox(height: 12),
                Text(_error ?? s.error!, style: TextStyle(color: theme.colorScheme.error)),
              ],
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _pairing ? null : _pair,
                icon: _pairing
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.link),
                label: const Text('Emparejar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
