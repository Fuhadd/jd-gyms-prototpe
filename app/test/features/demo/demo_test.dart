import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/providers.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

void main() {
  testWidgets('a moment calls the local API, notifies and opens its screen', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'POST' && o.path == '/dev/quiet'
            ? const FakeReply(200, {
                'message': 'Wigan is quiet now',
                'route': '/gyms/wigan',
              })
            : null,
      ),
      credentials: alexCreds,
      location: '/demo',
    );
    await tester.tap(find.text('Make the gym quiet'));
    await tester.pumpAndSettle();
    expect(
      h.adapter.requests.any(
        (r) => r.method == 'POST' && r.path == '/dev/quiet',
      ),
      isTrue,
    );
    expect(h.notifications.shown.single.$3, '/gyms/wigan');
    expect(
      h.router.routerDelegate.currentConfiguration.last.matchedLocation,
      '/gyms/wigan',
    );
  });

  testWidgets('offline switch makes requests fail as if there were no signal', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/demo',
    );
    await tester.tap(find.text('Pretend to be offline'));
    await tester.pumpAndSettle();
    expect(h.container.read(devOfflineProvider), isTrue);
    expect(h.container.read(offlineProvider), isTrue);
  });

  for (final route in ['/beyond', '/beyond/alerts']) {
    testWidgets('$route preview renders with live data', (tester) async {
      await pumpApp(
        tester,
        api: fixtureApi(),
        credentials: alexCreds,
        location: route,
      );
      expect(find.text('Preview · simulated'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
