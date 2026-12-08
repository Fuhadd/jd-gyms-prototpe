import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path_provider/path_provider.dart';

import 'app.dart';
import 'core/api/api_client.dart';
import 'core/api/token_holder.dart';
import 'core/device/device_info.dart';
import 'core/providers.dart';
import 'core/router/router.dart';
import 'core/session/session.dart';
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
  final start = await _debugStartRoute(tokens);
  runApp(
    ProviderScope(
      overrides: [
        localStoreProvider.overrideWithValue(store),
        secureStoreProvider.overrideWithValue(secure),
        tokenHolderProvider.overrideWithValue(tokens),
        if (start != null) startRouteProvider.overrideWithValue(start.route),
        if (start?.signedIn ?? false)
          lockOnStartProvider.overrideWithValue(false),
      ],
      child: const JdGymsApp(),
    ),
  );
}

/// In debug builds, opens the route written to `start_route.txt` in the app's documents
/// folder, then deletes the file. Lets screenshots start on any screen. A second line of
/// `@demo` first signs in as the demo member using the dev API's magic link; `@nolock`
/// skips the biometric lock.
Future<({String route, bool signedIn})?> _debugStartRoute(
  TokenHolder tokens,
) async {
  if (!kDebugMode) return null;
  try {
    final dir = await getApplicationDocumentsDirectory();
    final f = File('${dir.path}/start_route.txt');
    if (!f.existsSync()) return null;
    final lines = f.readAsLinesSync().map((l) => l.trim()).toList();
    f.deleteSync();
    final route = lines.isEmpty ? '' : lines.first;
    var signedIn = lines.contains('@nolock');
    if (lines.contains('@demo') && tokens.current == null) {
      final api = ApiClient(
        tokens: tokens,
        network: NetworkStatus(),
        forceOffline: () => false,
      );
      final link = await api.post(
        '/auth/magic-link',
        body: {'email': 'alex@example.com'},
      );
      final token = Uri.parse('${link['dev_link']}').queryParameters['token'];
      final r = await api.post(
        '/auth/verify',
        body: {'token': token, 'device': deviceInfo()},
      );
      await tokens.set(credentialsFromTokens(r as Map<String, dynamic>));
    }
    if (lines.contains('@demo')) signedIn = true;
    return route.startsWith('/') ? (route: route, signedIn: signedIn) : null;
  } on Exception {
    return null;
  }
}
