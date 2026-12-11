// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/auth/auth_key.dart';
import '../../core/cloud/xiaomi_cloud.dart';

/// Signs in to the user's own Xiaomi account and returns the auth key of the
/// watch they pick, or null if they cancel.
///
/// The password is only sent to Xiaomi; it is never stored and is cleared
/// from memory as soon as the sign-in step is done.
Future<String?> getKeyFromXiaomiAccount(BuildContext context, {String? watchMac}) {
  return showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _CloudKeyDialog(watchMac: watchMac),
  );
}

enum _Step { choose, password, captcha, emailCode, qr, devices }

class _CloudKeyDialog extends StatefulWidget {
  const _CloudKeyDialog({this.watchMac});
  final String? watchMac;
  @override
  State<_CloudKeyDialog> createState() => _CloudKeyDialogState();
}

class _CloudKeyDialogState extends State<_CloudKeyDialog> {
  final _cloud = XiaomiCloud();
  final _user = TextEditingController();
  final _password = TextEditingController();
  final _code = TextEditingController();
  _Step _step = _Step.choose;
  bool _busy = false;
  bool _hidePassword = true;
  String? _error;
  NeedCaptcha? _captcha;
  QrLogin? _qr;
  List<CloudDevice> _devices = const [];

  @override
  void dispose() {
    _cloud.close();
    _user.dispose();
    _password.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _run(Future<LoginStep> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _handle(await action());
    } on XiaomiCloudException catch (e) {
      _fail(e.message);
    } catch (e) {
      _fail('No pude hablar con Xiaomi: $e');
    }
  }

