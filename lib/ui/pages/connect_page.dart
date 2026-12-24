// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../core/auth/auth_key.dart';
import '../../core/transport/ble_transport.dart';
import '../../core/transport/spp_transport.dart';
import '../../core/transport/transport.dart';
import '../../domain/models.dart';
import '../theme.dart';
import '../widgets.dart';
import 'cloud_key_dialog.dart';
import 'panel_connect_page.dart';
import '../../app/session.dart' show isComputer;

/// First screen. On the phone: pick the paired watch and get its auth key.
/// On the PC: pair with the phone.
class ConnectPage extends StatelessWidget {
  const ConnectPage({super.key});
  @override
  Widget build(BuildContext context) => context.session.isPanel ? const PanelConnectPage() : const WatchConnectPage();
}

class WatchConnectPage extends StatefulWidget {
  const WatchConnectPage({super.key});
  @override
  State<WatchConnectPage> createState() => _ConnectPageState();
}

class _ConnectPageState extends State<WatchConnectPage> {
  final _key = TextEditingController();
  List<FoundWatch> _found = const [];
  FoundWatch? _picked;
  bool _loading = false;
  String? _error;
  bool _hideKey = true;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  @override
  void dispose() {
    _key.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final bonded = await SppTransport.bondedDevices();
      bonded.sort((a, b) => (b.looksLikeRedmiWatch ? 1 : 0) - (a.looksLikeRedmiWatch ? 1 : 0));
      setState(() {
        _found = bonded;
        _picked =
            bonded.where((w) => SppTransport.redmiWatch6Name.hasMatch(w.name)).firstOrNull ??
            bonded.where((w) => w.looksLikeRedmiWatch).firstOrNull;
      });
    } catch (e) {
      setState(
        () => _error =
            'No pude leer los dispositivos Bluetooth emparejados. '
            'Empareja el reloj en la configuración de Bluetooth del sistema y vuelve a intentar.',
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _scanBle() async {
    setState(() => _loading = true);
    final list = <FoundWatch>[..._found];
    try {
      await for (final w in BleTransport.scan()) {
        if (!mounted) return;
        if (!list.any((x) => x.id == w.id)) {
          setState(() => _found = [...list..add(w)]);
        }
      }
    } catch (e) {
      if (mounted) setState(() => _error = 'La búsqueda por Bluetooth LE falló: $e');
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _fromAccount() async {
    final w = _picked;
    // On Android the device id is the watch's Bluetooth address.
    final key = await getKeyFromXiaomiAccount(context, watchMac: w?.id);
    if (key == null || !mounted) return;
    setState(() {
      _key.text = key;
      _error = null;
    });
    if (w != null) await _connect();
  }

  Future<void> _connect() async {
    final w = _picked;
    final err = AuthKey.validate(_key.text);
    if (w == null) {
      setState(() => _error = 'Elige tu reloj de la lista.');
      return;
    }
    if (err != null) {
      setState(() => _error = err);
      return;
    }
    await context.session.pair(
      SavedWatch(w.id, w.name, w.kind == TransportKind.ble ? 'ble' : 'spp'),
      AuthKey.parse(_key.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = context.session;
    final s = session.state;
    final cs = Theme.of(context).colorScheme;
    final where = Platform.isWindows
        ? 'en Windows, en Configuración > Bluetooth y dispositivos'
        : Platform.isMacOS
        ? 'en la Mac, en Ajustes del Sistema > Bluetooth'
        : 'en los ajustes de Bluetooth del teléfono';
    return SetupFrame(
      title: 'Conecta tu Redmi Watch 6',
      intro: 'Tres pasos y queda listo. La app habla con el reloj por Bluetooth, sin Mi Fitness.',
      children: [
        const StepHeader(number: 1, title: 'Empareja el reloj'),
        Text('Emparéjalo $where. Si Mi Fitness lo tiene conectado, ciérrala: el reloj acepta una sola app a la vez.'),
        if (isComputer)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => switchPcMode(context, direct: false),
                icon: const Icon(Icons.smartphone),
                label: const Text('Mejor conectar esta PC con mi teléfono'),
              ),
            ),
          ),
        const SizedBox(height: 28),
        StepHeader(
          number: 2,
          title: 'Elige tu reloj',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_loading)
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                ),
              IconButton(
                tooltip: 'Actualizar',
                onPressed: _loading ? null : _refresh,
                icon: const Icon(Icons.refresh, size: 20),
              ),
              TextButton(onPressed: _loading ? null : _scanBle, child: const Text('Buscar por BLE')),
            ],
          ),
        ),
        Panel(
          child: _found.isEmpty && !_loading
              ? const ListTile(
                  leading: Icon(Icons.bluetooth_searching),
                  title: Text('No veo ningún reloj emparejado'),
                  subtitle: Text('Empareja el Redmi Watch 6 en el sistema y toca actualizar.'),
                )
              : RadioGroup<String>(
                  groupValue: _picked?.id,
                  onChanged: (id) => setState(() => _picked = _found.firstWhere((w) => w.id == id)),
                  child: Column(
                    children: [
                      for (var i = 0; i < _found.length; i++) ...[
                        if (i > 0) Divider(height: 1, indent: 18, color: cs.outlineVariant),
                        RadioListTile<String>(
                          value: _found[i].id,
                          title: Text(_found[i].name),
                          subtitle: Text(
                            '${_found[i].kind == TransportKind.ble ? 'BLE' : 'Bluetooth clásico'} · ${_found[i].id}',
                            style: ZTheme.readout(context),
                          ),
                          secondary: _found[i].looksLikeRedmiWatch ? const Icon(Icons.watch_outlined) : null,
                        ),
                      ],
                    ],
                  ),
                ),
        ),
        const SizedBox(height: 28),
        const StepHeader(number: 3, title: 'Su llave'),
        Text(
          'El reloj solo habla con quien tiene su llave. Sácala con tu cuenta Xiaomi o pégala si ya la tienes.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: _fromAccount,
          icon: const Icon(Icons.account_circle_outlined),
          label: const Text('Sacar la llave con mi cuenta Xiaomi'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _key,
          obscureText: _hideKey,
          autocorrect: false,
          enableSuggestions: false,
          style: const TextStyle(fontFamily: ZTheme.mono),
          decoration: InputDecoration(
            labelText: 'Llave de autenticación',
            hintText: '0123456789abcdef0123456789abcdef',
            suffixIcon: IconButton(
              icon: Icon(_hideKey ? Icons.visibility_outlined : Icons.visibility_off_outlined),
              onPressed: () => setState(() => _hideKey = !_hideKey),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Se guarda en el almacén seguro del sistema y nunca aparece en el registro. '
          'Para sacarla a mano, Gadgetbridge lo explica en "Xiaomi devices · Getting the auth key".',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
        ),
        if (_error != null || s.error != null) ...[const SizedBox(height: 16), ErrorNote(_error ?? s.error!)],
        const SizedBox(height: 24),
        FilledButton.icon(onPressed: _connect, icon: const Icon(Icons.link), label: const Text('Conectar')),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: () => session.useSimulator(true),
          icon: const Icon(Icons.science_outlined),
          label: const Text('Probar con el reloj simulado'),
        ),
      ],
    );
  }
}
