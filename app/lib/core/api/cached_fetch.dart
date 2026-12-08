import '../storage/local_store.dart';
import 'api_exception.dart';

/// A value plus whether it came from the offline cache.
class Loaded<T> {
  const Loaded(this.value, {this.fromCache = false, this.savedAt});
  final T value;
  final bool fromCache;
  final DateTime? savedAt;
}

/// Fetches JSON from the network and saves it. When offline, falls back to the last saved
/// copy so the screen can still show something; with nothing saved, the offline error is
/// passed on to the screen.
Future<Loaded<T>> fetchCached<T>({
  required LocalStore store,
  required String key,
  required Future<dynamic> Function() fetch,
  required T Function(dynamic json) parse,
}) async {
  try {
    final json = await fetch();
    await store.writeCache(key, json);
    return Loaded(parse(json));
  } on ApiException catch (e) {
    if (!e.isOffline) rethrow;
    final saved = store.readCache(key);
    if (saved == null) rethrow;
    return Loaded(parse(saved.data), fromCache: true, savedAt: saved.savedAt);
  }
}
