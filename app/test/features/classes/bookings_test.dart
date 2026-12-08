import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

void main() {
  testWidgets('my bookings shows today, the waitlist and later classes', (
    tester,
  ) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/bookings',
    );
    expect(find.text('Upcoming · 3'), findsOneWidget);
    expect(find.text('Bodypump'), findsOneWidget);
    expect(find.text('Details'), findsOneWidget);
    expect(find.text('Waitlist #2'), findsOneWidget);
    expect(find.text('Leave waitlist'), findsOneWidget);
  });

  testWidgets('cancelling a booking deletes it and confirms', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'DELETE' && o.path == '/bookings/775'
            ? const FakeReply(200, {
                'late': false,
                'message': 'Cancelled. Your space has gone to the next person.',
              })
            : null,
      ),
      credentials: alexCreds,
      location: '/bookings',
    );
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Cancel Bodypump?'), findsOneWidget);
    expect(find.text('Keep my space'), findsOneWidget);
    await tester.tap(find.text('Cancel booking'));
    await tester.pumpAndSettle();
    expect(
      h.adapter.requests.any(
        (r) => r.method == 'DELETE' && r.path == '/bookings/775',
      ),
      isTrue,
    );
    expect(
      find.text('Cancelled. Your space has gone to the next person.'),
      findsOneWidget,
    );
    expect(h.notifications.scheduled, isEmpty);
  });

  testWidgets('a waitlist offer counts down and can be claimed', (
    tester,
  ) async {
    final entry = Map<String, dynamic>.from(
      (fx('bookings') as Map)['waitlist'][0] as Map,
    );
    entry['status'] = 'offered';
    entry['offer_expires_at'] = DateTime.now()
        .toUtc()
        .add(const Duration(minutes: 14, seconds: 59))
        .toIso8601String();
    final booked = Map<String, dynamic>.from(
      (fx('bookings') as Map)['bookings'][0] as Map,
    );
    final h = await pumpApp(
      tester,
      api: fixtureApi((o) {
        if (o.path == '/waitlist/2') return FakeReply(200, entry);
        if (o.path == '/waitlist/2/claim') return FakeReply(201, booked);
        return null;
      }),
      credentials: alexCreds,
      location: '/waitlist/2/offer',
    );
    expect(find.text('A space opened up'), findsOneWidget);
    expect(find.textContaining(RegExp(r'^1[45]:\d\d$')), findsOneWidget);
    await tester.tap(find.text('Claim my space'));
    await tester.pumpAndSettle();
    expect(
      h.adapter.requests.any((r) => r.path == '/waitlist/2/claim'),
      isTrue,
    );
    expect(find.text("You're booked"), findsOneWidget);
  });

  testWidgets('rating needs a face, then sends score and tags', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'POST' && o.path == '/classes/1/rating'
            ? const FakeReply(201, {
                'id': 1,
                'score': 5,
                'message': 'Thanks. Priya will see it.',
              })
            : null,
      ),
      credentials: alexCreds,
      location: '/classes/1/rate',
    );
    expect(find.text('How was it?'), findsOneWidget);
    expect(find.text('Tap a face'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Loved it'));
    await tester.tap(find.text('Great music'));
    await tester.pump();
    await tester.ensureVisible(find.text('Send'));
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    final sent = h.adapter.requests.firstWhere(
      (r) => r.path == '/classes/1/rating',
    );
    expect((sent.data as Map)['score'], 5);
    expect((sent.data as Map)['tags'], ['Great music']);
    expect(find.text('Thanks. Priya will see it.'), findsOneWidget);
  });
}
