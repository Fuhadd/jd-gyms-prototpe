// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GymClass _$GymClassFromJson(Map<String, dynamic> json) => _GymClass(
  id: (json['id'] as num).toInt(),
  gymId: json['gym_id'] as String,
  name: json['name'] as String,
  brand: json['brand'] as String?,
  category: json['category'] as String,
  intensity: json['intensity'] as String,
  startsAt: DateTime.parse(json['starts_at'] as String),
  endsAt: DateTime.parse(json['ends_at'] as String),
  timeLabel: json['time_label'] as String,
  endTimeLabel: json['end_time_label'] as String,
  dayLabel: json['day_label'] as String,
  partOfDay: json['part_of_day'] as String,
  durationMin: (json['duration_min'] as num).toInt(),
  studio: json['studio'] as String,
  instructor: json['instructor'] as String,
  coverInstructor: json['cover_instructor'] as String?,
  capacity: (json['capacity'] as num).toInt(),
  spacesLeft: (json['spaces_left'] as num).toInt(),
  spaceLabel: json['space_label'] as String,
  spacesText: json['spaces_text'] as String,
  lowSpaces: json['low_spaces'] as bool,
  waitlistCount: (json['waitlist_count'] as num).toInt(),
  usuallyFullBy: json['usually_full_by'] as String?,
  state: json['state'] as String,
  bookingId: (json['booking_id'] as num?)?.toInt(),
  spotLabel: json['spot_label'] as String?,
  waitlistId: (json['waitlist_id'] as num?)?.toInt(),
  waitlistPosition: (json['waitlist_position'] as num?)?.toInt(),
  freeCancelUntil: json['free_cancel_until'] as String,
  freeCancelLabel: json['free_cancel_label'] as String,
  reminderLabel: json['reminder_label'] as String,
);

Map<String, dynamic> _$GymClassToJson(_GymClass instance) => <String, dynamic>{
  'id': instance.id,
  'gym_id': instance.gymId,
  'name': instance.name,
  'brand': instance.brand,
  'category': instance.category,
  'intensity': instance.intensity,
  'starts_at': instance.startsAt.toIso8601String(),
  'ends_at': instance.endsAt.toIso8601String(),
  'time_label': instance.timeLabel,
  'end_time_label': instance.endTimeLabel,
  'day_label': instance.dayLabel,
  'part_of_day': instance.partOfDay,
  'duration_min': instance.durationMin,
  'studio': instance.studio,
  'instructor': instance.instructor,
  'cover_instructor': instance.coverInstructor,
  'capacity': instance.capacity,
  'spaces_left': instance.spacesLeft,
  'space_label': instance.spaceLabel,
  'spaces_text': instance.spacesText,
  'low_spaces': instance.lowSpaces,
  'waitlist_count': instance.waitlistCount,
  'usually_full_by': instance.usuallyFullBy,
  'state': instance.state,
  'booking_id': instance.bookingId,
  'spot_label': instance.spotLabel,
  'waitlist_id': instance.waitlistId,
  'waitlist_position': instance.waitlistPosition,
  'free_cancel_until': instance.freeCancelUntil,
  'free_cancel_label': instance.freeCancelLabel,
  'reminder_label': instance.reminderLabel,
};

_ClassList _$ClassListFromJson(Map<String, dynamic> json) => _ClassList(
  date: DateTime.parse(json['date'] as String),
  gymId: json['gym_id'] as String,
  gymName: json['gym_name'] as String,
  classes: (json['classes'] as List<dynamic>)
      .map((e) => GymClass.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalForDay: (json['total_for_day'] as num).toInt(),
  upcomingBookings: (json['upcoming_bookings'] as num).toInt(),
);

Map<String, dynamic> _$ClassListToJson(_ClassList instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'gym_id': instance.gymId,
      'gym_name': instance.gymName,
      'classes': instance.classes.map((e) => e.toJson()).toList(),
      'total_for_day': instance.totalForDay,
      'upcoming_bookings': instance.upcomingBookings,
    };

_Booking _$BookingFromJson(Map<String, dynamic> json) => _Booking(
  id: (json['id'] as num).toInt(),
  status: json['status'] as String,
  spotLabel: json['spot_label'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  rated: json['rated'] as bool? ?? false,
  attended: json['attended'] as bool? ?? false,
  klass: GymClass.fromJson(json['class'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BookingToJson(_Booking instance) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'spot_label': instance.spotLabel,
  'created_at': instance.createdAt.toIso8601String(),
  'rated': instance.rated,
  'attended': instance.attended,
  'class': instance.klass.toJson(),
};

_WaitlistEntry _$WaitlistEntryFromJson(Map<String, dynamic> json) =>
    _WaitlistEntry(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String,
      position: (json['position'] as num?)?.toInt(),
      offerExpiresAt: json['offer_expires_at'] == null
          ? null
          : DateTime.parse(json['offer_expires_at'] as String),
      offerSecondsLeft: (json['offer_seconds_left'] as num?)?.toInt(),
      klass: GymClass.fromJson(json['class'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WaitlistEntryToJson(_WaitlistEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'position': instance.position,
      'offer_expires_at': instance.offerExpiresAt?.toIso8601String(),
      'offer_seconds_left': instance.offerSecondsLeft,
      'class': instance.klass.toJson(),
    };

_BookingsData _$BookingsDataFromJson(Map<String, dynamic> json) =>
    _BookingsData(
      bookings: (json['bookings'] as List<dynamic>)
          .map((e) => Booking.fromJson(e as Map<String, dynamic>))
          .toList(),
      waitlist: (json['waitlist'] as List<dynamic>)
          .map((e) => WaitlistEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BookingsDataToJson(_BookingsData instance) =>
    <String, dynamic>{
      'bookings': instance.bookings.map((e) => e.toJson()).toList(),
      'waitlist': instance.waitlist.map((e) => e.toJson()).toList(),
    };

_CancelResult _$CancelResultFromJson(Map<String, dynamic> json) =>
    _CancelResult(
      late: json['late'] as bool,
      message: json['message'] as String,
    );

Map<String, dynamic> _$CancelResultToJson(_CancelResult instance) =>
    <String, dynamic>{'late': instance.late, 'message': instance.message};

_PendingRating _$PendingRatingFromJson(Map<String, dynamic> json) =>
    _PendingRating(
      klass: json['class'] == null
          ? null
          : GymClass.fromJson(json['class'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PendingRatingToJson(_PendingRating instance) =>
    <String, dynamic>{'class': instance.klass?.toJson()};

_RatingResult _$RatingResultFromJson(Map<String, dynamic> json) =>
    _RatingResult(
      id: (json['id'] as num).toInt(),
      score: (json['score'] as num).toInt(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$RatingResultToJson(_RatingResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'score': instance.score,
      'message': instance.message,
    };
