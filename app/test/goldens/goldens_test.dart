import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/app.dart';
import 'package:jd_gyms_concept/core/providers.dart';
import 'package:jd_gyms_concept/core/util/clock.dart';

import '../app_harness.dart';
import '../fixtures.dart';
import '../fonts.dart';

void main() {
  setUpAll(loadAppFonts);
  // A fixed morning on the day the fixtures were captured.
  setUp(() => setClock(() => DateTime(2026, 12, 8, 8, 30)));
  tearDown(() => setClock(null));

  const screens = {
    'home': '/home',
    'classes': '/classes',
    'pass': '/pass',
    'profile': '/profile',
  };
  for (final MapEntry(key: name, value: route) in screens.entries) {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      testWidgets('$name ${mode.name}', (tester) async {
        final h = await pumpApp(
          tester,
          api: fixtureApi(),
          credentials: alexCreds,
          location: route,
        );
        await h.container.read(appearanceProvider.notifier).set(mode);
        await tester.pumpAndSettle();
        await expectLater(
          find.byType(JdGymsApp),
          matchesGoldenFile('${name}_${mode.name}.png'),
        );
      });
    }
  }
}
