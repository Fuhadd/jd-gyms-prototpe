import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app.dart';
import 'core/api/token_holder.dart';
import 'core/providers.dart';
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
  runApp(
    ProviderScope(
      overrides: [
        localStoreProvider.overrideWithValue(store),
        secureStoreProvider.overrideWithValue(secure),
        tokenHolderProvider.overrideWithValue(tokens),
      ],
      child: const JdGymsApp(),
    ),
  );
}
