import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

void main() {
  testWidgets('progress shows the streak, month stats and the heat map', (
    tester,
  ) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/progress',
    );
    final p = fx('progress') as Map<String, dynamic>;
    expect(find.text('${p['streak_weeks']}'), findsWidgets);
    expect(find.text(p['streak_message'] as String), findsOneWidget);
    expect(find.text('Last 5 weeks'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('Visits over the last 5 weeks')),
      findsOneWidget,
    );
  });

  testWidgets('rewards shows the balance, tasks and offers', (tester) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/rewards',
    );
    expect(find.text('£18.40'), findsOneWidget);
    expect(find.text('JD Status Gold'), findsOneWidget);
    expect(find.text('Bring a friend'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('20% off'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('20% off'));
    await tester.pumpAndSettle();
    expect(find.text('Member offer'), findsOneWidget);
    expect(find.text('JDGYM-4X9P'), findsOneWidget);
  });

  testWidgets('offer code copies and shop online opens the link', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/rewards/offers/kit-20',
    );
    await tester.ensureVisible(find.text('Shop online'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Shop online'));
    await tester.pumpAndSettle();
    expect(h.actions.opened.single.toString(), 'https://example.com/shop');
    await tester.ensureVisible(find.text('Copy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();
    expect(h.actions.copied, ['JDGYM-4X9P']);
    expect(find.text('Code copied'), findsOneWidget);
  });

  testWidgets('JD Status unlinks after confirming', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/rewards/status',
    );
    expect(find.text('Gold'), findsOneWidget);
    expect(find.text('alex@example.com'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Unlink'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Unlink'));
    await tester.pumpAndSettle();
    expect(find.text('Unlink JD Status?'), findsOneWidget);
    await tester.tap(find.text('Unlink').last);
    await tester.pumpAndSettle();
    expect(
      h.adapter.requests.any(
        (r) => r.method == 'DELETE' && r.path == '/rewards/link-status',
      ),
      isTrue,
    );
  });

  testWidgets('refer shares through the server text and copies the link', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'POST' && o.path == '/referrals/share'
            ? const FakeReply(200, {
                'share_text': 'Train free with ALEX-7Q2K',
                'share_url': 'https://example.com/join?ref=ALEX-7Q2K',
              })
            : null,
      ),
      credentials: alexCreds,
      location: '/rewards/refer',
    );
    expect(find.text('ALEX-7Q2K'), findsOneWidget);
    expect(find.text('£10 earned'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    await tester.tap(find.text('Messages'));
    await tester.pumpAndSettle();
    expect(h.actions.shared, ['Train free with ALEX-7Q2K']);
    await tester.tap(find.text('Copy link'));
    await tester.pumpAndSettle();
    expect(h.actions.copied, ['https://example.com/join?ref=ALEX-7Q2K']);
  });
}
