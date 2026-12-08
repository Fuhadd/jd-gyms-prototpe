import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

void main() {
  testWidgets('help shows top questions, filters and opens an answer', (
    tester,
  ) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/help',
    );
    expect(find.text('Top questions'), findsOneWidget);
    expect(find.text("The gate won't read my pass"), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'twice');
    await tester.pumpAndSettle();
    expect(find.text("I've been charged twice"), findsOneWidget);
    expect(find.text("The gate won't read my pass"), findsNothing);
    await tester.tap(find.text("I've been charged twice"));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('refund a duplicate straight away'),
      findsOneWidget,
    );
  });

  testWidgets('support chat sends a message and shows the refund card', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'POST' && o.path == '/support/messages'
            ? const FakeReply(201, {
                'messages': [
                  {
                    'id': 10,
                    'sender': 'member',
                    'text': 'I was charged twice this month',
                    'card': null,
                    'created_at': '2026-12-08T10:09:00Z',
                    'time_label': 'Today 10:09',
                  },
                  {
                    'id': 11,
                    'sender': 'agent',
                    'text': "Sorry about that, Alex. I've refunded it.",
                    'card': {
                      'type': 'refund',
                      'title': 'Refund sent',
                      'amount': {'pence': 3499, 'display': '£34.99'},
                      'detail': 'Back in your account in 3 to 5 days',
                    },
                    'created_at': '2026-12-08T10:09:02Z',
                    'time_label': 'Today 10:09',
                  },
                ],
              })
            : null,
      ),
      credentials: alexCreds,
      location: '/support',
    );
    expect(find.text('Member support'), findsOneWidget);
    await tester.tap(find.text('Payments'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      'I was charged twice this month',
    );
    await tester.tap(find.bySemanticsLabel('Send'));
    await tester.pumpAndSettle();
    final post = h.adapter.requests.firstWhere(
      (r) => r.path == '/support/messages',
    );
    expect(jsonDecode(jsonEncode(post.data)), {
      'text': 'I was charged twice this month',
      'topic': 'Payments',
    });
    expect(find.text('Refund sent'), findsOneWidget);
    expect(find.text('£34.99'), findsOneWidget);
  });

  testWidgets('a support message that fails can be retried', (tester) async {
    var fail = true;
    await pumpApp(
      tester,
      api: fixtureApi((o) {
        if (o.path != '/support/messages') return null;
        if (fail) {
          fail = false;
          return const FakeReply(500, {
            'error': {
              'code': 'server_error',
              'message': 'Something went wrong.',
            },
          });
        }
        return const FakeReply(201, {
          'messages': [
            {
              'id': 20,
              'sender': 'member',
              'text': 'Hello',
              'card': null,
              'created_at': '2026-12-08T10:09:00Z',
              'time_label': 'Today 10:09',
            },
          ],
        });
      }),
      credentials: alexCreds,
      location: '/support',
    );
    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.tap(find.bySemanticsLabel('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Not sent. Tap to try again'), findsOneWidget);
    await tester.tap(find.text('Not sent. Tap to try again'));
    await tester.pumpAndSettle();
    expect(find.text('Not sent. Tap to try again'), findsNothing);
    expect(find.text('Hello'), findsOneWidget);
  });

  testWidgets('feedback needs a score, then sends with the app version', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'POST'
            ? const FakeReply(201, {'id': 1, 'message': 'Thanks.'})
            : null,
      ),
      credentials: alexCreds,
      location: '/feedback',
    );
    await tester.ensureVisible(find.text('Send feedback'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send feedback'));
    await tester.pumpAndSettle();
    expect(find.text('Pick a score from 1 to 5.'), findsOneWidget);
    await tester.tap(find.text('4'));
    await tester.tap(find.text('Booking classes'));
    await tester.enterText(find.byType(TextField), 'Book every week in one go');
    await tester.ensureVisible(find.text('Send feedback'));
    await tester.tap(find.text('Send feedback'));
    await tester.pumpAndSettle();
    final post = h.adapter.requests.firstWhere((r) => r.path == '/feedback');
    expect(jsonDecode(jsonEncode(post.data)), {
      'score': 4,
      'topic': 'Booking classes',
      'text': 'Book every week in one go',
      'app_version': '2.0.0 (concept)',
    });
  });

  testWidgets('contact gym calls and messages the team', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'POST'
            ? const FakeReply(201, {
                'id': 1,
                'message': 'Sent to the Wigan team.',
              })
            : null,
      ),
      credentials: alexCreds,
      location: '/gyms/wigan/contact',
    );
    expect(find.text('JD Gyms Wigan'), findsOneWidget);
    await tester.tap(find.text('Call'));
    await tester.pumpAndSettle();
    expect(h.actions.opened.single.toString(), 'tel:01632960000');
    await tester.enterText(find.byType(TextField), 'Lost my bottle');
    await tester.ensureVisible(find.text('Send'));
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    final post = h.adapter.requests.firstWhere(
      (r) => r.path == '/gyms/wigan/messages',
    );
    expect(jsonDecode(jsonEncode(post.data)), {
      'topic': 'Lost property',
      'text': 'Lost my bottle',
    });
  });
}
