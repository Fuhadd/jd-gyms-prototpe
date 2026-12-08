import 'dart:ui' show Size;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:jd_gyms_concept/app.dart';
import 'package:jd_gyms_concept/core/api/api_client.dart';
import 'package:jd_gyms_concept/core/api/token_holder.dart';
import 'package:jd_gyms_concept/core/device/biometrics.dart';
import 'package:jd_gyms_concept/core/device/device_actions.dart';
import 'package:jd_gyms_concept/core/device/screen_light.dart';
import 'package:jd_gyms_concept/core/notifications/local_notifications.dart';
import 'package:jd_gyms_concept/core/providers.dart';
import 'package:jd_gyms_concept/core/router/router.dart';
import 'package:jd_gyms_concept/core/storage/local_store.dart';
import 'package:jd_gyms_concept/core/storage/secure_store.dart';

import 'helpers.dart';

const alexCreds = Credentials(
  accessToken: 'at',
  refreshToken: 'rt',
  deviceId: 7,
  passSecret:
      '1111111111111111111111111111111111111111111111111111111111111111',
  memberId: 1,
  firstName: 'Alex',
  email: 'alex@example.com',
);

class FakeBiometrics implements Biometrics {
  FakeBiometrics([this.result = BiometricResult.success]);
  BiometricResult result;
  int calls = 0;

  @override
  Future<String> label() async => 'Face ID';

  @override
  Future<BiometricResult> authenticate(String reason) async {
    calls++;
    return result;
  }
}

class AppHarness {
  AppHarness({
    required this.adapter,
    required this.container,
    required this.notifications,
    required this.actions,
    required this.store,
  });
  final FakeDeviceActions actions;
  final LocalStore store;
  final FakeAdapter adapter;
  final ProviderContainer container;
  final FakeNotifications notifications;

  GoRouter get router => container.read(routerProvider);
}

/// Pumps the whole app with a fake API, memory storage and fake biometrics.
Future<AppHarness> pumpApp(
  WidgetTester tester, {
  required Handler api,
  Credentials? credentials,
  Biometrics? biometrics,
  String? location,
  List<Override> overrides = const [],
  LocalStore? store,
  bool offline = false,
}) async {
  tester.view.physicalSize = const Size(390 * 3, 844 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final adapter = FakeAdapter(api)..offline = offline;
  final notifications = FakeNotifications();
  final actions = FakeDeviceActions();
  final localStore = store ?? LocalStore.memory();
  final tokens = TokenHolder(MemorySecureStore(credentials));
  await tokens.load();
  final container = ProviderContainer(
    overrides: [
      localStoreProvider.overrideWithValue(localStore),
      tokenHolderProvider.overrideWithValue(tokens),
      biometricsProvider.overrideWithValue(biometrics ?? FakeBiometrics()),
      localNotificationsProvider.overrideWithValue(notifications),
      screenLightProvider.overrideWithValue(FakeScreenLight()),
      deviceActionsProvider.overrideWithValue(actions),
      ...overrides,
      apiClientProvider.overrideWith(
        (ref) => ApiClient(
          tokens: tokens,
          network: ref.watch(networkStatusProvider),
          forceOffline: () => ref.read(devOfflineProvider),
          baseUrl: 'http://test/v1',
          adapter: adapter,
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const JdGymsApp()),
  );
  await tester.pumpAndSettle();
  if (location != null) container.read(routerProvider).go(location);
  await tester.pumpAndSettle();
  return AppHarness(
    adapter: adapter,
    container: container,
    notifications: notifications,
    actions: actions,
    store: localStore,
  );
}
