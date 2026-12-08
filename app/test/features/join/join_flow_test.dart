import 'package:dio/dio.dart' show RequestOptions;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/providers.dart';
import 'package:jd_gyms_concept/core/session/session.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

FakeReply? joinApi(RequestOptions o) {
  if (o.method == 'POST' && o.path == '/members') {
    final pay = (o.data as Map)['payment'] as Map;
    if ('${pay['card_number']}'.endsWith('0002')) {
      return FakeReply(
        402,
        apiError(
          'payment_declined',
          'Your bank declined this card. Try another.',
        ),
      );
    }
    return FakeReply(201, {
      'tokens': fx('tokens'),
      'member_number': 'JD 1234 5678',
      'plan_name': 'PLUS+',
      'home_gym': 'Wigan',
      'paid_today': {'pence': 3499, 'display': '£34.99'},
      'next_payment': {'pence': 3499, 'display': '£34.99'},
      'next_payment_date': '2027-01-07',
      'next_payment_label': '£34.99 on 7 January',
    });
  }
  return null;
}

Future<void> fillDetails(WidgetTester tester) async {
  final fields = find.byType(TextField);
  await tester.enterText(fields.at(0), 'Sam Taylor');
  await tester.enterText(fields.at(1), 'sam@example.com');
  await tester.enterText(fields.at(2), '07700900123');
  await tester.enterText(fields.at(3), '14031994');
  await tester.pump();
}

Future<void> payWithCard(WidgetTester tester, String number) async {
  await tester.tap(find.text('Debit or credit card'));
  await tester.pumpAndSettle();
  final fields = find.byType(TextField);
  await tester.enterText(fields.at(0), number);
  await tester.enterText(fields.at(1), '0830');
  await tester.enterText(fields.at(2), '123');
  await tester.pump();
  await tester.ensureVisible(find.text('Join now · £34.99'));
  await tester.tap(find.text('Join now · £34.99'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('join: gym, plan, details, card payment, welcome and setup', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(joinApi),
      location: '/join',
    );
    expect(find.text('Choose your home gym'), findsOneWidget);
    expect(find.text('Continue with Wigan'), findsOneWidget);
    await tester.tap(find.text('Continue with Wigan'));
    await tester.pumpAndSettle();

    expect(find.text('£34.99'), findsOneWidget);
    expect(find.text('Price set by your gym'), findsOneWidget);
    await tester.tap(find.text('Wigan only'));
    await tester.pumpAndSettle();
    expect(find.text('Not in this prototype'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue with PLUS+'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(find.text('Enter your full name.'), findsOneWidget);
    await fillDetails(tester);
    expect(find.text('14 / 03 / 1994'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Check and pay'), findsOneWidget);
    await payWithCard(tester, '4000000000000002');
    expect(
      find.text('Your bank declined this card. Try another.'),
      findsOneWidget,
    );
    expect(h.container.read(sessionProvider).signedIn, isFalse);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '4242424242424242');
    await tester.ensureVisible(find.text('Join now · £34.99'));
    await tester.tap(find.text('Join now · £34.99'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Welcome to'), findsOneWidget);
    expect(find.text('Sam Taylor'), findsOneWidget);
    expect(find.text('£34.99 on 7 January'), findsOneWidget);
    expect(h.container.read(sessionProvider).signedIn, isTrue);

    await tester.tap(find.text('Set up Face ID and alerts'));
    await tester.pumpAndSettle();
    expect(find.text("Two taps and\nyou're set"), findsOneWidget);
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();
    final setup = h.adapter.requests.firstWhere(
      (r) => r.path == '/members/me/setup',
    );
    expect((setup.data as Map)['face_id'], isTrue);
    expect(h.notifications.permissionAsked, isTrue);
    expect(h.container.read(biometricsEnabledProvider), isTrue);
    expect(h.router.routerDelegate.currentConfiguration.uri.path, '/home');
  });

  testWidgets('join: wallet pay shows the simulated confirmation', (
    tester,
  ) async {
    await pumpApp(tester, api: fixtureApi(joinApi), location: '/join');
    await tester.tap(find.text('Continue with Wigan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue with PLUS+'));
    await tester.pumpAndSettle();
    await fillDetails(tester);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Google Pay'), findsOneWidget);
    await tester.tap(find.text('Join now · £34.99'));
    await tester.pumpAndSettle();
    expect(find.text('Simulated Google Pay'), findsOneWidget);
    await tester.tap(find.text('Pay £34.99'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Welcome to'), findsOneWidget);
  });
}
