import 'dart:convert';

import 'package:hive_ce/hive.dart';
import '../util/clock.dart';

/// A cached API response and when it was saved.
class CachedJson {
  const CachedJson(this.data, this.savedAt);
  final Object? data;
  final DateTime savedAt;
}

/// Plain local storage backed by Hive: a cache of the last good API responses, so screens
/// still show something offline, and a few app settings.
class LocalStore {
  LocalStore(this._cache, this._settings);

  final KeyValue _cache;
  final KeyValue _settings;

  static Future<LocalStore> open() async {
    final cache = await Hive.openBox<String>('cache');
    final settings = await Hive.openBox<String>('settings');
    return LocalStore(_HiveKeyValue(cache), _HiveKeyValue(settings));
  }

  /// Memory-only storage for tests.
  factory LocalStore.memory() => LocalStore(MemoryKeyValue(), MemoryKeyValue());

  CachedJson? readCache(String key) {
    final raw = _cache.get(key);
    if (raw == null) return null;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return CachedJson(m['d'], DateTime.parse(m['t'] as String));
    } on FormatException {
      return null;
    }
  }

  Future<void> writeCache(String key, Object? data) => _cache.put(
    key,
    jsonEncode({'d': data, 't': clockNow().toUtc().toIso8601String()}),
  );

  Future<void> clearCache() => _cache.clear();

  String? getSetting(String key) => _settings.get(key);
  Future<void> setSetting(String key, String? value) =>
      value == null ? _settings.delete(key) : _settings.put(key, value);
  bool getFlag(String key, {bool fallback = false}) {
    final v = _settings.get(key);
    return v == null ? fallback : v == 'true';
  }

  Future<void> setFlag(String key, bool value) => _settings.put(key, '$value');
}

abstract class KeyValue {
  String? get(String key);
  Future<void> put(String key, String value);
  Future<void> delete(String key);
  Future<void> clear();
}

class _HiveKeyValue implements KeyValue {
  _HiveKeyValue(this._box);
  final Box<String> _box;

  @override
  String? get(String key) => _box.get(key);
  @override
  Future<void> put(String key, String value) => _box.put(key, value);
  @override
  Future<void> delete(String key) => _box.delete(key);
  @override
  Future<void> clear() async => _box.clear();
}

class MemoryKeyValue implements KeyValue {
  final _m = <String, String>{};

  @override
  String? get(String key) => _m[key];
  @override
  Future<void> put(String key, String value) async => _m[key] = value;
  @override
  Future<void> delete(String key) async => _m.remove(key);
  @override
  Future<void> clear() async => _m.clear();
}
