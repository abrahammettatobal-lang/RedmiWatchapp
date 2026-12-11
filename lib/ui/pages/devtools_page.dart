// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/log/packet_log.dart';
import '../../core/xiaomi_watch.dart';
import '../widgets.dart';

class DevtoolsPage extends StatefulWidget {
  const DevtoolsPage({super.key});
  @override
  State<DevtoolsPage> createState() => _DevtoolsPageState();
}

class _DevtoolsPageState extends State<DevtoolsPage> {
  PacketLog? _log;
  bool _onlyErrors = false;

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final log = context.session.log;
    if (!identical(log, _log)) {
      _log?.removeListener(_changed);
      _log = log..addListener(_changed);
    }
  }

  @override
  void dispose() {
    _log?.removeListener(_changed);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entries = _log!.entries.reversed.where((e) => !_onlyErrors || e.direction == Direction.error).toList();
    // Copies and saves only the readable lines; the raw packets are encrypted
    // and would bury them.
    final all = _log!.entries
        .where((e) => e.direction == Direction.info || e.direction == Direction.error)
        .map((e) => e.format())
        .join('\n');
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
            child: Row(
              children: [
                Expanded(child: Text('Registro', style: Theme.of(context).textTheme.headlineSmall)),
                FilterChip(
                  label: const Text('Solo errores'),
                  selected: _onlyErrors,
                  onSelected: (v) => setState(() => _onlyErrors = v),
                ),
                if (context.session.watch case final XiaomiWatch w)
                  IconButton(
                    tooltip: 'Probar responder mensajes',
                    icon: const Icon(Icons.quickreply_outlined),
                    onPressed: () {
                      w.notifications.showReplyTests();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Mandé 4 pruebas al reloj. Dime en cuál sale un botón para responder.'),
                        ),
                      );
                    },
                  ),
                IconButton(
                  tooltip: 'Copiar',
                  icon: const Icon(Icons.copy),
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: all));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registro copiado')));
                    }
                  },
                ),
                IconButton(
                  tooltip: 'Guardar',
                  icon: const Icon(Icons.save_alt),
                  onPressed: () => saveText(context, 'zinarix_watch_registro.txt', all, 'text/plain'),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              'Tráfico con el reloj. La clave de autenticación nunca se escribe aquí. '
              'Si algo falla, guarda este registro y adjúntalo al reporte.',
            ),
          ),
          Expanded(
            child: entries.isEmpty
                ? const Center(child: Text('Todavía no hay nada.'))
                : ListView.builder(
                    itemCount: entries.length,
                    itemBuilder: (context, i) {
                      final e = entries[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                        child: SelectableText(
                          e.format(),
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: e.direction == Direction.error ? Theme.of(context).colorScheme.error : null,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