  void _fail(String message) {
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = message;
    });
  }

  Future<void> _handle(LoginStep step) async {
    if (!mounted) return;
    _code.clear();
    switch (step) {
      case LoginDone():
        _password.clear();
        setState(() => _step = _Step.devices);
        await _loadDevices();
      case NeedCaptcha(:final wrongCode):
        setState(() {
          _captcha = step;
          _step = _Step.captcha;
          _busy = false;
          _error = wrongCode ? 'Esas letras no coinciden. Te puse una imagen nueva.' : null;
        });
      case NeedEmailCode():
        _password.clear();
        setState(() {
          _step = _Step.emailCode;
          _busy = false;
        });
      case LoginFailed(:final message):
        _fail(message);
    }
  }

  Future<void> _loadDevices() async {
    setState(() => _busy = true);
    try {
      final all = await _cloud.devices();
      final withKey = all.where((d) => (d.bleKey ?? '').isNotEmpty).toList()..sort((a, b) => _score(b) - _score(a));
      if (!mounted) return;
      setState(() {
        _devices = withKey;
        _busy = false;
        if (withKey.isEmpty) {
          _error =
              'Entré a tu cuenta, pero no encontré relojes con llave. '
              'El reloj tiene que estar vinculado con Mi Fitness en esta misma cuenta. '
              'Abajo está lo que respondió Xiaomi; si me lo copias, veo qué pasó.';
        }
      });
    } on XiaomiCloudException catch (e) {
      _fail(e.message);
    } catch (e) {
      _fail('No pude leer tus dispositivos: $e');
    }
  }

  int _score(CloudDevice d) {
    final mac = widget.watchMac;
    if (mac != null && d.hasMac(mac)) return 3;
    return d.looksLikeWatch ? 1 : 0;
  }

  Future<void> _startQr() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final qr = await _cloud.startQrLogin();
      if (!mounted) return;
      setState(() {
        _qr = qr;
        _step = _Step.qr;
        _busy = false;
      });
      await _handle(await qr.done);
    } on XiaomiCloudException catch (e) {
      _fail(e.message);
    } catch (e) {
      _fail('No pude pedir el código QR: $e');
    }
  }

  Future<void> _openLoginPage(String url) async {
    final uri = Uri.parse(url);
    // Only Xiaomi's own sign-in pages.
    if (uri.scheme != 'https' || !(uri.host == 'account.xiaomi.com' || uri.host.endsWith('.xiaomi.com'))) {
      setState(() => _error = 'Xiaomi mandó un enlace que no reconozco; usa el código QR.');
      return;
    }
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication).catchError((Object _) => false);
    if (!ok && mounted) setState(() => _error = 'No pude abrir el navegador.');
  }

  void _pick(CloudDevice d) {
    final key = (d.bleKey ?? '').trim();
    final err = AuthKey.validate(key);
    if (err != null) {
      setState(
        () => _error =
            'La llave que guarda Xiaomi para "${d.name}" no tiene el formato que espera el reloj ($err). '
            'Prueba con otro dispositivo o escríbela a mano.',
      );
      return;
    }
    Navigator.pop(context, key);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      title: const Text('Sacar la llave con tu cuenta Xiaomi'),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ..._body(theme),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
              ],
              if (_busy) ...[const SizedBox(height: 12), const LinearProgressIndicator()],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        ..._actions(),
      ],
    );
  }

  List<Widget> _body(ThemeData theme) {
    final small = theme.textTheme.bodySmall;
    switch (_step) {
      case _Step.choose:
        return [
          const Text(
            'Entra con la misma cuenta Xiaomi que usaste en Mi Fitness. '
            'La app lee la llave de tu reloj desde tu cuenta y la guarda en el almacén seguro del teléfono.',
          ),
          const SizedBox(height: 8),
          Text('Tu contraseña solo se envía a Xiaomi. No la guardo.', style: small),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _busy ? null : () => setState(() => _step = _Step.password),
            icon: const Icon(Icons.password),
            label: const Text('Con correo o teléfono y contraseña'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _busy ? null : _startQr,
            icon: const Icon(Icons.qr_code),
            label: const Text('Con código QR o en el navegador'),
          ),
        ];
      case _Step.password:
        return [
          TextField(
            controller: _user,
            autofillHints: const [AutofillHints.username],
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Correo, teléfono o Xiaomi ID', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _password,
            obscureText: _hidePassword,
            autocorrect: false,
            enableSuggestions: false,
            autofillHints: const [AutofillHints.password],
            onSubmitted: (_) => _submitPassword(),
            decoration: InputDecoration(
              labelText: 'Contraseña',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(_hidePassword ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _hidePassword = !_hidePassword),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text('Tu contraseña solo se envía a Xiaomi. No la guardo.', style: small),
        ];
      case _Step.captcha:
        return [
          const Text('Xiaomi pide que escribas lo que ves en la imagen.'),
          const SizedBox(height: 12),
          if (_captcha != null)
            Center(
              child: ColoredBox(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Image.memory(
                    _captcha!.image,
                    height: 80,
                    fit: BoxFit.contain,
                    gaplessPlayback: true,
                    errorBuilder: (_, _, _) => const Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('No pude mostrar la imagen. Pide otra.'),
                    ),
                  ),
                ),
              ),
            ),
          Center(
            child: TextButton.icon(
              onPressed: _busy ? null : () => _run(_cloud.refreshCaptcha),
              icon: const Icon(Icons.refresh),
              label: const Text('Otra imagen'),
            ),
          ),
          TextField(
            controller: _code,
            autocorrect: false,
            enableSuggestions: false,
            autofocus: true,
            textCapitalization: TextCapitalization.none,
            keyboardType: TextInputType.visiblePassword,
            onSubmitted: (_) => _run(() => _cloud.submitCaptcha(_code.text)),
            decoration: const InputDecoration(labelText: 'Texto de la imagen', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 6),
          Text('Respeta mayúsculas y minúsculas.', style: small),
          Center(
            child: TextButton(
              onPressed: _busy ? null : _startQr,
              child: const Text('Mejor entrar con código QR o en el navegador'),
            ),
          ),
        ];
      case _Step.emailCode:
        return [
          const Text('Xiaomi te mandó un código a tu correo para confirmar que eres tú. Escríbelo aquí.'),
          const SizedBox(height: 12),
          TextField(
            controller: _code,
            keyboardType: TextInputType.number,
            autocorrect: false,
            onSubmitted: (_) => _run(() => _cloud.submitEmailCode(_code.text)),
            decoration: const InputDecoration(labelText: 'Código del correo', border: OutlineInputBorder()),
          ),
        ];
      case _Step.qr:
        return [
          const Text(
            'Escanea este código con la app Mi Home (o la cámara) de otro teléfono donde ya tengas tu cuenta Xiaomi. '
            'Si no tienes otro teléfono, abre el enlace en el navegador de este y entra ahí con tu cuenta: '
            'la página de Xiaomi muestra su propio captcha.',
          ),
          const SizedBox(height: 12),
          if (_qr != null)
            Center(
              child: ColoredBox(
                color: Colors.white,
                child: Padding(padding: const EdgeInsets.all(8), child: Image.memory(_qr!.image, height: 220)),
              ),
            ),
          if (_qr != null && _qr!.loginUrl.startsWith('https://'))
            Center(
              child: TextButton.icon(
                onPressed: () => _openLoginPage(_qr!.loginUrl),
                icon: const Icon(Icons.open_in_browser),
                label: const Text('Abrir en el navegador de este teléfono'),
              ),
            ),
          const SizedBox(height: 8),
          Text('Espero hasta que lo apruebes; luego vuelve a esta app.', style: small),
        ];
      case _Step.devices:
        final report = _cloud.report;
        return [
          if (_devices.isNotEmpty) const Text('Elige tu reloj:'),
          if (_devices.isEmpty && !_busy && report.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(report.join('\n'), style: small?.copyWith(fontFamily: 'monospace')),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: report.join('\n')));
                  ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(content: Text('Copiado')));
                },
                icon: const Icon(Icons.copy),
                label: const Text('Copiar'),
              ),
            ),
          ],
          for (final d in _devices)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(d.looksLikeWatch ? Icons.watch : Icons.bluetooth),
              title: Text(d.name.isEmpty ? d.model : d.name),
              subtitle: Text(
                [
                  d.model,
                  if (d.mac.isNotEmpty) d.mac,
                  xiaomiServerNames[d.server] ?? d.server,
                  if (widget.watchMac != null && d.hasMac(widget.watchMac!)) 'coincide con el reloj elegido',
                ].join(' · '),
              ),
              onTap: () => _pick(d),
            ),
        ];
    }
  }

  void _submitPassword() {
    final user = _user.text.trim();
    final password = _password.text;
    if (user.isEmpty || password.isEmpty) {
      setState(() => _error = 'Escribe tu cuenta y tu contraseña.');
      return;
    }
    _run(() => _cloud.loginWithPassword(user, password));
  }

  List<Widget> _actions() {
    return switch (_step) {
      _Step.password => [FilledButton(onPressed: _busy ? null : _submitPassword, child: const Text('Entrar'))],
      _Step.captcha => [
        FilledButton(
          onPressed: _busy ? null : () => _run(() => _cloud.submitCaptcha(_code.text)),
          child: const Text('Seguir'),
        ),
      ],
      _Step.emailCode => [
        FilledButton(
          onPressed: _busy ? null : () => _run(() => _cloud.submitEmailCode(_code.text)),
          child: const Text('Confirmar'),
        ),
      ],
      _Step.devices when _devices.isEmpty && !_busy => [
        TextButton(onPressed: _loadDevices, child: const Text('Buscar otra vez')),
      ],
      _ => const [],
    };
  }
}
