import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path_provider/path_provider.dart';

import 'app.dart';
import 'core/api/token_holder.dart';
import 'core/providers.dart';
import 'core/router/router.dart';
import 'core/storage/local_store.dart';
import 'core/storage/secure_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await initializeDateFormatting('en_GB');
  final store = await LocalStore.open();
  final secure = DeviceSecureStore();
  final tokens = TokenHolder(secure);
  await tokens.load();
  final start = await _debugStartRoute();
  runApp(
    ProviderScope(
      overrides: [
        localStoreProvider.overrideWithValue(store),
        secureStoreProvider.overrideWithValue(secure),
        tokenHolderProvider.overrideWithValue(tokens),
        if (start != null) startRouteProvider.overrideWithValue(start),
      ],
      child: const JdGymsApp(),
    ),
  );
}

/// In debug builds, opens the route written to `start_route.txt` in the app's documents
/// folder, then deletes the file. Lets screenshots start on any screen.
Future<String?> _debugStartRoute() async {
  if (!kDebugMode) return null;
  try {
    final dir = await getApplicationDocumentsDirectory();
    final f = File('${dir.path}/start_route.txt');
    if (!f.existsSync()) return null;
    final route = f.readAsStringSync().trim();
    f.deleteSync();
    return route.startsWith('/') ? route : null;
  } on Exception {
    return null;
  }
}
