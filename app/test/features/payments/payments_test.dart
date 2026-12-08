import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/features/payments/data/payments_repository.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

const _failed = {
  'payment_id': 88,
  'amount': {'pence': 3499, 'display': '£34.99'},
  'date_label': '1 December',
  'pass_works_until_label': '8 December',
  'pass_works_until_short': '8 Dec',
  'method_label': 'Visa •••• 4821',
};

void main() {
  testWidgets('payments shows the next payment, method and history', (
    tester,
  ) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/payments',
    );
    expect(find.text('£34.99'), findsWidgets);
    expect(find.text('1 January'), findsOneWidget);
    expect(find.text('Visa •••• 4821'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Paid'), findsWidgets);
  });

  testWidgets('a receipt downloads and opens the share sheet', (tester) async {
    final dir = Directory.systemTemp.createTempSync('receipts');
    addTearDown(() => dir.deleteSync(recursive: true));
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.path.endsWith('/receipt') ? const FakeReply(200, 'PDF') : null,
      ),
      credentials: alexCreds,
      location: '/payments',
      overrides: [receiptDirProvider.overrideWithValue(() async => dir)],
    );
    final row = find.text('Paid').first;
    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(row);
    for (var i = 0; i < 60 && h.actions.files.isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(h.actions.files.single, endsWith('jd-gyms-receipt-8.pdf'));
  });

  testWidgets('a new card is saved and a declined card shows inline', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi((o) {
        if (o.method != 'PUT') return null;
        final body = o.data as Map;
        if ((body['card_number'] as String).endsWith('0002')) {
          return const FakeReply(402, {
            'error': {
              'code': 'payment_declined',
              'message': 'Your bank declined this card. Try another card.',
            },
          });
        }
        return const FakeReply(200, {
          'kind': 'card',
          'label': 'Visa •••• 4242',
          'brand': 'Visa',
          'last4': '4242',
          'expiry_label': '08/29',
        });
      }),
      credentials: alexCreds,
      location: '/payments/method',
    );
    await tester.tap(find.text('New card'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), '4000000000000002');
    await tester.enterText(find.byType(TextField).at(1), '0829');
    await tester.enterText(find.byType(TextField).at(2), '123');
    await tester.ensureVisible(find.text('Save payment method'));
    await tester.tap(find.text('Save payment method'));
    await tester.pumpAndSettle();
    expect(
      find.text('Your bank declined this card. Try another card.'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField).first, '4242424242424242');
    await tester.ensureVisible(find.text('Save payment method'));
    await tester.tap(find.text('Save payment method'));
    await tester.pumpAndSettle();
    final put = h.adapter.requests.lastWhere((r) => r.method == 'PUT');
    expect(jsonDecode(jsonEncode(put.data)), {
      'kind': 'card',
      'card_number': '4242424242424242',
      'exp_month': 8,
      'exp_year': 29,
      'cvc': '123',
    });
  });

  testWidgets('home shows a failed payment and retries it', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi((o) {
        if (o.path == '/membership') {
          return FakeReply(
            200,
            Map<String, dynamic>.from(fx('membership') as Map)
              ..['payment_failed'] = _failed,
          );
        }
        if (o.path == '/payments/retry') {
          final row = (fx('payments') as Map)['history'][0];
          return FakeReply(200, {
            'paid': row,
            'message': "Payment taken. You're all sorted.",
          });
        }
        return null;
      }),
      credentials: alexCreds,
      location: '/home',
    );
    expect(
      find.text("Your 1 December payment didn't go through"),
      findsOneWidget,
    );
    await tester.tap(find.text('Try £34.99 again now'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pay £34.99'));
    await tester.pumpAndSettle();
    expect(h.adapter.requests.any((r) => r.path == '/payments/retry'), isTrue);
    expect(find.text("Payment taken. You're all sorted."), findsOneWidget);
  });
}
