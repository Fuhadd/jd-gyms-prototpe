import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:integration_test/integration_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:jd_gyms_concept/app.dart';
import 'package:jd_gyms_concept/core/config/env.dart';
import 'package:jd_gyms_concept/core/providers.dart';
import 'package:jd_gyms_concept/core/api/token_holder.dart';
import 'package:jd_gyms_concept/core/storage/local_store.dart';
import 'package:jd_gyms_concept/core/storage/secure_store.dart';

/// Runs on a simulator or emulator against the local API (`make api`):
/// sign in with the demo member, then visit Home, the pass, Classes and Profile.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> settle(WidgetTester tester, [int seconds = 2]) async {
    for (var i = 0; i < seconds * 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> waitFor(
    WidgetTester tester,
    Finder f, {
    int seconds = 15,
  }) async {
    for (var i = 0; i < seconds * 10; i++) {
      if (f.evaluate().isNotEmpty) return;
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(f, findsWidgets, reason: 'waited ${seconds}s');
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await settle(tester, 1);
    final f = find.text(text).last;
    await tester.ensureVisible(f);
    await settle(tester, 1);
    await tester.tap(f);
  }

  testWidgets('sign in and walk the main tabs against the local API', (
    tester,
  ) async {
    await Dio().post<void>('${Env.apiV1}/dev/reset');
    await Hive.initFlutter();
    await initializeDateFormatting('en_GB');
    final store = await LocalStore.open();
    final secure = MemorySecureStore();
    final tokens = TokenHolder(secure);
    await tokens.load();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          localStoreProvider.overrideWithValue(store),
          secureStoreProvider.overrideWithValue(secure),
          tokenHolderProvider.overrideWithValue(tokens),
        ],
        child: const JdGymsApp(),
      ),
    );

    await waitFor(tester, find.text('Email me a sign-in link'));
    expect(find.text(Env.unofficialLabel), findsOneWidget);
    await tapText(tester, 'Email me a sign-in link');
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'alex@example.com');
    await tapText(tester, 'Send link');
    await waitFor(tester, find.text('Open mail app'));
    await tapText(tester, 'Open mail app');
    await waitFor(tester, find.text('Sign in to JD Gyms Concept'));
    await tapText(tester, 'Sign in to JD Gyms Concept');

    await waitFor(tester, find.text('Tap to scan in'));
    expect(find.textContaining('Alex'), findsWidgets);

    await tapText(tester, 'Tap to scan in');
    await waitFor(tester, find.text('Entry pass'));
    await waitFor(tester, find.text('Alex Morgan'));
    await settle(tester);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await settle(tester);

    await tapText(tester, 'Classes');
    await waitFor(tester, find.textContaining('My bookings'));

    await tapText(tester, 'Profile');
    await waitFor(tester, find.textContaining('JD 1048 2231'));
    await tester.pumpWidget(const SizedBox());
    await settle(tester, 1);
  });
}
