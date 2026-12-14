// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';

import '../../services/claude_cli.dart';
import '../widgets.dart';

/// Computer side of the watch's "Claude" screen.
class ClaudeSection extends StatefulWidget {
  const ClaudeSection({super.key});
  @override
  State<ClaudeSection> createState() => _ClaudeSectionState();
}

class _ClaudeSectionState extends State<ClaudeSection> {
  TextEditingController? _path;
  String? _result;
  bool _testing = false;

  @override
  void dispose() {
    _path?.dispose();
    super.dispose();
  }

  Future<void> _test() async {
    final s = context.session;
    setState(() {
      _testing = true;
      _result = null;
    });
    String result;
    try {
      result = 'Funciona: ${await s.answerWithClaudeHere('Saluda en una sola frase corta.', const [])}';
    } on Object catch (e) {
      result = '$e';
    }
    if (!mounted) return;
    setState(() {
      _testing = false;
      _result = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = context.session;
    final p = s.prefs;
    final path = _path ??= TextEditingController(text: p.claudePath ?? '');
    return Section(
      title: 'Claude en el reloj',
      subtitle:
          'Las preguntas del reloj se contestan en esta computadora con Claude Code y tu plan de Claude. '
          'Instala Claude Code, entra una vez con /login y deja esta app abierta.',
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.forum),
          title: const Text('Contestar las preguntas del reloj'),
          subtitle: const Text('Cada pregunta gasta uso de tu plan. Claude no puede tocar tus archivos.'),
          value: p.claudeEnabled,
          onChanged: (v) async {
            setState(() => p.claudeEnabled = v);
            await s.applyClaude();
          },
        ),
        ListTile(
          leading: const Icon(Icons.psychology),
          title: const Text('Modelo'),
          trailing: DropdownButton<String>(
            value: ClaudeCli.models.containsKey(p.claudeModel) ? p.claudeModel : ClaudeCli.defaultModel,
            items: [for (final m in ClaudeCli.models.entries) DropdownMenuItem(value: m.key, child: Text(m.value))],
            onChanged: (v) => setState(() => p.claudeModel = v ?? ClaudeCli.defaultModel),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TextField(
            controller: path,
            decoration: const InputDecoration(
              labelText: 'Ruta de claude (opcional)',
              helperText: 'Déjalo vacío para buscarlo solo.',
            ),
            onChanged: (v) => p.claudePath = v,
          ),
        ),
        ListTile(
          leading: const Icon(Icons.play_arrow),
          title: const Text('Probar'),
          subtitle: _result == null ? null : SelectableText(_result!),
          trailing: _testing
              ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
              : FilledButton(onPressed: _test, child: const Text('Probar')),
        ),
      ],
    );
  }
}
