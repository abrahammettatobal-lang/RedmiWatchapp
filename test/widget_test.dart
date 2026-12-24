import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:metta_watch/app/session.dart';
import 'package:metta_watch/data/database.dart';
import 'package:metta_watch/remote/discovery.dart';
import 'package:metta_watch/remote/hub_server.dart';
import 'package:metta_watch/services/prefs.dart';
import 'package:metta_watch/ui/app.dart';
import 'package:metta_watch/ui/pages/panel_connect_page.dart';

Future<WatchSession> _session(WidgetTester tester, {bool simulator = false, AppRole? role}) async {
  late WatchSession s;
  await tester.runAsync(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    await initializeDateFormatting('es');
    s = WatchSession(
      prefs: await AppPrefs.load(),
      db: AppDatabase(NativeDatabase.memory()),
      startHub: false,
      role: role,
      secrets: MemorySecretStore(),
    );
    await s.init();
    if (simulator) await s.useSimulator(true);
  });
  return s;
}

/// Drift schedules stream clean-up on the test's fake clock, so the clock
/// has to move for close() to finish.
Future<void> _close(WidgetTester tester, WatchSession s) async {
  await tester.pumpWidget(const SizedBox());
  await tester.runAsync(s.disconnect);
  await tester.pump(const Duration(seconds: 1));
  final closing = s.db.close();
  await tester.pump(const Duration(seconds: 1));
  await tester.runAsync(() => closing);
}

void main() {
  testWidgets('shows the connect screen when no watch is paired', (tester) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final s = await _session(tester);
    await tester.pumpWidget(MettaApp(session: s));
    await tester.pump();
    expect(find.text('Conecta tu Redmi Watch 6'), findsOneWidget);
    expect(find.text('Probar con el reloj simulado'), findsOneWidget);
    await _close(tester, s);
  });

  testWidgets('on the PC the first screen pairs with the phone', (tester) async {
    PanelConnectPage.discover = () async => [
      const DiscoveryAnswer(id: 'x', name: 'Redmi Note de Abraham', port: 47820, host: '192.168.1.20'),
    ];
    addTearDown(() => PanelConnectPage.discover = discoverHubs);
    tester.view.physicalSize = const Size(1000, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final s = await _session(tester, role: AppRole.panel);
    await tester.pumpWidget(MettaApp(session: s));
    await tester.pump();
    await tester.pump();
    expect(find.text('Conecta esta PC con tu teléfono'), findsOneWidget);
    expect(find.text('Redmi Note de Abraham'), findsOneWidget);
    await tester.tap(find.text('Emparejar'));
    await tester.pump();
    expect(find.textContaining('El código tiene 12 letras'), findsOneWidget);
    await _close(tester, s);
  });

  testWidgets('with the simulator every screen opens without errors', (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final s = await _session(tester, simulator: true);
    expect(s.state.ready, isTrue);
    await tester.pumpWidget(MettaApp(session: s));
    await tester.pump();
    for (final label in [
      'Notificaciones',
      'Salud',
      'Alarmas',
      'Apps y carátulas',
      'Clima y música',
      'Agenda y contactos',
      'Panel de PC',
      'Ajustes',
      'Registro',
      'Inicio',
    ]) {
      await tester.tap(find.descendant(of: find.byKey(HomeShell.sideIndexKey), matching: find.text(label)));
      await tester.pump();
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump();
      expect(tester.takeException(), isNull, reason: label);
    }
    await _close(tester, s);
  });

  testWidgets('narrow window uses the bottom bar and "Más"', (tester) async {
    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // The test font draws every letter as a full square, so long drawer
    // labels overflow here though they fit with real fonts.
    final previous = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) previous?.call(d);
    };
    addTearDown(() => FlutterError.onError = previous);
    final s = await _session(tester, simulator: true);
    await tester.pumpWidget(MettaApp(session: s));
    await tester.pump();
    expect(find.byKey(HomeShell.sideIndexKey), findsNothing);
    expect(find.byType(NavigationBar), findsOneWidget);
    await tester.tap(find.text('Más'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Panel de PC'), findsOneWidget);
    await tester.tap(find.text('Ajustes'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Ajustes'), findsWidgets);
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump();
    expect(tester.takeException(), isNull);
    await _close(tester, s);
  });
}
