// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';

import '../app/brand.dart';
import '../app/session.dart';
import 'pages/alarms_page.dart';
import 'pages/calendar_contacts_page.dart';
import 'pages/connect_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/devtools_page.dart';
import 'pages/health_page.dart';
import 'pages/hub_page.dart';
import 'pages/installer_page.dart';
import 'pages/notifications_page.dart';
import 'pages/pc_page.dart';
import 'pages/settings_page.dart';
import 'pages/weather_media_page.dart';
import 'theme.dart';
import 'update_ui.dart';
import 'widgets.dart';

/// Gives every screen the session.
class SessionScope extends InheritedNotifier<WatchSession> {
  const SessionScope({super.key, required WatchSession session, required super.child}) : super(notifier: session);

  static WatchSession of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<SessionScope>()!.notifier!;
}

class MettaApp extends StatelessWidget {
  const MettaApp({super.key, required this.session});
  final WatchSession session;

  @override
  Widget build(BuildContext context) {
    return SessionScope(
      session: session,
      child: MaterialApp(
        title: appName,
        debugShowCheckedModeBanner: false,
        locale: const Locale('es'),
        supportedLocales: const [Locale('es'), Locale('en')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: ZTheme.light(),
        darkTheme: ZTheme.dark(),
        home: const HomeShell(),
      ),
    );
  }
}

class _Dest {
  const _Dest(this.label, this.icon, this.builder);
  final String label;
  final IconData icon;
  final Widget Function() builder;
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  /// The desktop menu, for tests.
  static const sideIndexKey = ValueKey('side-index');
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> with WidgetsBindingObserver {
  int _index = 0;
  bool _checkedUpdates = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final now = WidgetsBinding.instance.lifecycleState;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) SessionScope.of(context).setAppVisible(now == null || now == AppLifecycleState.resumed);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_checkedUpdates || !updatesSupported) return;
    _checkedUpdates = true;
    Future<void>.delayed(const Duration(seconds: 8), _autoUpdate);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (mounted) SessionScope.of(context).setAppVisible(state == AppLifecycleState.resumed);
    if (state == AppLifecycleState.resumed && updatesSupported) _autoUpdate();
  }

  void _autoUpdate() {
    if (!mounted || !SessionScope.of(context).prefs.autoUpdateCheck) return;
    autoUpdate(context);
  }

  static List<_Dest> _destsFor(WatchSession s) => [
    _Dest('Inicio', Icons.watch_outlined, () => const DashboardPage()),
    _Dest('Notificaciones', Icons.notifications_none, () => const NotificationsPage()),
    _Dest('Salud', Icons.favorite_border, () => const HealthPage()),
    _Dest('Alarmas', Icons.alarm, () => const AlarmsPage()),
    _Dest('Apps y carátulas', Icons.apps_outlined, () => const InstallerPage()),
    _Dest('Clima y música', Icons.wb_sunny_outlined, () => const WeatherMediaPage()),
    _Dest('Agenda y contactos', Icons.contacts_outlined, () => const CalendarContactsPage()),
    if (s.isPanel)
      _Dest('Funciones de PC', Icons.computer_outlined, () => const PcPage())
    else
      _Dest('Panel de PC', Icons.computer_outlined, () => const HubPage()),
    _Dest('Ajustes', Icons.settings_outlined, () => const SettingsPage()),
    _Dest('Registro', Icons.terminal, () => const DevtoolsPage()),
  ];

  /// On a phone the first four screens sit in the bottom bar; the rest open
  /// from "Más".
  static const _barCount = 4;

  @override
  Widget build(BuildContext context) {
    final session = SessionScope.of(context);
    if (!session.state.paired) return const ConnectPage();
    final dests = _destsFor(session);
    if (_index >= dests.length) _index = 0;
    final wide = MediaQuery.sizeOf(context).width >= 840;
    final page = KeyedSubtree(key: ValueKey(_index), child: dests[_index].builder());
    if (wide) {
      return Scaffold(
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SideIndex(
              key: HomeShell.sideIndexKey,
              dests: dests,
              selected: _index,
              onSelect: (i) => setState(() => _index = i),
            ),
            Expanded(child: page),
          ],
        ),
      );
    }
    final inBar = _index < _barCount;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 18,
        title: Row(children: [const BrandMark(size: 26), const SizedBox(width: 10), Text(dests[_index].label)]),
        actions: const [StatusPill(compact: true), SizedBox(width: 8)],
      ),
      body: page,
      bottomNavigationBar: NavigationBar(
        selectedIndex: inBar ? _index : _barCount,
        onDestinationSelected: (i) {
          if (i < _barCount) {
            setState(() => _index = i);
          } else {
            _openMore(context, dests);
          }
        },
        destinations: [
          for (final d in dests.take(_barCount)) NavigationDestination(icon: Icon(d.icon), label: _short(d.label)),
          NavigationDestination(icon: const Icon(Icons.more_horiz), label: inBar ? 'Más' : _short(dests[_index].label)),
        ],
      ),
    );
  }

  static String _short(String label) => switch (label) {
    'Notificaciones' => 'Avisos',
    _ => label.split(' ').first,
  };

  Future<void> _openMore(BuildContext context, List<_Dest> dests) async {
    final picked = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      builder: (c) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 12),
          children: [
            for (var i = _barCount; i < dests.length; i++)
              ListTile(
                leading: Icon(dests[i].icon),
                title: Text(dests[i].label),
                trailing: Text((i + 1).toString().padLeft(2, '0'), style: ZTheme.readout(c)),
                selected: i == _index,
                onTap: () => Navigator.pop(c, i),
              ),
          ],
        ),
      ),
    );
    if (picked != null && mounted) setState(() => _index = picked);
  }
}

