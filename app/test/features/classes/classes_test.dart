import 'package:dio/dio.dart' show RequestOptions;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

Map<String, dynamic> booking() {
  final b = Map<String, dynamic>.from(
    (fx('bookings') as Map)['bookings'][0] as Map,
  );
  b['class'] = {...fx('class') as Map, 'state': 'booked', 'booking_id': 900};
  return b;
}

FakeReply? classesApi(RequestOptions o) {
  if (o.method == 'POST' && o.path.endsWith('/book')) {
    return FakeReply(201, booking());
  }
  if (o.method == 'POST' && o.path.endsWith('/waitlist')) {
    final w = Map<String, dynamic>.from(
      (fx('bookings') as Map)['waitlist'][0] as Map,
    );
    return FakeReply(201, w);
  }
  return null;
}

final vertical = find
    .byWidgetPredicate(
      (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
    )
    .first;

void main() {
  testWidgets('timetable groups classes and shows booked and waitlist states', (
    tester,
  ) async {
    await pumpApp(
      tester,
      api: fixtureApi(classesApi),
      credentials: alexCreds,
      location: '/classes',
    );
    expect(find.text('My bookings · 2'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text("Priya covering · you're in"),
      200,
      scrollable: vertical,
    );
    await tester.scrollUntilVisible(
      find.text("Full · you're #2 on the waitlist"),
      200,
      scrollable: vertical,
    );
  });

  testWidgets('filters send the chosen type and time of day', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(classesApi),
      credentials: alexCreds,
      location: '/classes/filters',
    );
    expect(find.text('Filter classes'), findsOneWidget);
    await tester.tap(find.text('Cycle').last);
    await tester.tap(find.text('Evening'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining(RegExp(r'^Show \d+ class')));
    await tester.pumpAndSettle();
    final last = h.adapter.requests.lastWhere((r) => r.path == '/classes');
    expect(last.queryParameters['type'], 'Cycle');
    expect(last.queryParameters['time_of_day'], 'evening');
  });

  testWidgets('booking adds to the calendar, sets a reminder and ticks', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(classesApi),
      credentials: alexCreds,
      location: '/classes/1',
    );
    expect(find.text('Book my space'), findsOneWidget);
    expect(find.text('Add to my calendar'), findsOneWidget);
    await tester.tap(find.text('Book my space'));
    await tester.pumpAndSettle();
    expect(find.text("You're booked"), findsOneWidget);
    expect(h.actions.calendar, isNotEmpty);
    expect(h.notifications.scheduled, isNotEmpty);
    expect(find.text("Can't make it?"), findsOneWidget);
  });

  testWidgets('a full class offers the waitlist', (tester) async {
    await pumpApp(
      tester,
      api: fixtureApi((o) {
        if (o.method == 'GET' && o.path == '/classes/1') {
          return FakeReply(200, {
            ...fx('class') as Map,
            'state': 'full',
            'spaces_left': 0,
            'spaces_text': 'Full · 1 on the waitlist',
          });
        }
        return classesApi(o);
      }),
      credentials: alexCreds,
      location: '/classes/1',
    );
    await tester.tap(find.text('Join the waitlist'));
    await tester.pumpAndSettle();
    expect(find.textContaining("You're #2 on the waitlist"), findsOneWidget);
  });
}
