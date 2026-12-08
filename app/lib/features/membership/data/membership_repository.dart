import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/notifications/local_notifications.dart';
import '../../../core/providers.dart';
import '../../../core/router/routes.dart';
import '../../join/domain/join_models.dart';
import '../../profile/data/member_repository.dart';
import '../domain/membership_models.dart';

final membershipProvider = FutureProvider<Loaded<MembershipInfo>>(
  (ref) => cachedGet(
    ref,
    '/membership',
    (j) => MembershipInfo.fromJson(j as Map<String, dynamic>),
  ),
);

/// Plans available at the member's home gym.
final memberPlansProvider = FutureProvider.autoDispose<Loaded<List<Plan>>>((
  ref,
) async {
  final member = await ref.watch(memberProvider.future);
  return cachedGet(
    ref,
    '/plans',
    (j) => listOf(j, Plan.fromJson),
    query: {'gym_id': member.value.homeGym.id},
  );
});

final freezePreviewProvider = FutureProvider.autoDispose
    .family<FreezeInfo, int>((ref, months) async {
      final j = await ref
          .read(apiClientProvider)
          .get('/membership/freeze/preview', query: {'months': months});
      return FreezeInfo.fromJson(j as Map<String, dynamic>);
    });

/// The local reminder a week before a freeze ends.
const freezeReminderId = 900001;

class MembershipRepository {
  MembershipRepository(this._ref);
  final Ref _ref;

  Future<MembershipInfo> _apply(Future<dynamic> call) async {
    final j = await call;
    _ref.invalidate(membershipProvider);
    return MembershipInfo.fromJson(j as Map<String, dynamic>);
  }

  Future<MembershipInfo> changePlan(String planId) => _apply(
    _ref
        .read(apiClientProvider)
        .post('/membership/change-plan', body: {'plan_id': planId}),
  );

  Future<MembershipInfo> freeze(int months, {bool replace = false}) async {
    final api = _ref.read(apiClientProvider);
    if (replace) await api.delete('/membership/freeze');
    final m = await _apply(
      api.post('/membership/freeze', body: {'months': months}),
    );
    final f = m.freeze;
    if (f != null) {
      await _ref
          .read(localNotificationsProvider)
          .schedule(
            freezeReminderId,
            'Your freeze ends next week',
            'Your membership starts again on ${f.backOnLabel}.',
            at: f.endsOn.subtract(const Duration(days: 7)),
            route: Routes.profile,
          );
    }
    return m;
  }

  Future<MembershipInfo> undoFreeze() async {
    await _ref.read(localNotificationsProvider).cancel(freezeReminderId);
    return _apply(_ref.read(apiClientProvider).delete('/membership/freeze'));
  }

  Future<MembershipInfo> cancel(String? reason) async {
    await _ref.read(localNotificationsProvider).cancel(freezeReminderId);
    return _apply(
      _ref
          .read(apiClientProvider)
          .post('/membership/cancel', body: {'reason': ?reason}),
    );
  }

  Future<MembershipInfo> rejoin() =>
      _apply(_ref.read(apiClientProvider).post('/membership/rejoin'));
}

final membershipRepositoryProvider = Provider<MembershipRepository>(
  MembershipRepository.new,
);
