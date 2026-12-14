// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../platform/channels.dart';
import '../widgets.dart';
import '../../app/session.dart' show isComputer;

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});
  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  bool? _access;
  String _filter = '';
  static bool get _android => !kIsWeb && Platform.isAndroid;

  @override
  void initState() {
    super.initState();
    NotificationChannel()
        .hasAccess()
        .then((v) {
          if (mounted) setState(() => _access = v);
        })
        .catchError((Object _) {
          if (mounted) setState(() => _access = false);
        });
  }

  @override
  Widget build(BuildContext context) {
    final session = context.session;
    final p = session.prefs;
    return PageBody(
      title: 'Notificaciones',
      children: [
        if (_access == false)
          Card(
            color: Theme.of(context).colorScheme.errorContainer,
            child: ListTile(
              leading: const Icon(Icons.lock),
              title: const Text('Falta el permiso para leer notificaciones'),
              subtitle: Text(
                Platform.isWindows
                    ? 'En Windows esto solo funciona si la app está instalada como paquete MSIX.'
                    : Platform.isMacOS
                    ? 'En la Mac: Ajustes del Sistema > Privacidad y seguridad > Acceso total al disco, prende '
                          'Zinarix Watch y vuelve a abrir la app.'
                    : 'Sin él no puedo pasar las notificaciones al reloj.',
              ),
              trailing: FilledButton(
                onPressed: () async {
                  final ok = await NotificationChannel().requestAccess().catchError((Object _) => false);
                  setState(() => _access = ok);
                },
                child: const Text('Dar permiso'),
              ),
            ),
          ),
        Section(
          title: 'Qué pasa al reloj',
          children: [
            ListTile(
              leading: const Icon(Icons.notifications_active_outlined),
              title: const Text('Mandar un aviso de prueba'),
              subtitle: const Text('Para ver si los avisos llegan al reloj.'),
              onTap: () async {
                final messenger = ScaffoldMessenger.of(context);
                messenger.showSnackBar(const SnackBar(content: Text('Probando los avisos…')));
                final m = await session.sendTestNotification();
                messenger.hideCurrentSnackBar();
                if (!context.mounted) return;
                await showDialog<void>(
                  context: context,
                  builder: (c) => AlertDialog(
                    title: const Text('Prueba de avisos'),
                    content: Text(m),
                    actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('Listo'))],
                  ),
                );
                if (mounted) setState(() {});
              },
            ),
            if (_android && !session.isPanel)
              FutureBuilder<ListenerStatus?>(
                future: NotificationChannel().status(),
                builder: (context, snap) {
                  final st = snap.data;
                  if (st == null) return const SizedBox.shrink();
                  final ok = st.access && st.connected;
                  final last = st.lastSeen;
                  final when = last == null
                      ? ''
                      : ', el último a las ${last.hour.toString().padLeft(2, '0')}:${last.minute.toString().padLeft(2, '0')}';
                  return ListTile(
                    leading: Icon(ok ? Icons.check_circle_outline : Icons.error_outline),
                    title: Text(ok ? 'Android le pasa los avisos a la app' : 'Android no le está pasando los avisos'),
                    subtitle: Text(
                      !st.access
                          ? 'Falta el acceso a notificaciones.'
                          : 'Lector ${st.connected ? 'conectado' : 'desconectado'}: ${st.seen} avisos desde que abrió la app$when.',
                    ),
                    trailing: ok
                        ? null
                        : TextButton(
                            onPressed: () async {
                              await NotificationChannel().forceRebind();
                              await Future<void>.delayed(const Duration(seconds: 3));
                              if (mounted) setState(() {});
                            },
                            child: const Text('Reconectar'),
                          ),
                  );
                },
              ),
            SwitchListTile(
              title: Text(session.isPanel ? 'Enviar las notificaciones del teléfono' : 'Enviar notificaciones'),
              subtitle: session.isPanel ? const Text('Este ajuste es del teléfono, no de esta PC.') : null,
              value: p.forwardNotifications,
              onChanged: (v) => setState(() => p.forwardNotifications = v),
            ),
            if (session.isPanel)
              SwitchListTile(
                title: const Text('Enviar las notificaciones de esta PC'),
                value: p.forwardPcNotifications,
                onChanged: isComputer ? (v) => setState(() => p.forwardPcNotifications = v) : null,
              ),
            SwitchListTile(
              title: const Text('Incluir notificaciones fijas'),
              subtitle: const Text('Música, descargas y otras que no se pueden cerrar.'),
              value: p.forwardOngoing,
              onChanged: (v) => setState(() => p.forwardOngoing = v),
            ),
            SwitchListTile(
              title: const Text('Avisar llamadas'),
              subtitle: Text(
                CallChannel.supported ? 'Contestar, colgar y silenciar desde el reloj.' : 'Solo en Android.',
              ),
              value: p.forwardCalls,
              onChanged: CallChannel.supported
                  ? (v) async {
                      if (v) {
                        final ok = await CallChannel().requestAccess().catchError((Object _) => false);
                        if (!ok && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Sin el permiso de teléfono no puedo mostrar las llamadas.')),
                          );
                          return;
                        }
                      }
                      setState(() => p.forwardCalls = v);
                    }
                  : null,
            ),
          ],
        ),
        Section(
          title: 'Respuestas rápidas',
          subtitle: 'Aparecen en el reloj para contestar mensajes (hasta 10).',
          children: [
            for (final (i, r) in p.quickReplies.indexed)
              ListTile(
                title: Text(r),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _saveReplies([...p.quickReplies]..removeAt(i)),
                ),
              ),
            if (p.quickReplies.length < 10)
              ListTile(
                leading: const Icon(Icons.add),
                title: const Text('Agregar respuesta'),
                onTap: () async {
                  final text = await _ask(context, 'Nueva respuesta rápida');
                  if (text != null && text.trim().isNotEmpty) {
                    _saveReplies([...p.quickReplies, text.trim()]);
                  }
                },
              ),
          ],
        ),
        Section(
          title: 'Por aplicación',
          subtitle: 'Las apps aparecen aquí cuando mandan su primera notificación.',
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar app'),
                onChanged: (v) => setState(() => _filter = v.toLowerCase()),
              ),
            ),
            StreamBuilder<List<AppRule>>(
              stream: session.db.watchRules(),
              builder: (context, snap) {
                final rules = (snap.data ?? const <AppRule>[])
                    .where(
                      (r) => _filter.isEmpty || r.appName.toLowerCase().contains(_filter) || r.appId.contains(_filter),
                    )
                    .toList();
                if (rules.isEmpty) {
                  return const ListTile(title: Text('Todavía no hay apps.'));
                }
                return Column(
                  children: [
                    for (final r in rules)
                      SwitchListTile(
                        title: Text(r.appName),
                        subtitle: Text(r.appId),
                        value: r.forward,
                        onChanged: (v) => session.db.setForward(r.appId, v),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  void _saveReplies(List<String> replies) {
    final session = context.session;
    setState(() => session.prefs.quickReplies = replies);
    session.watch?.setCannedReplies(replies).catchError((Object _) {});
  }
}

Future<String?> _ask(BuildContext context, String title, {String initial = ''}) {
  final c = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: TextField(controller: c, autofocus: true, maxLength: 60),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(context, c.text), child: const Text('Guardar')),
      ],
    ),
  );
}
