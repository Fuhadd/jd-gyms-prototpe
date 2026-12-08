import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../classes/data/bookings_repository.dart';
import '../../classes/data/classes_repository.dart';
import '../../gyms/data/gyms_repository.dart';
import '../../membership/data/membership_repository.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../payments/data/payments_repository.dart';

/// Result of a demo trigger: what happened and the screen that shows it.
class DevResult {
  const DevResult(this.message, this.route);
  final String message;
  final String? route;
}

/// Calls the API's dev-only endpoints that set up demo moments.
class DevRepository {
  DevRepository(this._ref);
  final Ref _ref;

  Future<DevResult> trigger(String action) async {
    final j =
        await _ref.read(apiClientProvider).post('/dev/$action')
            as Map<String, dynamic>;
    _ref
      ..invalidate(membershipProvider)
      ..invalidate(bookingsProvider)
      ..invalidate(classesProvider)
      ..invalidate(pendingRatingProvider)
      ..invalidate(notificationsProvider)
      ..invalidate(paymentsProvider)
      ..invalidate(occupancyProvider);
    return DevResult(j['message'] as String, j['route'] as String?);
  }
}

final devRepositoryProvider = Provider<DevRepository>(DevRepository.new);
