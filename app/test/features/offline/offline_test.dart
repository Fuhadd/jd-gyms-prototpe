import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/widgets/widgets.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';

/// Screens that load data. Each must show what it saved last time, under the offline
/// banner, when there's no connection.
const _screens = {
  '/home': 'Up next',
  '/progress': 'Recent visits',
  '/classes': 'Bodypump',
  '/bookings': 'Bodypump',
  '/rewards': '£18.40',
  '/rewards/status': 'Gold',
  '/rewards/offers/kit-20': 'JDGYM-4X9P',
  '/rewards/refer': 'ALEX-7Q2K',
  '/profile': 'Alex Morgan',
  '/payments': 'Visa •••• 4821',
  '/notifications': 'Wigan is quiet now',
  '/gyms/wigan': 'JD Gyms Wigan',
  '/gyms/wigan/contact': 'JD Gyms Wigan',
  '/help': 'Top questions',
  '/settings/devices': 'iPad',
  '/membership/cancel': '31 December',
};

void main() {
  for (final MapEntry(key: route, value: text) in _screens.entries) {
    testWidgets('$route shows saved data offline', (tester) async {
      final online = await pumpApp(
        tester,
        api: fixtureApi(),
        credentials: alexCreds,
        location: route,
      );
      expect(find.textContaining(text), findsWidgets);
      await tester.pumpWidget(const SizedBox());
      await pumpApp(
        tester,
        api: fixtureApi(),
        credentials: alexCreds,
        location: route,
        store: online.store,
        offline: true,
      );
      expect(find.byType(OfflineBanner), findsWidgets);
      expect(find.textContaining(text), findsWidgets);
    });
  }

  testWidgets('with nothing saved, offline shows an error with retry', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/rewards',
      offline: true,
    );
    expect(find.textContaining("You're offline"), findsWidgets);
    h.adapter.offline = false;
    await tester.tap(find.text('Try again').first);
    await tester.pumpAndSettle();
    expect(find.text('£18.40'), findsOneWidget);
  });
}
