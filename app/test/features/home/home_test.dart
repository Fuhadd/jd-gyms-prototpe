import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

void main() {
  testWidgets('home shows greeting, live count, week and the next class', (
    tester,
  ) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/home',
    );
    expect(find.textContaining(', Alex'), findsOneWidget);
    expect(find.text('Tap to scan in'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('^Live gym\\. 8 people in')),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('This week. 1 of 4 visits'), findsOneWidget);
    expect(find.text('Bodypump'), findsOneWidget);
    expect(find.text('Studio 1 · Priya covering · Booked'), findsOneWidget);
    expect(find.bySemanticsLabel('Notifications, 3 new'), findsOneWidget);
  });

  testWidgets('live gym: zones, typical day and the quiet alert', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'POST' && o.path == '/gyms/wigan/quiet-alert'
            ? const FakeReply(201, {
                'id': 1,
                'gym_id': 'wigan',
                'threshold': 91,
                'active': true,
                'message': "We'll tell you when Wigan is quiet.",
              })
            : null,
      ),
      credentials: alexCreds,
      location: '/gyms/wigan/live',
    );
    expect(find.text('people in, of about 260'), findsOneWidget);
    expect(find.text('Free weights'), findsOneWidget);
    expect(find.text('Usually on Tuesdays'), findsOneWidget);
    await tester.tap(find.text("Tell me when it's quiet"));
    await tester.pumpAndSettle();
    expect(
      h.adapter.requests.any((r) => r.path == '/gyms/wigan/quiet-alert'),
      isTrue,
    );
    expect(find.text("We'll tell you when Wigan is quiet."), findsOneWidget);
  });

  testWidgets('gym finder lists gyms and opens gym info', (tester) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/gyms',
    );
    expect(find.text('Nearest first'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(RegExp(r'^Wigan, your home gym')));
    await tester.pumpAndSettle();
    expect(find.text('JD Gyms Wigan'), findsOneWidget);
    expect(find.text('This is your home gym'), findsOneWidget);
    expect(find.text('Facilities'), findsOneWidget);
    await tester.tap(find.text('Contact gym'));
    await tester.pumpAndSettle();
  });

  testWidgets('home shows saved data with a banner when offline', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/home',
    );
    h.adapter.offline = true;
    final state = tester.state<RefreshIndicatorState>(
      find.byType(RefreshIndicator),
    );
    state.show();
    await tester.pumpAndSettle();
    expect(find.text('Offline, showing saved info'), findsOneWidget);
    expect(find.text('Bodypump'), findsOneWidget);
  });
}
