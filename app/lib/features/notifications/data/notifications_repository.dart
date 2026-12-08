import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/providers.dart';
import '../domain/notification_models.dart';

final notificationsProvider = FutureProvider<Loaded<NotificationsData>>(
  (ref) => cachedGet(
    ref,
    '/notifications',
    (j) => NotificationsData.fromJson(j as Map<String, dynamic>),
  ),
);

class NotificationsRepository {
  NotificationsRepository(this._ref);
  final Ref _ref;

  /// Marks [ids] as read, or every notification when null.
  Future<void> markRead([List<int>? ids]) async {
    await _ref
        .read(apiClientProvider)
        .post('/notifications/read', body: {'ids': ?ids});
    _ref.invalidate(notificationsProvider);
  }
}

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  NotificationsRepository.new,
);
