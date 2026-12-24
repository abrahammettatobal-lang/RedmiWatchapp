// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../app/brand.dart';
import '../app/session.dart';
import '../services/watch_api.dart';
import 'app.dart';
import 'theme.dart';

/// Scrollable page with a title, used by every screen. The title sits on a
/// hairline rule that starts with a short vermilion tick, like the index
/// mark on a dial.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.title, required this.children, this.actions = const [], this.subtitle});
  final String title;
  final String? subtitle;
  final List<Widget> children;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final wide = MediaQuery.sizeOf(context).width >= 840;
    final pad = wide ? 40.0 : 18.0;
    return SafeArea(
      child: Align(
        alignment: Alignment.topLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: ListView(
            padding: EdgeInsets.fromLTRB(pad, wide ? 36 : 18, pad, 48),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: (wide ? t.headlineMedium : t.headlineSmall)?.copyWith(color: cs.onSurface)),
                        if (subtitle != null) ...[
                          const SizedBox(height: 6),
                          Text(subtitle!, style: t.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                        ],
                      ],
                    ),
                  ),
                  if (actions.isNotEmpty) ...[
                    const SizedBox(width: 16),
                    Wrap(spacing: 8, runSpacing: 8, children: actions),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              const TickRule(),
              SizedBox(height: wide ? 28 : 20),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

/// A hairline rule that starts with a short accent tick.
class TickRule extends StatelessWidget {
  const TickRule({super.key, this.tick = 36});
  final double tick;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      height: 3,
      child: Stack(
        children: [
          Positioned(left: 0, right: 0, top: 1, child: Container(height: 1, color: cs.outlineVariant)),
          Positioned(
            left: 0,
            top: 0,
            child: Container(width: tick, height: 3, color: cs.tertiary),
          ),
        ],
      ),
    );
  }
}

/// A small mono label above a block, followed by a rule to the right edge,
/// like a heading on a printed form.
class BlockLabel extends StatelessWidget {
  const BlockLabel(this.text, {super.key, this.trailing});
  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
      child: RuledHeading(
        trailing: trailing,
        child: Text(text.toUpperCase(), style: ZTheme.label(context).copyWith(color: cs.onSurface)),
      ),
    );
  }
}

/// A heading set over a hairline that runs to the right edge: the heading
/// sits on a patch of page color, so the rule shows only after it. Long
/// headings wrap instead of overflowing.
class RuledHeading extends StatelessWidget {
  const RuledHeading({super.key, required this.child, this.leading, this.trailing});
  final Widget child;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg = Theme.of(context).scaffoldBackgroundColor;
    return Row(
      children: [
        Expanded(
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Positioned(left: 0, right: 0, child: Container(height: 1, color: cs.outlineVariant)),
              Container(
                color: bg,
                padding: const EdgeInsets.only(right: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (leading != null) ...[leading!, const SizedBox(width: 12)],
                    Flexible(child: child),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!],
      ],
    );
  }
}

/// A titled panel of rows. Rows are separated by hairlines, so settings read
/// like a printed table rather than a stack of cards.
class Section extends StatelessWidget {
  const Section({super.key, required this.title, required this.children, this.subtitle});
  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final rows = <Widget>[];
    for (final c in children) {
      if (rows.isNotEmpty && _separated(c)) rows.add(Divider(height: 1, indent: 18, color: cs.outlineVariant));
      rows.add(c);
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlockLabel(title),
          if (subtitle != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 12),
              child: Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
          DecoratedBox(
            decoration: BoxDecoration(
              color: cs.surfaceContainer,
              border: Border.all(color: cs.outlineVariant),
              borderRadius: BorderRadius.circular(ZTheme.radius),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(ZTheme.radius),
              child: Material(
                type: MaterialType.transparency,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Rows that get a hairline above them; spacers and empty boxes don't.
  static bool _separated(Widget w) =>
      w is ListTile || w is SwitchListTile || w is CheckboxListTile || w is RadioListTile || w is ExpansionTile;
}

/// A panel of page paper with a hairline border. Rows inside keep their tap
/// ripples, which a plain colored box would hide.
class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.padding});
  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ZTheme.radius),
        side: BorderSide(color: cs.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: padding == null ? child : Padding(padding: padding!, child: child),
    );
  }
}

