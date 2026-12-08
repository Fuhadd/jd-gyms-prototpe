import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../domain/pass_models.dart';

/// The online pass. Saved so the name and plan still show offline, when the phone makes
/// its own code instead.
final passProvider = FutureProvider.autoDispose<Loaded<PassData>>(
  (ref) => cachedGet(
    ref,
    '/pass',
    (j) => PassData.fromJson(j as Map<String, dynamic>),
  ),
);

/// Checks the member may get in; the digits themselves are made on the phone.
final pinProvider = FutureProvider.autoDispose<Loaded<PinData>>(
  (ref) => cachedGet(
    ref,
    '/pass/pin',
    (j) => PinData.fromJson(j as Map<String, dynamic>),
  ),
);
