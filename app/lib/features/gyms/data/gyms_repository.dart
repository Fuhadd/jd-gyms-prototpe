import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/providers.dart';
import '../../profile/data/member_repository.dart';
import '../domain/alert_models.dart';
import '../domain/gym_models.dart';

final gymsProvider = FutureProvider.autoDispose
    .family<Loaded<List<GymSummary>>, String>(
      (ref, q) => cachedGet(
        ref,
        '/gyms',
        (j) => listOf(j, GymSummary.fromJson),
        query: {if (q.isNotEmpty) 'q': q},
      ),
    );

final gymDetailProvider = FutureProvider.autoDispose
    .family<Loaded<GymDetail>, String>(
      (ref, id) => cachedGet(
        ref,
        '/gyms/$id',
        (j) => GymDetail.fromJson(j as Map<String, dynamic>),
      ),
    );

/// Live count for a gym. Screens refresh it every 15 seconds while open.
final occupancyProvider = FutureProvider.autoDispose
    .family<Loaded<Occupancy>, String>(
      (ref, id) => cachedGet(
        ref,
        '/gyms/$id/occupancy',
        (j) => Occupancy.fromJson(j as Map<String, dynamic>),
      ),
    );

class GymsRepository {
  GymsRepository(this._ref);
  final Ref _ref;

  Future<QuietAlert> setQuietAlert(String gymId) async {
    final j = await _ref
        .read(apiClientProvider)
        .post('/gyms/$gymId/quiet-alert', body: const {});
    _ref.invalidate(occupancyProvider(gymId));
    return QuietAlert.fromJson(j as Map<String, dynamic>);
  }

  Future<void> clearQuietAlert(String gymId) async {
    await _ref.read(apiClientProvider).delete('/gyms/$gymId/quiet-alert');
    _ref.invalidate(occupancyProvider(gymId));
  }

  Future<void> setHomeGym(String gymId) async {
    await _ref
        .read(apiClientProvider)
        .put('/members/me/home-gym', body: {'gym_id': gymId});
    _ref
      ..invalidate(memberProvider)
      ..invalidate(gymsProvider)
      ..invalidate(gymDetailProvider);
  }
}

final gymsRepositoryProvider = Provider<GymsRepository>(GymsRepository.new);
