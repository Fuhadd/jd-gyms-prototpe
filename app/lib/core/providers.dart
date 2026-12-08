import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api/api_client.dart';
import 'api/token_holder.dart';
import 'storage/local_store.dart';
import 'storage/secure_store.dart';

/// Overridden in main() and in tests.
final localStoreProvider = Provider<LocalStore>((ref) => LocalStore.memory());
final secureStoreProvider = Provider<SecureStore>((ref) => MemorySecureStore());

final tokenHolderProvider = Provider<TokenHolder>(
  (ref) => TokenHolder(ref.watch(secureStoreProvider)),
);

final networkStatusProvider = Provider<NetworkStatus>((ref) {
  final n = NetworkStatus();
  ref.onDispose(n.dispose);
  return n;
});

/// True while the last request could not reach the server.
final offlineProvider = Provider<bool>((ref) {
  final n = ref.watch(networkStatusProvider);
  void listener() => ref.invalidateSelf();
  n.addListener(listener);
  ref.onDispose(() => n.removeListener(listener));
  return n.offline || ref.watch(devOfflineProvider);
});

class FlagNotifier extends Notifier<bool> {
  FlagNotifier(this.key, {this.fallback = false});
  final String key;
  final bool fallback;

  @override
  bool build() => ref.read(localStoreProvider).getFlag(key, fallback: fallback);

  Future<void> set(bool value) async {
    state = value;
    await ref.read(localStoreProvider).setFlag(key, value);
  }
}

/// Demo panel toggle: behave as if there were no signal.
final devOfflineProvider = NotifierProvider<FlagNotifier, bool>(
  () => FlagNotifier('dev.offline'),
);

/// Settings: ask for Face ID or fingerprint when opening the app.
final biometricsEnabledProvider = NotifierProvider<FlagNotifier, bool>(
  () => FlagNotifier('biometrics', fallback: true),
);

class AppearanceNotifier extends Notifier<ThemeMode> {
  static const _key = 'appearance';

  @override
  ThemeMode build() => switch (ref.read(localStoreProvider).getSetting(_key)) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  Future<void> set(ThemeMode mode) async {
    state = mode;
    await ref.read(localStoreProvider).setSetting(_key, mode.name);
  }
}

final appearanceProvider = NotifierProvider<AppearanceNotifier, ThemeMode>(
  AppearanceNotifier.new,
);

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(
    tokens: ref.watch(tokenHolderProvider),
    network: ref.watch(networkStatusProvider),
    forceOffline: () => ref.read(devOfflineProvider),
  );
});
