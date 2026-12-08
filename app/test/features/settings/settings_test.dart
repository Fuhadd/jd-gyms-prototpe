import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/providers.dart';
import 'package:jd_gyms_concept/core/session/session.dart';
import 'package:jd_gyms_concept/core/widgets/widgets.dart';

import '../../app_harness.dart';
import '../../fixtures.dart';
import '../../helpers.dart';

Map<String, dynamic> _cancelled() =>
    Map<String, dynamic>.from(fx('membership') as Map)
      ..['status'] = 'cancelled'
      ..['status_label'] = 'Cancelled'
      ..['cancellation'] = {
        'ends_on': '2026-12-31',
        'ends_label': '31 December',
        'more_to_pay': {'pence': 0, 'display': '£0.00'},
        'reason': 'Too busy',
      };

void main() {
  testWidgets('settings shows the unofficial label and switches appearance', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/settings',
    );
    await tester.scrollUntilVisible(
      find.text('Unofficial concept, not affiliated with JD Gyms'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.text('Unofficial concept, not affiliated with JD Gyms'),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.text('Dark'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(h.container.read(appearanceProvider), ThemeMode.dark);
  });

  testWidgets('turning off class reminders saves and cancels reminders', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(
        (o) => o.method == 'PUT' && o.path == '/notification-preferences'
            ? FakeReply(200, o.data)
            : null,
      ),
      credentials: alexCreds,
      location: '/settings',
    );
    await tester.tap(find.bySemanticsLabel(RegExp('^Class reminders')));
    await tester.pumpAndSettle();
    final put = h.adapter.requests.firstWhere((r) => r.method == 'PUT');
    expect(jsonDecode(jsonEncode(put.data))['class_reminders'], isFalse);
    expect(h.notifications.cancelled, isNotEmpty);
  });

  testWidgets('version taps open the demo panel', (tester) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/settings',
    );
    final version = find.text('Version 2.0 (concept)');
    await tester.scrollUntilVisible(
      version,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    for (var i = 0; i < 7; i++) {
      await tester.tap(version);
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.pumpAndSettle();
    expect(find.text('Demo panel'), findsWidgets);
  });

  testWidgets('a device can be signed out', (tester) async {
    final h = await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/settings/devices',
    );
    expect(find.text('This Test'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Sign out iPad'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out').last);
    await tester.pumpAndSettle();
    expect(
      h.adapter.requests.any(
        (r) => r.method == 'DELETE' && r.path == '/members/me/devices/2',
      ),
      isTrue,
    );
  });

  testWidgets('delete is blocked while the membership is active', (
    tester,
  ) async {
    await pumpApp(
      tester,
      api: fixtureApi(),
      credentials: alexCreds,
      location: '/settings/delete',
    );
    expect(find.text('Membership active · cancel first'), findsOneWidget);
    final button = tester.widget<DestructiveButton>(
      find.byType(DestructiveButton),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('cancelling with a reason shows when it ends, and rejoin works', (
    tester,
  ) async {
    var cancelled = false;
    final h = await pumpApp(
      tester,
      api: fixtureApi((o) {
        if (o.path == '/membership/cancel') {
          cancelled = true;
          return FakeReply(200, _cancelled());
        }
        if (o.path == '/membership/rejoin') {
          cancelled = false;
          return FakeReply(200, fx('membership'));
        }
        if (o.path == '/membership' && cancelled) {
          return FakeReply(200, _cancelled());
        }
        return null;
      }),
      credentials: alexCreds,
      location: '/membership/cancel',
    );
    await tester.tap(find.text('Too busy'));
    await tester.pumpAndSettle();
    expect(find.text('Too busy right now?'), findsOneWidget);
    await tester.ensureVisible(find.text('Cancel my membership'));
    await tester.tap(find.text('Cancel my membership'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel my membership').last);
    await tester.pumpAndSettle();
    final post = h.adapter.requests.firstWhere(
      (r) => r.path == '/membership/cancel',
    );
    expect(jsonDecode(jsonEncode(post.data)), {'reason': 'Too busy'});
    expect(find.text('Your membership\nends 31 December'), findsOneWidget);
    await tester.tap(find.text('Rejoin'));
    await tester.pumpAndSettle();
    expect(
      h.adapter.requests.any((r) => r.path == '/membership/rejoin'),
      isTrue,
    );
    expect(h.container.read(sessionProvider).credentials, isNotNull);
  });
}
