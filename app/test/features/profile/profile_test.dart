import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

Map<String, dynamic> _frozen() {
  final m = Map<String, dynamic>.from(fx('membership') as Map);
  m['freeze'] = Map<String, dynamic>.from(fx('freeze_preview') as Map)
    ..['id'] = 3
    ..['months'] = 2
    ..['back_on_label'] = '1 March'
    ..['range_label'] = '1 Jan – 1 Mar'
    ..['first_payment_back_label'] = '£34.99 on 1 March';
  return m;
}

void main() {
  testWidgets('profile shows the member, plan and manage rows', (tester) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/profile',
    );
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('alex@example.com · JD 1048 2231'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Need a break?'), findsOneWidget);
    expect(find.text('ALEX-7Q2K'), findsOneWidget);
    expect(find.text('Change plan'), findsOneWidget);
  });

  testWidgets('freezing for 3 months books it and shows the summary', (
    tester,
  ) async {
    var booked = false;
    final h = await pumpApp(
      tester,
      api: fixtureApi((o) {
        if (o.method == 'POST' && o.path == '/membership/freeze') {
          booked = true;
          return FakeReply(200, _frozen());
        }
        if (o.path == '/membership' && booked) {
          return FakeReply(200, _frozen());
        }
        return null;
      }),
      credentials: alexCreds,
      location: '/membership/freeze',
    );
    expect(find.text('Freeze for 2 months'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('3 months'));
    await tester.pumpAndSettle();
    expect(find.text('Freeze for 3 months'), findsOneWidget);
    await tester.tap(find.text('Freeze for 3 months'));
    await tester.pumpAndSettle();
    final post = h.adapter.requests.firstWhere(
      (r) => r.method == 'POST' && r.path == '/membership/freeze',
    );
    expect(jsonDecode(jsonEncode(post.data)), {'months': 3});
    expect(find.text('Freeze booked'), findsOneWidget);
    expect(find.text('£34.99 on 1 March'), findsOneWidget);
    expect(h.notifications.scheduled, isNotEmpty);
  });

  testWidgets('details saves only what changed', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'PATCH' && o.path == '/members/me'
            ? FakeReply(200, fx('member'))
            : null,
      ),
      credentials: alexCreds,
      location: '/profile/details',
    );
    await tester.enterText(
      find.widgetWithText(TextField, '12 Example Street, Wigan WN1 1AA'),
      '14 Example Street, Wigan WN1 1AA',
    );
    await tester.ensureVisible(find.text('Save changes'));
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    final patch = h.adapter.requests.firstWhere((r) => r.method == 'PATCH');
    expect(jsonDecode(jsonEncode(patch.data)), {
      'address': '14 Example Street, Wigan WN1 1AA',
    });
  });

  testWidgets('details shows server field errors', (tester) async {
    await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'PATCH'
            ? const FakeReply(422, {
                'error': {
                  'code': 'validation_error',
                  'message': 'Check the highlighted fields.',
                  'details': {
                    'fields': {'address': 'Enter your full address.'},
                  },
                },
              })
            : null,
      ),
      credentials: alexCreds,
      location: '/profile/details',
    );
    await tester.enterText(
      find.widgetWithText(TextField, '12 Example Street, Wigan WN1 1AA'),
      '1 A St',
    );
    await tester.ensureVisible(find.text('Save changes'));
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your full address.'), findsOneWidget);
  });

  testWidgets('change plan schedules the switch', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'POST' && o.path == '/membership/change-plan'
            ? FakeReply(
                200,
                Map<String, dynamic>.from(fx('membership') as Map)
                  ..['pending_plan'] = {
                    'plan': {'id': 'home', 'name': 'Wigan only'},
                    'from_date': '2027-01-01',
                    'label': 'Wigan only from 1 January',
                  },
              )
            : null,
      ),
      credentials: alexCreds,
      location: '/membership/change-plan',
    );
    expect(find.text('Current'), findsOneWidget);
    expect(find.text('Price set by your gym'), findsOneWidget);
    await tester.tap(find.text('Wigan only'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Switch to Wigan only'));
    await tester.pumpAndSettle();
    final post = h.adapter.requests.firstWhere(
      (r) => r.path == '/membership/change-plan',
    );
    expect(jsonDecode(jsonEncode(post.data)), {'plan_id': 'home'});
    expect(find.text('Switching to Wigan only from 1 January'), findsOneWidget);
  });
}
