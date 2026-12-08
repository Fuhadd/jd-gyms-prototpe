import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/api_exception.dart';
import '../providers.dart';
import '../storage/secure_store.dart';

enum AuthStatus { signedOut, locked, signedIn }

class SessionState {
  const SessionState(this.status, [this.credentials]);
  const SessionState.signedOut()
    : status = AuthStatus.signedOut,
      credentials = null;

  final AuthStatus status;
  final Credentials? credentials;

  bool get signedIn => status == AuthStatus.signedIn;
}

/// Who is signed in on this device. Credentials are loaded before the app starts, so the
/// first state is known synchronously.
class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    final tokens = ref.watch(tokenHolderProvider);
    final sub = tokens.changes.listen((c) {
      if (c == null && state.status != AuthStatus.signedOut) {
        state = const SessionState.signedOut();
      }
    });
    ref.onDispose(sub.cancel);
    final c = tokens.current;
    if (c == null) return const SessionState.signedOut();
    final lock =
        ref.read(biometricsEnabledProvider) && ref.read(lockOnStartProvider);
    return SessionState(lock ? AuthStatus.locked : AuthStatus.signedIn, c);
  }

  /// Stores tokens from `/auth/verify`, `/auth/refresh` or joining.
  Future<void> signedIn(Map<String, dynamic> tokenResponse) async {
    final c = credentialsFromTokens(tokenResponse);
    await ref.read(tokenHolderProvider).set(c);
    state = SessionState(AuthStatus.signedIn, c);
  }

  void unlock() {
    final c = state.credentials;
    if (c != null) state = SessionState(AuthStatus.signedIn, c);
  }

  /// Signs out of this device. The server call is best effort; local data always goes.
  Future<void> signOut({bool everywhere = false}) async {
    try {
      await ref
          .read(apiClientProvider)
          .post(everywhere ? '/auth/logout-all' : '/auth/logout');
    } on ApiException {
      // Offline or already signed out: clearing locally is enough.
    }
    await forget();
  }

  /// Clears local credentials and cached data without calling the server.
  Future<void> forget() async {
    await ref.read(tokenHolderProvider).clear();
    await ref.read(localStoreProvider).clearCache();
    state = const SessionState.signedOut();
  }
}

/// Builds stored credentials from a token response.
Credentials credentialsFromTokens(Map<String, dynamic> r) {
  final m = r['member'] as Map<String, dynamic>;
  return Credentials(
    accessToken: r['access_token'] as String,
    refreshToken: r['refresh_token'] as String,
    deviceId: r['device_id'] as int,
    passSecret: r['pass_secret'] as String,
    memberId: m['id'] as int,
    firstName: m['first_name'] as String,
    email: m['email'] as String,
  );
}

/// Whether to show the biometric lock on a cold start. Tests turn it off.
final lockOnStartProvider = Provider<bool>((ref) => true);

final sessionProvider = NotifierProvider<SessionController, SessionState>(
  SessionController.new,
);
