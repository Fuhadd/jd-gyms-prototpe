import 'dart:async';

import '../storage/secure_store.dart';

/// Keeps the signed-in credentials in memory, backed by secure storage, and tells
/// listeners when they change (sign in, refresh, sign out).
class TokenHolder {
  TokenHolder(this._store);

  final SecureStore _store;
  Credentials? _creds;
  final _changes = StreamController<Credentials?>.broadcast();

  Credentials? get current => _creds;
  Stream<Credentials?> get changes => _changes.stream;

  Future<Credentials?> load() async {
    _creds = await _store.read();
    return _creds;
  }

  Future<void> set(Credentials c) async {
    _creds = c;
    await _store.write(c);
    _changes.add(c);
  }

  Future<void> clear() async {
    _creds = null;
    await _store.clear();
    _changes.add(null);
  }
}
