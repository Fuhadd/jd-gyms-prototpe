import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/widgets/motion.dart';

import '../app_harness.dart';
import '../fixtures.dart';
import '../fonts.dart';

const _routes = [
  '/home',
  '/pass',
  '/classes',
  '/bookings',
  '/progress',
  '/rewards',
  '/profile',
  '/profile/details',
  '/payments',
  '/settings',
  '/notifications',
  '/gyms/wigan',
  '/help',
  '/membership/freeze',
  '/membership/cancel',
  '/beyond',
  '/beyond/alerts',
  '/demo',
];

void main() {
  setUpAll(loadAppFonts);
  for (final route in _routes) {
    testWidgets('$route works at 130% text with 44pt labelled targets', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final handle = tester.ensureSemantics();
      await pumpApp(
        tester,
        api: fixtureApi(),
        credentials: alexCreds,
        location: route,
      );
      // Layout overflows surface as exceptions.
      expect(tester.takeException(), isNull);
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });
  }

  testWidgets('reduce motion turns animations off', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: Builder(
          builder: (c) {
            ctx = c;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(Motion.reduced(ctx), isTrue);
    expect(Motion.of(ctx), Duration.zero);
  });
}
