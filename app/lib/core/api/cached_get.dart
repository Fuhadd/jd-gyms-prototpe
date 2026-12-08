import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';
import 'cached_fetch.dart';

/// GET [path] through the API client, saving the JSON for offline use.
Future<Loaded<T>> cachedGet<T>(
  Ref ref,
  String path,
  T Function(dynamic json) parse, {
  Map<String, dynamic>? query,
}) {
  final key = query == null || query.isEmpty
      ? path
      : '$path?${Uri(queryParameters: query.map((k, v) => MapEntry(k, '$v'))).query}';
  return fetchCached(
    store: ref.read(localStoreProvider),
    key: key,
    fetch: () => ref.read(apiClientProvider).get(path, query: query),
    parse: parse,
  );
}

/// Parses a JSON list with [item].
List<T> listOf<T>(dynamic json, T Function(Map<String, dynamic>) item) => [
  for (final e in json as List) item(e as Map<String, dynamic>),
];