/// Something to fix, as a panel with a red edge on the left.
class Notice extends StatelessWidget {
  const Notice({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Material(
        color: cs.surfaceContainer,
        shape: Border(left: BorderSide(color: cs.error, width: 3)),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }
}

/// Connection state as a small dot and a word.
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final s = SessionScope.of(context).state;
    final (color, text) = phaseLook(context, s);
    final cs = Theme.of(context).colorScheme;
    final dot = Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
    if (compact) {
      return Tooltip(
        message: text,
        child: Padding(padding: const EdgeInsets.all(8), child: dot),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: cs.outlineVariant),
        borderRadius: BorderRadius.circular(ZTheme.radius),
        color: cs.surfaceContainer,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          dot,
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ZTheme.readout(context, color: cs.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}

/// A square "device key": an icon above a short label, for the main actions.
class KeyButton extends StatelessWidget {
  const KeyButton({super.key, required this.icon, required this.label, this.onPressed, this.busy = false});
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final enabled = onPressed != null && !busy;
    return SizedBox(
      width: 112,
      height: 92,
      child: Material(
        color: cs.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ZTheme.radius),
          side: BorderSide(color: cs.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onPressed : null,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                busy
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : Icon(icon, size: 20, color: enabled ? cs.onSurface : cs.outline),
                const Spacer(),
                Text(
                  label,
                  maxLines: 2,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: enabled ? cs.onSurface : cs.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A watch-dial gauge: 60 tick marks around a circle, lit up to [progress],
/// with the figure in the middle.
class DialGauge extends StatelessWidget {
  const DialGauge({super.key, required this.progress, required this.child, this.size = 220, this.color});
  final double? progress;
  final Widget child;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _DialPainter(
          progress: progress ?? 0,
          lit: color ?? cs.tertiary,
          dim: cs.outlineVariant,
          major: cs.outline,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter({required this.progress, required this.lit, required this.dim, required this.major});
  final double progress;
  final Color lit;
  final Color dim;
  final Color major;

  @override
  void paint(Canvas canvas, Size size) {
    const ticks = 60;
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    final on = (progress.clamp(0.0, 1.0) * ticks).round();
    for (var i = 0; i < ticks; i++) {
      final big = i % 5 == 0;
      final a = -math.pi / 2 + i * 2 * math.pi / ticks;
      final outer = r - 2;
      final inner = r - (big ? 16 : 10);
      final p = Paint()
        ..strokeWidth = big ? 3 : 2
        ..strokeCap = StrokeCap.butt
        ..color = i < on ? lit : (big ? major : dim);
      canvas.drawLine(
        c + Offset(math.cos(a) * inner, math.sin(a) * inner),
        c + Offset(math.cos(a) * outer, math.sin(a) * outer),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_DialPainter o) => o.progress != progress || o.lit != lit || o.dim != dim || o.major != major;
}

/// One reading: a small ink square and label, the figure and its unit.
class Readout extends StatelessWidget {
  const Readout({super.key, required this.label, required this.value, this.unit, this.metric, this.size = 28});
  final String label;
  final String value;
  final String? unit;
  final Metric? metric;
  final double size;

  @override
  Widget build(BuildContext context) {
    final m = metric;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            if (m != null) ...[
              Container(width: 7, height: 7, color: ZTheme.metric(context, m)),
              const SizedBox(width: 7),
            ],
            Flexible(
              child: Text(
                label.toUpperCase(),
                style: ZTheme.label(context),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: ZTheme.figure(context, size: size)),
              if (unit != null && value != '—') ...[
                const SizedBox(width: 5),
                Text(unit!, style: ZTheme.readout(context)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// A numbered step heading: "01  Empareja el reloj", with a rule after it.
class StepHeader extends StatelessWidget {
  const StepHeader({super.key, required this.number, required this.title, this.trailing});
  final int number;
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: RuledHeading(
        leading: Text(number.toString().padLeft(2, '0'), style: ZTheme.readout(context, color: cs.tertiary)),
        trailing: trailing,
        child: Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

/// The first screen's frame: brand on top, a title and the steps.
class SetupFrame extends StatelessWidget {
  const SetupFrame({super.key, required this.title, required this.intro, required this.children});
  final String title;
  final String intro;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 36, 24, 40),
              shrinkWrap: true,
              children: [
                Row(
                  children: [
                    const BrandMark(size: 32),
                    const SizedBox(width: 12),
                    Text(appName.toUpperCase(), style: ZTheme.label(context).copyWith(color: cs.onSurface)),
                  ],
                ),
                const SizedBox(height: 32),
                Text(title, style: t.headlineMedium),
                const SizedBox(height: 10),
                Text(intro, style: t.bodyLarge?.copyWith(color: cs.onSurfaceVariant)),
                const SizedBox(height: 18),
                const TickRule(),
                const SizedBox(height: 28),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// An error as a ruled note with a red edge, not loose red text.
class ErrorNote extends StatelessWidget {
  const ErrorNote(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        border: Border(left: BorderSide(color: cs.error, width: 3)),
      ),
      child: Text(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.onSurface)),
    );
  }
}

/// Shown instead of a feature when the watch is not connected.
class NeedsWatch extends StatelessWidget {
  const NeedsWatch({super.key});
  @override
  Widget build(BuildContext context) {
    final s = SessionScope.of(context);
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 12, 16),
      child: Row(
        children: [
          Icon(Icons.watch_off_outlined, color: cs.onSurfaceVariant),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('El reloj no está conectado', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  s.state.error ?? 'Acércalo y revisa que el Bluetooth esté encendido.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          OutlinedButton(onPressed: s.connect, child: const Text('Reintentar')),
        ],
      ),
    );
  }
}

/// Runs [action] and shows the result or the error in a snackbar.
/// Windows: switches between connecting to the watch directly ([direct])
/// and controlling it through the phone, then opens the app again.
Future<void> switchPcMode(BuildContext context, {required bool direct}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(direct ? '¿Conectar el reloj directo a esta PC?' : '¿Conectar esta PC con tu teléfono?'),
      content: Text(
        direct
            ? 'La PC habla con el reloj por Bluetooth, sin el teléfono. Antes desconecta el reloj en la app del '
                  'teléfono, porque el reloj solo acepta una conexión. La app se vuelve a abrir.'
            : 'La PC deja de hablar con el reloj y lo controla a través del teléfono. La app se vuelve a abrir.',
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Cambiar')),
      ],
    ),
  );
  if (ok != true || !context.mounted) return;
  final s = context.session;
  await s.disconnect();
  s.prefs.pcDirect = direct;
  await restartApp();
}

Future<void> runWithFeedback(BuildContext context, Future<void> Function() action, {String? done}) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
    if (done != null) messenger.showSnackBar(SnackBar(content: Text(done)));
  } on WatchException catch (e) {
    messenger.showSnackBar(SnackBar(content: Text(e.message)));
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text('Algo falló: $e')));
  }
}

extension SessionX on BuildContext {
  WatchSession get session => SessionScope.of(this);
}

/// A file the user picked: its name and bytes.
typedef PickedFile = ({String name, String? path, Uint8List bytes});

Future<PickedFile?> pickOneFile({List<String>? extensions, String? title}) async {
  final files = await FilePicker.pickFiles(
    dialogTitle: title,
    type: extensions == null ? FileType.any : FileType.custom,
    allowedExtensions: extensions,
  );
  if (files.isEmpty) return null;
  final f = files.first;
  return (name: f.name, path: f.path, bytes: await f.readAsBytes());
}

/// Asks where to save and writes the bytes. Returns false if the user cancelled.
Future<bool> saveBytes(String fileName, Uint8List bytes, {String mime = 'application/octet-stream'}) async {
  final uri = await FilePicker.saveFile(fileName: fileName, bytes: bytes, mimeType: mime);
  return uri != null;
}

Future<void> saveText(BuildContext context, String fileName, String text, String mime) async {
  try {
    final ok = await saveBytes(fileName, Uint8List.fromList(utf8.encode(text)), mime: mime);
    if (ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Guardé $fileName')));
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('No pude guardar: $e')));
    }
  }
}

/// The Zinarix "Z" on its black tile.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 40});
  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
    brandMark,
    width: size,
    height: size,
    filterQuality: FilterQuality.medium,
    errorBuilder: (_, _, _) => Icon(Icons.watch, size: size),
  );
}
