import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/device/screen_light.dart';
import 'package:jd_gyms_concept/features/pass/domain/pass_codes.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

void main() {
  group('offline codes match the API', () {
    const secret =
        '1111111111111111111111111111111111111111111111111111111111111111';
    test('QR code test vector', () {
      expect(
        PassCodes.offlineCode(secret, 7, 59889031),
        'o1.7.59889031.ca86269372d5ac7a40e3',
      );
    });
    test('PIN test vector', () {
      expect(PassCodes.pin(secret, 59889031), '585305');
    });
    test('steps are 30 seconds and count down', () {
      final at = DateTime.utc(2026, 12, 8, 12, 0, 6);
      expect(PassCodes.step(at), at.millisecondsSinceEpoch ~/ 30000);
      expect(PassCodes.secondsLeft(at), 24);
    });
  });

  testWidgets('pass brightens the screen and shows the online code', (
    tester,
  ) async {
    final light = FakeScreenLight();
    final fresh = Map<String, dynamic>.from(fx('pass') as Map)
      ..['expires_at'] = DateTime.now()
          .toUtc()
          .add(const Duration(seconds: 20))
          .toIso8601String();
    await pumpApp(
      tester,
      api: fixtureApi((o) => o.path == '/pass' ? FakeReply(200, fresh) : null),
      credentials: alexCreds,
      location: '/pass',
      overrides: [screenLightProvider.overrideWithValue(light)],
    );
    expect(light.bright, isTrue);
    final qr = tester.widget<QrImageView>(find.byType(QrImageView).last);
    expect(qr, isNotNull);
    expect(find.textContaining('New code in'), findsOneWidget);
    expect(find.text('Offline ready'), findsOneWidget);
    expect(find.text('PLUS+ · Wigan · any of 100+ gyms'), findsOneWidget);
    await tester.tap(find.text('Show PIN instead'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Entry PIN'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp(r'^PIN \d \d \d \d \d \d$')),
      findsOneWidget,
    );
  });

  testWidgets('pass falls back to the offline code without signal', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/home',
    );
    h.adapter.offline = true;
    h.router.push('/pass');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Offline code'), findsOneWidget);
    expect(find.textContaining('New code in'), findsOneWidget);
  });

  testWidgets('a frozen membership pauses the pass', (tester) async {
    await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.path == '/pass'
            ? FakeReply(
                403,
                apiError(
                  'membership_frozen',
                  'Your membership is frozen, so your pass is paused.',
                ),
              )
            : null,
      ),
      credentials: alexCreds,
      location: '/pass',
    );
    expect(find.text('Pass paused'), findsOneWidget);
    expect(find.text('Manage your freeze'), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
