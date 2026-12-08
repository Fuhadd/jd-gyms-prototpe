import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Credentials that must never sit in plain storage: tokens, the device id and the
/// per-device secret used to make offline entry codes.
class Credentials {
  const Credentials({
    required this.accessToken,
    required this.refreshToken,
    required this.deviceId,
    required this.passSecret,
    required this.memberId,
    required this.firstName,
    required this.email,
  });

  final String accessToken;
  final String refreshToken;
  final int deviceId;
  final String passSecret;
  final int memberId;
  final String firstName;
  final String email;

  Credentials copyWith({
    String? accessToken,
    String? refreshToken,
    String? passSecret,
  }) => Credentials(
    accessToken: accessToken ?? this.accessToken,
    refreshToken: refreshToken ?? this.refreshToken,
    deviceId: deviceId,
    passSecret: passSecret ?? this.passSecret,
    memberId: memberId,
    firstName: firstName,
    email: email,
  );

  Map<String, String> toMap() => {
    'access': accessToken,
    'refresh': refreshToken,
    'device': '$deviceId',
    'secret': passSecret,
    'member': '$memberId',
    'first': firstName,
    'email': email,
  };

  static Credentials? fromMap(Map<String, String> m) {
    final access = m['access'], refresh = m['refresh'], secret = m['secret'];
    if (access == null || refresh == null || secret == null) return null;
    return Credentials(
      accessToken: access,
      refreshToken: refresh,
      deviceId: int.tryParse(m['device'] ?? '') ?? 0,
      passSecret: secret,
      memberId: int.tryParse(m['member'] ?? '') ?? 0,
      firstName: m['first'] ?? '',
      email: m['email'] ?? '',
    );
  }
}

/// Small interface so tests can swap in memory storage.
abstract class SecureStore {
  Future<Credentials?> read();
  Future<void> write(Credentials c);
  Future<void> clear();
}

class DeviceSecureStore implements SecureStore {
  DeviceSecureStore([FlutterSecureStorage? storage])
    : _s = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _s;
  static const _prefix = 'cred.';

  @override
  Future<Credentials?> read() async {
    final Map<String, String> all;
    try {
      all = await _s.readAll();
    } on PlatformException {
      // The keystore can lose its key (restored backups, some emulators). Start signed
      // out rather than stuck on the splash screen.
      await _s.deleteAll().catchError((_) {});
      return null;
    }
    final mine = {
      for (final e in all.entries)
        if (e.key.startsWith(_prefix)) e.key.substring(_prefix.length): e.value,
    };
    return Credentials.fromMap(mine);
  }

  @override
  Future<void> write(Credentials c) async {
    for (final e in c.toMap().entries) {
      await _s.write(key: '$_prefix${e.key}', value: e.value);
    }
  }

  @override
  Future<void> clear() async {
    for (final k in const [
      'access',
      'refresh',
      'device',
      'secret',
      'member',
      'first',
      'email',
    ]) {
      await _s.delete(key: '$_prefix$k');
    }
  }
}

class MemorySecureStore implements SecureStore {
  MemorySecureStore([this._c]);
  Credentials? _c;

  @override
  Future<Credentials?> read() async => _c;

  @override
  Future<void> write(Credentials c) async => _c = c;

  @override
  Future<void> clear() async => _c = null;
}
