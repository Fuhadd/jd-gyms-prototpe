import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../domain/notification_models.dart';

final notificationsProvider = FutureProvider<Loaded<NotificationsData>>(
  (ref) => cachedGet(
    ref,
    '/notifications',
    (j) => NotificationsData.fromJson(j as Map<String, dynamic>),
  ),
);
