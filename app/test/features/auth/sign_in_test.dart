import 'package:dio/dio.dart' show RequestOptions;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/device/biometrics.dart';
import 'package:jd_gyms_concept/core/session/session.dart';

import '../../app_harness.dart';
import '../../helpers.dart';

Map<String, dynamic> tokenResponse() => {
  'access_token': 'at2',
  'refresh_token': 'rt2',
  'token_type': 'bearer',
  'expires_in': 900,
  'device_id': 9,
  'pass_secret': 'ab' * 32,
  'member': {
    'id': 1,
    'full_name': 'Alex Morgan',
    'first_name': 'Alex',
    'email': 'alex@example.com',
  },
};

FakeReply authApi(RequestOptions o) {
  switch (o.path) {
    case '/auth/magic-link':
      return const FakeReply(202, {
        'sent': true,
        'expires_in_s': 900,
        'resend_after_s': 30,
        'dev_code': '123456',
        'dev_link': 'jdgymsconcept://app/auth/verify?token=tok123',
      });
    case '/auth/verify':
      final body = o.data as Map;
      if (body['token'] == 'tok123') return FakeReply(200, tokenResponse());
      return FakeReply(
        410,
        apiError('link_used', 'That link has already been used.'),
      );
  }
  return const FakeReply(200, {});
}

void main() {
  testWidgets(
    'signed out: welcome shows the unofficial label and email sign-in',
    (tester) async {
      await pumpApp(tester, api: authApi);
      expect(find.text('Your gym,\nwithout the faff.'), findsOneWidget);
      expect(
        find.text('Unofficial concept, not affiliated with JD Gyms'),
        findsOneWidget,
      );
      expect(find.textContaining('Continue with'), findsNothing);
      expect(find.text('Email me a sign-in link'), findsOneWidget);
    },
  );

  testWidgets('magic link: request, open the simulated email and sign in', (
    tester,
  ) async {
    final h = await pumpApp(tester, api: authApi, location: '/classes');
    await tester.tap(find.text('Email me a sign-in link'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Send link'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Enter your email address'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'alex@example.com');
    await tester.tap(find.text('Send link'));
    await tester.pumpAndSettle();
    expect(find.text('Check your email'), findsOneWidget);
    expect(
      find.textContaining('alex@example.com', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('15 minutes'), findsOneWidget);
    expect(find.text('Resend in 0:30'), findsOneWidget);

    await tester.tap(find.text('Open mail app'));
    await tester.pumpAndSettle();
    expect(find.text('Or enter this code: 123456'), findsOneWidget);
    await tester.tap(find.text('Sign in to JD Gyms Concept'));
    await tester.pumpAndSettle();

    final session = h.container.read(sessionProvider);
    expect(session.status, AuthStatus.signedIn);
    expect(session.credentials!.deviceId, 9);
    expect(h.router.routerDelegate.currentConfiguration.uri.path, '/classes');
  });

  testWidgets('a used link explains itself and offers a new one', (
    tester,
  ) async {
    await pumpApp(tester, api: authApi, location: '/auth/verify?token=old');
    expect(find.text('That link has run out'), findsOneWidget);
    expect(find.text('That link has already been used.'), findsOneWidget);
    await tester.tap(find.text('Get a new link'));
    await tester.pumpAndSettle();
    expect(find.text('Email me a sign-in link'), findsOneWidget);
  });

  testWidgets('a saved session asks for Face ID before opening', (
    tester,
  ) async {
    final bio = FakeBiometrics(BiometricResult.cancelled);
    final h = await pumpApp(
      tester,
      api: authApi,
      credentials: alexCreds,
      biometrics: bio,
    );
    expect(bio.calls, 1);
    expect(h.container.read(sessionProvider).status, AuthStatus.locked);
    expect(find.text('Continue with Face ID'), findsOneWidget);

    bio.result = BiometricResult.success;
    await tester.tap(find.text('Continue with Face ID'));
    await tester.pumpAndSettle();
    expect(h.container.read(sessionProvider).status, AuthStatus.signedIn);
    expect(h.router.routerDelegate.currentConfiguration.uri.path, '/home');
  });

  testWidgets('without biometrics set up the app opens with a note', (
    tester,
  ) async {
    final h = await pumpApp(
      tester,
      api: authApi,
      credentials: alexCreds,
      biometrics: FakeBiometrics(BiometricResult.unavailable),
    );
    expect(h.container.read(sessionProvider).status, AuthStatus.signedIn);
    expect(find.textContaining("Biometrics aren't set up"), findsOneWidget);
  });
}
