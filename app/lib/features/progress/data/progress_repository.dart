import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../domain/progress_models.dart';

final progressProvider = FutureProvider.autoDispose<Loaded<ProgressSummary>>(
  (ref) => cachedGet(
    ref,
    '/progress/summary',
    (j) => ProgressSummary.fromJson(j as Map<String, dynamic>),
  ),
);

final visitsProvider = FutureProvider.autoDispose<Loaded<List<Visit>>>(
  (ref) => cachedGet(
    ref,
    '/visits',
    (j) => listOf(j, Visit.fromJson),
    query: {'limit': 30},
  ),
);
