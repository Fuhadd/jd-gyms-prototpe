import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/providers.dart';
import '../domain/rewards_models.dart';

final rewardsProvider = FutureProvider<Loaded<RewardsData>>(
  (ref) => cachedGet(
    ref,
    '/rewards',
    (j) => RewardsData.fromJson(j as Map<String, dynamic>),
  ),
);

final cashTxProvider = FutureProvider.autoDispose<Loaded<List<CashTx>>>(
  (ref) => cachedGet(
    ref,
    '/rewards/transactions',
    (j) => listOf(j, CashTx.fromJson),
  ),
);

final offersProvider = FutureProvider.autoDispose<Loaded<List<OfferSummary>>>(
  (ref) => cachedGet(ref, '/offers', (j) => listOf(j, OfferSummary.fromJson)),
);

final offerProvider = FutureProvider.autoDispose
    .family<Loaded<OfferDetail>, String>(
      (ref, id) => cachedGet(
        ref,
        '/offers/$id',
        (j) => OfferDetail.fromJson(j as Map<String, dynamic>),
      ),
    );

final referralsProvider = FutureProvider.autoDispose<Loaded<Referrals>>(
  (ref) => cachedGet(
    ref,
    '/referrals',
    (j) => Referrals.fromJson(j as Map<String, dynamic>),
  ),
);

class RewardsRepository {
  RewardsRepository(this._ref);
  final Ref _ref;

  Future<void> link(String email) async {
    await _ref
        .read(apiClientProvider)
        .post('/rewards/link-status', body: {'email': email.trim()});
    _ref.invalidate(rewardsProvider);
  }

  Future<void> unlink() async {
    await _ref.read(apiClientProvider).delete('/rewards/link-status');
    _ref.invalidate(rewardsProvider);
  }

  /// Records the share and returns the text to send.
  Future<ShareInfo> share(String channel) async {
    final j = await _ref
        .read(apiClientProvider)
        .post('/referrals/share', body: {'channel': channel});
    return ShareInfo.fromJson(j as Map<String, dynamic>);
  }
}

final rewardsRepositoryProvider = Provider<RewardsRepository>(
  RewardsRepository.new,
);