/// The desktop menu: a numbered index like a manual's table of contents,
/// with the watch's state at the bottom.
class _SideIndex extends StatelessWidget {
  const _SideIndex({super.key, required this.dests, required this.selected, required this.onSelect});
  final List<_Dest> dests;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final session = SessionScope.of(context);
    final s = session.state;
    final (color, phaseText) = phaseLook(context, s);
    return Container(
      width: 248,
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        border: Border(right: BorderSide(color: cs.outlineVariant)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Row(
                children: [
                  const BrandMark(size: 34),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(appName, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                        Text(session.isPanel ? 'PANEL DE PC' : 'CONEXIÓN DIRECTA', style: ZTheme.label(context)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: cs.outlineVariant),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (var i = 0; i < dests.length; i++)
                    _IndexEntry(number: i + 1, dest: dests[i], selected: i == selected, onTap: () => onSelect(i)),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(14, 8, 14, 16),
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              decoration: BoxDecoration(
                color: cs.surfaceContainer,
                border: Border.all(color: cs.outlineVariant),
                borderRadius: BorderRadius.circular(ZTheme.radius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          s.ready ? phaseText : phaseText.split('\n').first,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: t.labelLarge,
                        ),
                      ),
                    ],
                  ),
                  if (s.battery != null) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text('BATERÍA', style: ZTheme.label(context)),
                        const Spacer(),
                        Text(
                          '${s.battery!.percent}%${s.battery!.charging ? ' ⚡' : ''}',
                          style: ZTheme.readout(context, color: cs.onSurface),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(1),
                      child: LinearProgressIndicator(
                        value: s.battery!.percent / 100,
                        color: s.battery!.percent <= 15 ? cs.error : cs.onSurface,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IndexEntry extends StatelessWidget {
  const _IndexEntry({required this.number, required this.dest, required this.selected, required this.onTap});
  final int number;
  final _Dest dest;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      child: Material(
        color: selected ? cs.surfaceContainer : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ZTheme.radius),
          side: BorderSide(color: selected ? cs.outlineVariant : Colors.transparent),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Row(
            children: [
              Container(width: 3, height: 40, color: selected ? cs.tertiary : Colors.transparent),
              const SizedBox(width: 11),
              Icon(dest.icon, size: 19, color: selected ? cs.onSurface : cs.onSurfaceVariant),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  dest.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.bodyMedium?.copyWith(
                    color: selected ? cs.onSurface : cs.onSurfaceVariant,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
              Text(
                number.toString().padLeft(2, '0'),
                style: ZTheme.readout(context, color: selected ? cs.tertiary : cs.outline),
              ),
              const SizedBox(width: 12),
            ],
          ),
        ),
      ),
    );
  }
}

(Color, String) phaseLook(BuildContext context, SessionState s) {
  final cs = Theme.of(context).colorScheme;
  return switch (s.phase) {
    _ when s.ready => (
      Theme.of(context).brightness == Brightness.dark ? const Color(0xFF5DBB7E) : const Color(0xFF2B7A4B),
      s.simulator ? 'Conectado al simulador' : 'Conectado',
    ),
    _ when s.phase.name == 'failed' => (cs.error, s.error ?? 'Sin conexión'),
    _ when s.phase.name == 'idle' => (cs.outline, 'Desconectado'),
    _ => (
      Theme.of(context).brightness == Brightness.dark ? const Color(0xFFE0A93C) : const Color(0xFFB27A0C),
      'Conectando…',
    ),
  };
}
