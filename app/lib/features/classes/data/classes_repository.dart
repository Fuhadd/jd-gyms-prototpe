import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/device/device_actions.dart';
import '../../../core/notifications/local_notifications.dart';
import '../../../core/providers.dart';
import '../../progress/data/progress_repository.dart';
import '../domain/class_models.dart';
import '../domain/class_query.dart';
import 'bookings_repository.dart';
import '../../../core/util/clock.dart';

DateTime _today() {
  final n = clockNow();
  return DateTime(n.year, n.month, n.day);
}

class ClassQueryNotifier extends Notifier<ClassQuery> {
  @override
  ClassQuery build() => ClassQuery(day: _today());

  void set(ClassQuery q) => state = q;
  void day(DateTime d) => state = state.copyWith(day: d);
}

final classQueryProvider = NotifierProvider<ClassQueryNotifier, ClassQuery>(
  ClassQueryNotifier.new,
);

final classesProvider = FutureProvider.autoDispose
    .family<Loaded<ClassList>, ClassQuery>(
      (ref, q) => cachedGet(
        ref,
        '/classes',
        (j) => ClassList.fromJson(j as Map<String, dynamic>),
        query: q.toQuery(),
      ),
    );

final classDetailProvider = FutureProvider.autoDispose
    .family<Loaded<GymClass>, int>(
      (ref, id) => cachedGet(
        ref,
        '/classes/$id',
        (j) => GymClass.fromJson(j as Map<String, dynamic>),
      ),
    );

/// Settings: add booked classes to the phone's calendar.
final addToCalendarProvider = NotifierProvider<FlagNotifier, bool>(
  () => FlagNotifier('calendar', fallback: true),
);

int reminderId(int classId) => 100000 + classId;

/// Settings: remind an hour before each booked class.
final classRemindersProvider = NotifierProvider<FlagNotifier, bool>(
  () => FlagNotifier('reminders', fallback: true),
);

/// Schedules the local reminder an hour before [c], if reminders are on.
Future<void> scheduleClassReminder(Ref ref, GymClass c) async {
  if (!ref.read(classRemindersProvider)) return;
  await ref
      .read(localNotificationsProvider)
      .schedule(
        reminderId(c.id),
        '${c.name} at ${c.timeLabel}',
        '${c.studio}. Check how busy the gym is before you go.',
        at: c.startsAt.subtract(const Duration(hours: 1)),
        route: '/classes/${c.id}',
      );
}

class ClassesRepository {
  ClassesRepository(this._ref);
  final Ref _ref;

  void _changed([int? classId]) {
    _ref
      ..invalidate(classesProvider)
      ..invalidate(bookingsProvider)
      ..invalidate(pastBookingsProvider)
      ..invalidate(progressProvider);
    if (classId != null) _ref.invalidate(classDetailProvider(classId));
  }

  Future<Booking> book(GymClass c) async {
    final j = await _ref.read(apiClientProvider).post('/classes/${c.id}/book');
    final b = Booking.fromJson(j as Map<String, dynamic>);
    _changed(c.id);
    await _afterBooking(b.klass);
    return b;
  }

  /// Calendar entry and a reminder an hour before, as the designs promise.
  Future<void> _afterBooking(GymClass c) async {
    await scheduleClassReminder(_ref, c);
    if (_ref.read(addToCalendarProvider)) {
      await _ref
          .read(deviceActionsProvider)
          .addToCalendar(
            title: c.name,
            location: '${c.studio}, JD Gyms',
            description:
                'Booked in JD Gyms Concept. Free to cancel until '
                '${c.freeCancelLabel}.',
            start: c.startsAt,
            end: c.endsAt,
          );
    }
  }

  Future<WaitlistEntry> joinWaitlist(int classId) async {
    final j = await _ref
        .read(apiClientProvider)
        .post('/classes/$classId/waitlist');
    _changed(classId);
    return WaitlistEntry.fromJson(j as Map<String, dynamic>);
  }

  Future<void> leaveWaitlist(int entryId, int classId) async {
    await _ref.read(apiClientProvider).delete('/waitlist/$entryId');
    _changed(classId);
  }

  Future<CancelResult> cancel(int bookingId, int classId) async {
    final j = await _ref.read(apiClientProvider).delete('/bookings/$bookingId');
    await _ref.read(localNotificationsProvider).cancel(reminderId(classId));
    _changed(classId);
    return CancelResult.fromJson(j as Map<String, dynamic>);
  }

  Future<WaitlistEntry> waitlistEntry(int entryId) async {
    final j = await _ref.read(apiClientProvider).get('/waitlist/$entryId');
    return WaitlistEntry.fromJson(j as Map<String, dynamic>);
  }

  Future<Booking> claim(int entryId) async {
    final j = await _ref
        .read(apiClientProvider)
        .post('/waitlist/$entryId/claim');
    final b = Booking.fromJson(j as Map<String, dynamic>);
    _changed(b.klass.id);
    await _afterBooking(b.klass);
    return b;
  }

  Future<void> passOffer(int entryId, int classId) async {
    await _ref.read(apiClientProvider).post('/waitlist/$entryId/pass');
    _changed(classId);
  }

  Future<RatingResult> rate(
    int classId,
    int score,
    List<String> tags,
    String? comment,
  ) async {
    final j = await _ref
        .read(apiClientProvider)
        .post(
          '/classes/$classId/rating',
          body: {
            'score': score,
            'tags': tags,
            if (comment != null && comment.trim().isNotEmpty)
              'comment': comment.trim(),
          },
        );
    _changed(classId);
    _ref.invalidate(pendingRatingProvider);
    return RatingResult.fromJson(j as Map<String, dynamic>);
  }
}

final classesRepositoryProvider = Provider<ClassesRepository>(
  ClassesRepository.new,
);

/// A finished class waiting for a rating, if any.
final pendingRatingProvider = FutureProvider.autoDispose<PendingRating>((
  ref,
) async {
  final j = await ref.read(apiClientProvider).get('/ratings/pending');
  return PendingRating.fromJson(j as Map<String, dynamic>);
});
