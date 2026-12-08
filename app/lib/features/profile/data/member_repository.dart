import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../domain/member_models.dart';

final memberProvider = FutureProvider<Loaded<MemberProfile>>(
  (ref) => cachedGet(
    ref,
    '/members/me',
    (j) => MemberProfile.fromJson(j as Map<String, dynamic>),
  ),
);
