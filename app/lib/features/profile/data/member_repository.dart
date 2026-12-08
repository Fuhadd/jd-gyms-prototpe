import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/providers.dart';
import '../domain/member_models.dart';

final memberProvider = FutureProvider<Loaded<MemberProfile>>(
  (ref) => cachedGet(
    ref,
    '/members/me',
    (j) => MemberProfile.fromJson(j as Map<String, dynamic>),
  ),
);

class MemberRepository {
  MemberRepository(this._ref);
  final Ref _ref;

  /// Sends only the fields given. Throws [ApiException] with field errors.
  Future<MemberProfile> update(Map<String, Object?> fields) async {
    final j = await _ref
        .read(apiClientProvider)
        .patch('/members/me', body: fields);
    _ref.invalidate(memberProvider);
    return MemberProfile.fromJson(j as Map<String, dynamic>);
  }
}

final memberRepositoryProvider = Provider<MemberRepository>(
  MemberRepository.new,
);
