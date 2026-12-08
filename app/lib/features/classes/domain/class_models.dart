// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'class_models.freezed.dart';
part 'class_models.g.dart';

/// `ClassSummary` from the API.
@freezed
abstract class GymClass with _$GymClass {
  const factory GymClass({
    required int id,
    required String gymId,
    required String name,
    String? brand,
    required String category,
    required String intensity,
    required DateTime startsAt,
    required DateTime endsAt,
    required String timeLabel,
    required String endTimeLabel,
    required String dayLabel,
    required String partOfDay,
    required int durationMin,
    required String studio,
    required String instructor,
    String? coverInstructor,
    required int capacity,
    required int spacesLeft,
    required String spaceLabel,
    required String spacesText,
    required bool lowSpaces,
    required int waitlistCount,
    String? usuallyFullBy,
    required String state,
    int? bookingId,
    String? spotLabel,
    int? waitlistId,
    int? waitlistPosition,
    required String freeCancelUntil,
    required String freeCancelLabel,
    required String reminderLabel,
  }) = _GymClass;

  factory GymClass.fromJson(Map<String, dynamic> json) =>
      _$GymClassFromJson(json);
}

/// `ClassList` from the API.
@freezed
abstract class ClassList with _$ClassList {
  const factory ClassList({
    required DateTime date,
    required String gymId,
    required String gymName,
    required List<GymClass> classes,
    required int totalForDay,
    required int upcomingBookings,
  }) = _ClassList;

  factory ClassList.fromJson(Map<String, dynamic> json) =>
      _$ClassListFromJson(json);
}

/// `BookingOut` from the API.
@freezed
abstract class Booking with _$Booking {
  const factory Booking({
    required int id,
    required String status,
    String? spotLabel,
    required DateTime createdAt,
    @Default(false) bool rated,
    @Default(false) bool attended,
    @JsonKey(name: 'class') required GymClass klass,
  }) = _Booking;

  factory Booking.fromJson(Map<String, dynamic> json) =>
      _$BookingFromJson(json);
}

/// `WaitlistOut` from the API.
@freezed
abstract class WaitlistEntry with _$WaitlistEntry {
  const factory WaitlistEntry({
    required int id,
    required String status,
    int? position,
    DateTime? offerExpiresAt,
    int? offerSecondsLeft,
    @JsonKey(name: 'class') required GymClass klass,
  }) = _WaitlistEntry;

  factory WaitlistEntry.fromJson(Map<String, dynamic> json) =>
      _$WaitlistEntryFromJson(json);
}

/// `BookingsResponse` from the API.
@freezed
abstract class BookingsData with _$BookingsData {
  const factory BookingsData({
    required List<Booking> bookings,
    required List<WaitlistEntry> waitlist,
  }) = _BookingsData;

  factory BookingsData.fromJson(Map<String, dynamic> json) =>
      _$BookingsDataFromJson(json);
}

/// `CancelResponse` from the API.
@freezed
abstract class CancelResult with _$CancelResult {
  const factory CancelResult({required bool late, required String message}) =
      _CancelResult;

  factory CancelResult.fromJson(Map<String, dynamic> json) =>
      _$CancelResultFromJson(json);
}

/// `PendingRating` from the API.
@freezed
abstract class PendingRating with _$PendingRating {
  const factory PendingRating({@JsonKey(name: 'class') GymClass? klass}) =
      _PendingRating;

  factory PendingRating.fromJson(Map<String, dynamic> json) =>
      _$PendingRatingFromJson(json);
}

/// `RatingOut` from the API.
@freezed
abstract class RatingResult with _$RatingResult {
  const factory RatingResult({
    required int id,
    required int score,
    required String message,
  }) = _RatingResult;

  factory RatingResult.fromJson(Map<String, dynamic> json) =>
      _$RatingResultFromJson(json);
}
