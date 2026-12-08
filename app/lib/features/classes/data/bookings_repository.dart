import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../domain/class_models.dart';

/// Upcoming bookings and waitlist places.
final bookingsProvider = FutureProvider<Loaded<BookingsData>>(
  (ref) => cachedGet(
    ref,
    '/bookings',
    (j) => BookingsData.fromJson(j as Map<String, dynamic>),
  ),
);

/// Past bookings, for My bookings > Past.
final pastBookingsProvider = FutureProvider.autoDispose<Loaded<BookingsData>>(
  (ref) => cachedGet(
    ref,
    '/bookings',
    (j) => BookingsData.fromJson(j as Map<String, dynamic>),
    query: {'when': 'past'},
  ),
);
