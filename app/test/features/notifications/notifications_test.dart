import 'dart:convert';
import 'package:flutter/widgets.dart';

import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

void main() {
  testWidgets('the centre lists notifications and opens one', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/notifications',
    );
    expect(find.text('This week'), findsOneWidget);
    expect(find.text('Wigan is quiet now'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);
    await tester.tap(find.text('Cover for Bodypump'));
    await tester.pumpAndSettle();
    final read = h.adapter.requests.firstWhere(
      (r) => r.path == '/notifications/read',
    );
    expect(jsonDecode(jsonEncode(read.data)), {
      'ids': [2],
    });
    expect(
      h.router.routerDelegate.currentConfiguration.last.matchedLocation,
      '/classes/44',
    );
  });

  testWidgets('mark all read sends no ids', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/notifications',
    );
    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();
    final read = h.adapter.requests.firstWhere(
      (r) => r.path == '/notifications/read',
    );
    expect(jsonDecode(jsonEncode(read.data)), <String, dynamic>{});
  });

  testWidgets('tapping a device notification opens its route', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/home',
    );
    h.notifications.tap('/bookings');
    await tester.pumpAndSettle();
    expect(find.text('Upcoming · 3'), findsOneWidget);
  });

  testWidgets('home asks about a finished class', (tester) async {
    final klass = (fx('class') as Map<String, dynamic>);
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.path == '/ratings/pending'
            ? FakeReply(200, {'class': klass})
            : null,
      ),
      credentials: alexCreds,
      location: '/home',
    );
    final prompt = find.text('How was ${klass['name']}?');
    await tester.scrollUntilVisible(
      prompt,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(prompt);
    await tester.pumpAndSettle();
    expect(
      h.router.routerDelegate.currentConfiguration.last.matchedLocation,
      '/classes/${klass['id']}/rate',
    );
  });
}
