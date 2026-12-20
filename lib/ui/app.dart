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
    _Dest('Inicio', Icons.watch, () => const DashboardPage()),
    _Dest('Notificaciones', Icons.notifications, () => const NotificationsPage()),
    _Dest('Salud', Icons.favorite, () => const HealthPage()),
    _Dest('Alarmas', Icons.alarm, () => const AlarmsPage()),
    _Dest('Apps y carátulas', Icons.apps, () => const InstallerPage()),
    _Dest('Clima y música', Icons.wb_sunny, () => const WeatherMediaPage()),
    _Dest('Agenda y contactos', Icons.contacts, () => const CalendarContactsPage()),
    if (s.isPanel)
      _Dest('Funciones de PC', Icons.computer, () => const PcPage())
    else
      _Dest('Panel de PC', Icons.computer, () => const HubPage()),
    _Dest('Ajustes', Icons.settings, () => const SettingsPage()),
    _Dest('Registro', Icons.terminal, () => const DevtoolsPage()),
  ];

  @override
  Widget build(BuildContext context) {
    final session = SessionScope.of(context);
    if (!session.state.paired) return const ConnectPage();
    final dests = _destsFor(session);
    if (_index >= dests.length) _index = 0;
    final wide = MediaQuery.sizeOf(context).width >= 840;
    final page = dests[_index].builder();
    if (wide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              labelType: NavigationRailLabelType.all,
              leading: const Column(
                children: [
                  Padding(padding: EdgeInsets.fromLTRB(8, 12, 8, 4), child: BrandMark(size: 40)),
                  Padding(padding: EdgeInsets.all(8), child: _StatusDot()),
                ],
              ),
              destinations: [
                for (final d in dests) NavigationRailDestination(icon: Icon(d.icon), label: Text(d.label)),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: page),
          ],
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(dests[_index].label), actions: const [_StatusDot(), SizedBox(width: 12)]),
      drawer: NavigationDrawer(
        selectedIndex: _index,
        onDestinationSelected: (i) {
          setState(() => _index = i);
          Navigator.pop(context);
        },
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 16, 16, 12),
            child: Row(
              children: [
                BrandMark(size: 36),
                SizedBox(width: 12),
                Text(appName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          for (final d in dests) NavigationDrawerDestination(icon: Icon(d.icon), label: Text(d.label)),
        ],
      ),
      body: page,
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot();
  @override
  Widget build(BuildContext context) {
    final s = SessionScope.of(context).state;
    final (color, text) = phaseLook(context, s);
    return Tooltip(
      message: text,
      child: Icon(Icons.circle, size: 14, color: color),
    );
  }
}

(Color, String) phaseLook(BuildContext context, SessionState s) {
  final cs = Theme.of(context).colorScheme;
  return switch (s.phase) {
    _ when s.ready => (const Color(0xFF2F9E5B), s.simulator ? 'Conectado al simulador' : 'Conectado'),
    _ when s.phase.name == 'failed' => (cs.error, s.error ?? 'Sin conexión'),
    _ when s.phase.name == 'idle' => (cs.outline, 'Desconectado'),
    _ => (const Color(0xFFD08A1E), 'Conectando…'),
  };
}
