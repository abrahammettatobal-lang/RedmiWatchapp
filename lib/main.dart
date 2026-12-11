// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Zinarix Watch: companion app for the Xiaomi Redmi Watch 6 on Windows and
// Android. Protocol code ported from Gadgetbridge (AGPL-3.0).

import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'app/session.dart';
import 'data/database.dart';
import 'services/prefs.dart';
import 'ui/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es');
  final prefs = await AppPrefs.load();
  final session = WatchSession(prefs: prefs, db: AppDatabase());
  await session.init();
  runApp(MettaApp(session: session));
}
