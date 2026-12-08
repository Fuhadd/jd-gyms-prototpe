// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'class_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GymClass {

 int get id; String get gymId; String get name; String? get brand; String get category; String get intensity; DateTime get startsAt; DateTime get endsAt; String get timeLabel; String get endTimeLabel; String get dayLabel; String get partOfDay; int get durationMin; String get studio; String get instructor; String? get coverInstructor; int get capacity; int get spacesLeft; String get spaceLabel; String get spacesText; bool get lowSpaces; int get waitlistCount; String? get usuallyFullBy; String get state; int? get bookingId; String? get spotLabel; int? get waitlistId; int? get waitlistPosition; String get freeCancelUntil; String get freeCancelLabel; String get reminderLabel;
/// Create a copy of GymClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GymClassCopyWith<GymClass> get copyWith => _$GymClassCopyWithImpl<GymClass>(this as GymClass, _$identity);

  /// Serializes this GymClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GymClass&&(identical(other.id, id) || other.id == id)&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.name, name) || other.name == name)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.category, category) || other.category == category)&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel)&&(identical(other.endTimeLabel, endTimeLabel) || other.endTimeLabel == endTimeLabel)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.partOfDay, partOfDay) || other.partOfDay == partOfDay)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.studio, studio) || other.studio == studio)&&(identical(other.instructor, instructor) || other.instructor == instructor)&&(identical(other.coverInstructor, coverInstructor) || other.coverInstructor == coverInstructor)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.spacesLeft, spacesLeft) || other.spacesLeft == spacesLeft)&&(identical(other.spaceLabel, spaceLabel) || other.spaceLabel == spaceLabel)&&(identical(other.spacesText, spacesText) || other.spacesText == spacesText)&&(identical(other.lowSpaces, lowSpaces) || other.lowSpaces == lowSpaces)&&(identical(other.waitlistCount, waitlistCount) || other.waitlistCount == waitlistCount)&&(identical(other.usuallyFullBy, usuallyFullBy) || other.usuallyFullBy == usuallyFullBy)&&(identical(other.state, state) || other.state == state)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.spotLabel, spotLabel) || other.spotLabel == spotLabel)&&(identical(other.waitlistId, waitlistId) || other.waitlistId == waitlistId)&&(identical(other.waitlistPosition, waitlistPosition) || other.waitlistPosition == waitlistPosition)&&(identical(other.freeCancelUntil, freeCancelUntil) || other.freeCancelUntil == freeCancelUntil)&&(identical(other.freeCancelLabel, freeCancelLabel) || other.freeCancelLabel == freeCancelLabel)&&(identical(other.reminderLabel, reminderLabel) || other.reminderLabel == reminderLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,gymId,name,brand,category,intensity,startsAt,endsAt,timeLabel,endTimeLabel,dayLabel,partOfDay,durationMin,studio,instructor,coverInstructor,capacity,spacesLeft,spaceLabel,spacesText,lowSpaces,waitlistCount,usuallyFullBy,state,bookingId,spotLabel,waitlistId,waitlistPosition,freeCancelUntil,freeCancelLabel,reminderLabel]);

@override
String toString() {
  return 'GymClass(id: $id, gymId: $gymId, name: $name, brand: $brand, category: $category, intensity: $intensity, startsAt: $startsAt, endsAt: $endsAt, timeLabel: $timeLabel, endTimeLabel: $endTimeLabel, dayLabel: $dayLabel, partOfDay: $partOfDay, durationMin: $durationMin, studio: $studio, instructor: $instructor, coverInstructor: $coverInstructor, capacity: $capacity, spacesLeft: $spacesLeft, spaceLabel: $spaceLabel, spacesText: $spacesText, lowSpaces: $lowSpaces, waitlistCount: $waitlistCount, usuallyFullBy: $usuallyFullBy, state: $state, bookingId: $bookingId, spotLabel: $spotLabel, waitlistId: $waitlistId, waitlistPosition: $waitlistPosition, freeCancelUntil: $freeCancelUntil, freeCancelLabel: $freeCancelLabel, reminderLabel: $reminderLabel)';
}


}

/// @nodoc
abstract mixin class $GymClassCopyWith<$Res>  {
  factory $GymClassCopyWith(GymClass value, $Res Function(GymClass) _then) = _$GymClassCopyWithImpl;
@useResult
$Res call({
 int id, String gymId, String name, String? brand, String category, String intensity, DateTime startsAt, DateTime endsAt, String timeLabel, String endTimeLabel, String dayLabel, String partOfDay, int durationMin, String studio, String instructor, String? coverInstructor, int capacity, int spacesLeft, String spaceLabel, String spacesText, bool lowSpaces, int waitlistCount, String? usuallyFullBy, String state, int? bookingId, String? spotLabel, int? waitlistId, int? waitlistPosition, String freeCancelUntil, String freeCancelLabel, String reminderLabel
});




}
/// @nodoc
class _$GymClassCopyWithImpl<$Res>
    implements $GymClassCopyWith<$Res> {
  _$GymClassCopyWithImpl(this._self, this._then);

  final GymClass _self;
  final $Res Function(GymClass) _then;

/// Create a copy of GymClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gymId = null,Object? name = null,Object? brand = freezed,Object? category = null,Object? intensity = null,Object? startsAt = null,Object? endsAt = null,Object? timeLabel = null,Object? endTimeLabel = null,Object? dayLabel = null,Object? partOfDay = null,Object? durationMin = null,Object? studio = null,Object? instructor = null,Object? coverInstructor = freezed,Object? capacity = null,Object? spacesLeft = null,Object? spaceLabel = null,Object? spacesText = null,Object? lowSpaces = null,Object? waitlistCount = null,Object? usuallyFullBy = freezed,Object? state = null,Object? bookingId = freezed,Object? spotLabel = freezed,Object? waitlistId = freezed,Object? waitlistPosition = freezed,Object? freeCancelUntil = null,Object? freeCancelLabel = null,Object? reminderLabel = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,endTimeLabel: null == endTimeLabel ? _self.endTimeLabel : endTimeLabel // ignore: cast_nullable_to_non_nullable
as String,dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,partOfDay: null == partOfDay ? _self.partOfDay : partOfDay // ignore: cast_nullable_to_non_nullable
as String,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,studio: null == studio ? _self.studio : studio // ignore: cast_nullable_to_non_nullable
as String,instructor: null == instructor ? _self.instructor : instructor // ignore: cast_nullable_to_non_nullable
as String,coverInstructor: freezed == coverInstructor ? _self.coverInstructor : coverInstructor // ignore: cast_nullable_to_non_nullable
as String?,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,spacesLeft: null == spacesLeft ? _self.spacesLeft : spacesLeft // ignore: cast_nullable_to_non_nullable
as int,spaceLabel: null == spaceLabel ? _self.spaceLabel : spaceLabel // ignore: cast_nullable_to_non_nullable
as String,spacesText: null == spacesText ? _self.spacesText : spacesText // ignore: cast_nullable_to_non_nullable
as String,lowSpaces: null == lowSpaces ? _self.lowSpaces : lowSpaces // ignore: cast_nullable_to_non_nullable
as bool,waitlistCount: null == waitlistCount ? _self.waitlistCount : waitlistCount // ignore: cast_nullable_to_non_nullable
as int,usuallyFullBy: freezed == usuallyFullBy ? _self.usuallyFullBy : usuallyFullBy // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int?,spotLabel: freezed == spotLabel ? _self.spotLabel : spotLabel // ignore: cast_nullable_to_non_nullable
as String?,waitlistId: freezed == waitlistId ? _self.waitlistId : waitlistId // ignore: cast_nullable_to_non_nullable
as int?,waitlistPosition: freezed == waitlistPosition ? _self.waitlistPosition : waitlistPosition // ignore: cast_nullable_to_non_nullable
as int?,freeCancelUntil: null == freeCancelUntil ? _self.freeCancelUntil : freeCancelUntil // ignore: cast_nullable_to_non_nullable
as String,freeCancelLabel: null == freeCancelLabel ? _self.freeCancelLabel : freeCancelLabel // ignore: cast_nullable_to_non_nullable
as String,reminderLabel: null == reminderLabel ? _self.reminderLabel : reminderLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _GymClass implements GymClass {
  const _GymClass({required this.id, required this.gymId, required this.name, this.brand, required this.category, required this.intensity, required this.startsAt, required this.endsAt, required this.timeLabel, required this.endTimeLabel, required this.dayLabel, required this.partOfDay, required this.durationMin, required this.studio, required this.instructor, this.coverInstructor, required this.capacity, required this.spacesLeft, required this.spaceLabel, required this.spacesText, required this.lowSpaces, required this.waitlistCount, this.usuallyFullBy, required this.state, this.bookingId, this.spotLabel, this.waitlistId, this.waitlistPosition, required this.freeCancelUntil, required this.freeCancelLabel, required this.reminderLabel});
  factory _GymClass.fromJson(Map<String, dynamic> json) => _$GymClassFromJson(json);

@override final  int id;
@override final  String gymId;
@override final  String name;
@override final  String? brand;
@override final  String category;
@override final  String intensity;
@override final  DateTime startsAt;
@override final  DateTime endsAt;
@override final  String timeLabel;
@override final  String endTimeLabel;
@override final  String dayLabel;
@override final  String partOfDay;
@override final  int durationMin;
@override final  String studio;
@override final  String instructor;
@override final  String? coverInstructor;
@override final  int capacity;
@override final  int spacesLeft;
@override final  String spaceLabel;
@override final  String spacesText;
@override final  bool lowSpaces;
@override final  int waitlistCount;
@override final  String? usuallyFullBy;
@override final  String state;
@override final  int? bookingId;
@override final  String? spotLabel;
@override final  int? waitlistId;
@override final  int? waitlistPosition;
@override final  String freeCancelUntil;
@override final  String freeCancelLabel;
@override final  String reminderLabel;

/// Create a copy of GymClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GymClassCopyWith<_GymClass> get copyWith => __$GymClassCopyWithImpl<_GymClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GymClassToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GymClass&&(identical(other.id, id) || other.id == id)&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.name, name) || other.name == name)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.category, category) || other.category == category)&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel)&&(identical(other.endTimeLabel, endTimeLabel) || other.endTimeLabel == endTimeLabel)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.partOfDay, partOfDay) || other.partOfDay == partOfDay)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.studio, studio) || other.studio == studio)&&(identical(other.instructor, instructor) || other.instructor == instructor)&&(identical(other.coverInstructor, coverInstructor) || other.coverInstructor == coverInstructor)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.spacesLeft, spacesLeft) || other.spacesLeft == spacesLeft)&&(identical(other.spaceLabel, spaceLabel) || other.spaceLabel == spaceLabel)&&(identical(other.spacesText, spacesText) || other.spacesText == spacesText)&&(identical(other.lowSpaces, lowSpaces) || other.lowSpaces == lowSpaces)&&(identical(other.waitlistCount, waitlistCount) || other.waitlistCount == waitlistCount)&&(identical(other.usuallyFullBy, usuallyFullBy) || other.usuallyFullBy == usuallyFullBy)&&(identical(other.state, state) || other.state == state)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.spotLabel, spotLabel) || other.spotLabel == spotLabel)&&(identical(other.waitlistId, waitlistId) || other.waitlistId == waitlistId)&&(identical(other.waitlistPosition, waitlistPosition) || other.waitlistPosition == waitlistPosition)&&(identical(other.freeCancelUntil, freeCancelUntil) || other.freeCancelUntil == freeCancelUntil)&&(identical(other.freeCancelLabel, freeCancelLabel) || other.freeCancelLabel == freeCancelLabel)&&(identical(other.reminderLabel, reminderLabel) || other.reminderLabel == reminderLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,gymId,name,brand,category,intensity,startsAt,endsAt,timeLabel,endTimeLabel,dayLabel,partOfDay,durationMin,studio,instructor,coverInstructor,capacity,spacesLeft,spaceLabel,spacesText,lowSpaces,waitlistCount,usuallyFullBy,state,bookingId,spotLabel,waitlistId,waitlistPosition,freeCancelUntil,freeCancelLabel,reminderLabel]);

@override
String toString() {
  return 'GymClass(id: $id, gymId: $gymId, name: $name, brand: $brand, category: $category, intensity: $intensity, startsAt: $startsAt, endsAt: $endsAt, timeLabel: $timeLabel, endTimeLabel: $endTimeLabel, dayLabel: $dayLabel, partOfDay: $partOfDay, durationMin: $durationMin, studio: $studio, instructor: $instructor, coverInstructor: $coverInstructor, capacity: $capacity, spacesLeft: $spacesLeft, spaceLabel: $spaceLabel, spacesText: $spacesText, lowSpaces: $lowSpaces, waitlistCount: $waitlistCount, usuallyFullBy: $usuallyFullBy, state: $state, bookingId: $bookingId, spotLabel: $spotLabel, waitlistId: $waitlistId, waitlistPosition: $waitlistPosition, freeCancelUntil: $freeCancelUntil, freeCancelLabel: $freeCancelLabel, reminderLabel: $reminderLabel)';
}


}

/// @nodoc
abstract mixin class _$GymClassCopyWith<$Res> implements $GymClassCopyWith<$Res> {
  factory _$GymClassCopyWith(_GymClass value, $Res Function(_GymClass) _then) = __$GymClassCopyWithImpl;
@override @useResult
$Res call({
 int id, String gymId, String name, String? brand, String category, String intensity, DateTime startsAt, DateTime endsAt, String timeLabel, String endTimeLabel, String dayLabel, String partOfDay, int durationMin, String studio, String instructor, String? coverInstructor, int capacity, int spacesLeft, String spaceLabel, String spacesText, bool lowSpaces, int waitlistCount, String? usuallyFullBy, String state, int? bookingId, String? spotLabel, int? waitlistId, int? waitlistPosition, String freeCancelUntil, String freeCancelLabel, String reminderLabel
});




}
/// @nodoc
class __$GymClassCopyWithImpl<$Res>
    implements _$GymClassCopyWith<$Res> {
  __$GymClassCopyWithImpl(this._self, this._then);

  final _GymClass _self;
  final $Res Function(_GymClass) _then;

/// Create a copy of GymClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gymId = null,Object? name = null,Object? brand = freezed,Object? category = null,Object? intensity = null,Object? startsAt = null,Object? endsAt = null,Object? timeLabel = null,Object? endTimeLabel = null,Object? dayLabel = null,Object? partOfDay = null,Object? durationMin = null,Object? studio = null,Object? instructor = null,Object? coverInstructor = freezed,Object? capacity = null,Object? spacesLeft = null,Object? spaceLabel = null,Object? spacesText = null,Object? lowSpaces = null,Object? waitlistCount = null,Object? usuallyFullBy = freezed,Object? state = null,Object? bookingId = freezed,Object? spotLabel = freezed,Object? waitlistId = freezed,Object? waitlistPosition = freezed,Object? freeCancelUntil = null,Object? freeCancelLabel = null,Object? reminderLabel = null,}) {
  return _then(_GymClass(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,endTimeLabel: null == endTimeLabel ? _self.endTimeLabel : endTimeLabel // ignore: cast_nullable_to_non_nullable
as String,dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,partOfDay: null == partOfDay ? _self.partOfDay : partOfDay // ignore: cast_nullable_to_non_nullable
as String,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,studio: null == studio ? _self.studio : studio // ignore: cast_nullable_to_non_nullable
as String,instructor: null == instructor ? _self.instructor : instructor // ignore: cast_nullable_to_non_nullable
as String,coverInstructor: freezed == coverInstructor ? _self.coverInstructor : coverInstructor // ignore: cast_nullable_to_non_nullable
as String?,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,spacesLeft: null == spacesLeft ? _self.spacesLeft : spacesLeft // ignore: cast_nullable_to_non_nullable
as int,spaceLabel: null == spaceLabel ? _self.spaceLabel : spaceLabel // ignore: cast_nullable_to_non_nullable
as String,spacesText: null == spacesText ? _self.spacesText : spacesText // ignore: cast_nullable_to_non_nullable
as String,lowSpaces: null == lowSpaces ? _self.lowSpaces : lowSpaces // ignore: cast_nullable_to_non_nullable
as bool,waitlistCount: null == waitlistCount ? _self.waitlistCount : waitlistCount // ignore: cast_nullable_to_non_nullable
as int,usuallyFullBy: freezed == usuallyFullBy ? _self.usuallyFullBy : usuallyFullBy // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int?,spotLabel: freezed == spotLabel ? _self.spotLabel : spotLabel // ignore: cast_nullable_to_non_nullable
as String?,waitlistId: freezed == waitlistId ? _self.waitlistId : waitlistId // ignore: cast_nullable_to_non_nullable
as int?,waitlistPosition: freezed == waitlistPosition ? _self.waitlistPosition : waitlistPosition // ignore: cast_nullable_to_non_nullable
as int?,freeCancelUntil: null == freeCancelUntil ? _self.freeCancelUntil : freeCancelUntil // ignore: cast_nullable_to_non_nullable
as String,freeCancelLabel: null == freeCancelLabel ? _self.freeCancelLabel : freeCancelLabel // ignore: cast_nullable_to_non_nullable
as String,reminderLabel: null == reminderLabel ? _self.reminderLabel : reminderLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ClassList {

 DateTime get date; String get gymId; String get gymName; List<GymClass> get classes; int get totalForDay; int get upcomingBookings;
/// Create a copy of ClassList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClassListCopyWith<ClassList> get copyWith => _$ClassListCopyWithImpl<ClassList>(this as ClassList, _$identity);

  /// Serializes this ClassList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClassList&&(identical(other.date, date) || other.date == date)&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.gymName, gymName) || other.gymName == gymName)&&const DeepCollectionEquality().equals(other.classes, classes)&&(identical(other.totalForDay, totalForDay) || other.totalForDay == totalForDay)&&(identical(other.upcomingBookings, upcomingBookings) || other.upcomingBookings == upcomingBookings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,gymId,gymName,const DeepCollectionEquality().hash(classes),totalForDay,upcomingBookings);

@override
String toString() {
  return 'ClassList(date: $date, gymId: $gymId, gymName: $gymName, classes: $classes, totalForDay: $totalForDay, upcomingBookings: $upcomingBookings)';
}


}

/// @nodoc
abstract mixin class $ClassListCopyWith<$Res>  {
  factory $ClassListCopyWith(ClassList value, $Res Function(ClassList) _then) = _$ClassListCopyWithImpl;
@useResult
$Res call({
 DateTime date, String gymId, String gymName, List<GymClass> classes, int totalForDay, int upcomingBookings
});




}
/// @nodoc
class _$ClassListCopyWithImpl<$Res>
    implements $ClassListCopyWith<$Res> {
  _$ClassListCopyWithImpl(this._self, this._then);

  final ClassList _self;
  final $Res Function(ClassList) _then;

/// Create a copy of ClassList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? gymId = null,Object? gymName = null,Object? classes = null,Object? totalForDay = null,Object? upcomingBookings = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,gymName: null == gymName ? _self.gymName : gymName // ignore: cast_nullable_to_non_nullable
as String,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<GymClass>,totalForDay: null == totalForDay ? _self.totalForDay : totalForDay // ignore: cast_nullable_to_non_nullable
as int,upcomingBookings: null == upcomingBookings ? _self.upcomingBookings : upcomingBookings // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ClassList implements ClassList {
  const _ClassList({required this.date, required this.gymId, required this.gymName, required final  List<GymClass> classes, required this.totalForDay, required this.upcomingBookings}): _classes = classes;
  factory _ClassList.fromJson(Map<String, dynamic> json) => _$ClassListFromJson(json);

@override final  DateTime date;
@override final  String gymId;
@override final  String gymName;
 final  List<GymClass> _classes;
@override List<GymClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}

@override final  int totalForDay;
@override final  int upcomingBookings;

/// Create a copy of ClassList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClassListCopyWith<_ClassList> get copyWith => __$ClassListCopyWithImpl<_ClassList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClassListToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClassList&&(identical(other.date, date) || other.date == date)&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.gymName, gymName) || other.gymName == gymName)&&const DeepCollectionEquality().equals(other._classes, _classes)&&(identical(other.totalForDay, totalForDay) || other.totalForDay == totalForDay)&&(identical(other.upcomingBookings, upcomingBookings) || other.upcomingBookings == upcomingBookings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,gymId,gymName,const DeepCollectionEquality().hash(_classes),totalForDay,upcomingBookings);

@override
String toString() {
  return 'ClassList(date: $date, gymId: $gymId, gymName: $gymName, classes: $classes, totalForDay: $totalForDay, upcomingBookings: $upcomingBookings)';
}


}

/// @nodoc
abstract mixin class _$ClassListCopyWith<$Res> implements $ClassListCopyWith<$Res> {
  factory _$ClassListCopyWith(_ClassList value, $Res Function(_ClassList) _then) = __$ClassListCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, String gymId, String gymName, List<GymClass> classes, int totalForDay, int upcomingBookings
});




}
/// @nodoc
class __$ClassListCopyWithImpl<$Res>
    implements _$ClassListCopyWith<$Res> {
  __$ClassListCopyWithImpl(this._self, this._then);

  final _ClassList _self;
  final $Res Function(_ClassList) _then;

/// Create a copy of ClassList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? gymId = null,Object? gymName = null,Object? classes = null,Object? totalForDay = null,Object? upcomingBookings = null,}) {
  return _then(_ClassList(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,gymName: null == gymName ? _self.gymName : gymName // ignore: cast_nullable_to_non_nullable
as String,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<GymClass>,totalForDay: null == totalForDay ? _self.totalForDay : totalForDay // ignore: cast_nullable_to_non_nullable
as int,upcomingBookings: null == upcomingBookings ? _self.upcomingBookings : upcomingBookings // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Booking {

 int get id; String get status; String? get spotLabel; DateTime get createdAt; bool get rated; bool get attended;@JsonKey(name: 'class') GymClass get klass;
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCopyWith<Booking> get copyWith => _$BookingCopyWithImpl<Booking>(this as Booking, _$identity);

  /// Serializes this Booking to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.spotLabel, spotLabel) || other.spotLabel == spotLabel)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.rated, rated) || other.rated == rated)&&(identical(other.attended, attended) || other.attended == attended)&&(identical(other.klass, klass) || other.klass == klass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,spotLabel,createdAt,rated,attended,klass);

@override
String toString() {
  return 'Booking(id: $id, status: $status, spotLabel: $spotLabel, createdAt: $createdAt, rated: $rated, attended: $attended, klass: $klass)';
}


}

/// @nodoc
abstract mixin class $BookingCopyWith<$Res>  {
  factory $BookingCopyWith(Booking value, $Res Function(Booking) _then) = _$BookingCopyWithImpl;
@useResult
$Res call({
 int id, String status, String? spotLabel, DateTime createdAt, bool rated, bool attended,@JsonKey(name: 'class') GymClass klass
});


$GymClassCopyWith<$Res> get klass;

}
/// @nodoc
class _$BookingCopyWithImpl<$Res>
    implements $BookingCopyWith<$Res> {
  _$BookingCopyWithImpl(this._self, this._then);

  final Booking _self;
  final $Res Function(Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? spotLabel = freezed,Object? createdAt = null,Object? rated = null,Object? attended = null,Object? klass = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,spotLabel: freezed == spotLabel ? _self.spotLabel : spotLabel // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,rated: null == rated ? _self.rated : rated // ignore: cast_nullable_to_non_nullable
as bool,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as bool,klass: null == klass ? _self.klass : klass // ignore: cast_nullable_to_non_nullable
as GymClass,
  ));
}
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GymClassCopyWith<$Res> get klass {
  
  return $GymClassCopyWith<$Res>(_self.klass, (value) {
    return _then(_self.copyWith(klass: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _Booking implements Booking {
  const _Booking({required this.id, required this.status, this.spotLabel, required this.createdAt, this.rated = false, this.attended = false, @JsonKey(name: 'class') required this.klass});
  factory _Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);

@override final  int id;
@override final  String status;
@override final  String? spotLabel;
@override final  DateTime createdAt;
@override@JsonKey() final  bool rated;
@override@JsonKey() final  bool attended;
@override@JsonKey(name: 'class') final  GymClass klass;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCopyWith<_Booking> get copyWith => __$BookingCopyWithImpl<_Booking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.spotLabel, spotLabel) || other.spotLabel == spotLabel)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.rated, rated) || other.rated == rated)&&(identical(other.attended, attended) || other.attended == attended)&&(identical(other.klass, klass) || other.klass == klass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,spotLabel,createdAt,rated,attended,klass);

@override
String toString() {
  return 'Booking(id: $id, status: $status, spotLabel: $spotLabel, createdAt: $createdAt, rated: $rated, attended: $attended, klass: $klass)';
}


}

/// @nodoc
abstract mixin class _$BookingCopyWith<$Res> implements $BookingCopyWith<$Res> {
  factory _$BookingCopyWith(_Booking value, $Res Function(_Booking) _then) = __$BookingCopyWithImpl;
@override @useResult
$Res call({
 int id, String status, String? spotLabel, DateTime createdAt, bool rated, bool attended,@JsonKey(name: 'class') GymClass klass
});


@override $GymClassCopyWith<$Res> get klass;

}
/// @nodoc
class __$BookingCopyWithImpl<$Res>
    implements _$BookingCopyWith<$Res> {
  __$BookingCopyWithImpl(this._self, this._then);

  final _Booking _self;
  final $Res Function(_Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? spotLabel = freezed,Object? createdAt = null,Object? rated = null,Object? attended = null,Object? klass = null,}) {
  return _then(_Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,spotLabel: freezed == spotLabel ? _self.spotLabel : spotLabel // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,rated: null == rated ? _self.rated : rated // ignore: cast_nullable_to_non_nullable
as bool,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as bool,klass: null == klass ? _self.klass : klass // ignore: cast_nullable_to_non_nullable
as GymClass,
  ));
}

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GymClassCopyWith<$Res> get klass {
  
  return $GymClassCopyWith<$Res>(_self.klass, (value) {
    return _then(_self.copyWith(klass: value));
  });
}
}


/// @nodoc
mixin _$WaitlistEntry {

 int get id; String get status; int? get position; DateTime? get offerExpiresAt; int? get offerSecondsLeft;@JsonKey(name: 'class') GymClass get klass;
/// Create a copy of WaitlistEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaitlistEntryCopyWith<WaitlistEntry> get copyWith => _$WaitlistEntryCopyWithImpl<WaitlistEntry>(this as WaitlistEntry, _$identity);

  /// Serializes this WaitlistEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaitlistEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.position, position) || other.position == position)&&(identical(other.offerExpiresAt, offerExpiresAt) || other.offerExpiresAt == offerExpiresAt)&&(identical(other.offerSecondsLeft, offerSecondsLeft) || other.offerSecondsLeft == offerSecondsLeft)&&(identical(other.klass, klass) || other.klass == klass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,position,offerExpiresAt,offerSecondsLeft,klass);

@override
String toString() {
  return 'WaitlistEntry(id: $id, status: $status, position: $position, offerExpiresAt: $offerExpiresAt, offerSecondsLeft: $offerSecondsLeft, klass: $klass)';
}


}

/// @nodoc
abstract mixin class $WaitlistEntryCopyWith<$Res>  {
  factory $WaitlistEntryCopyWith(WaitlistEntry value, $Res Function(WaitlistEntry) _then) = _$WaitlistEntryCopyWithImpl;
@useResult
$Res call({
 int id, String status, int? position, DateTime? offerExpiresAt, int? offerSecondsLeft,@JsonKey(name: 'class') GymClass klass
});


$GymClassCopyWith<$Res> get klass;

}
/// @nodoc
class _$WaitlistEntryCopyWithImpl<$Res>
    implements $WaitlistEntryCopyWith<$Res> {
  _$WaitlistEntryCopyWithImpl(this._self, this._then);

  final WaitlistEntry _self;
  final $Res Function(WaitlistEntry) _then;

/// Create a copy of WaitlistEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? position = freezed,Object? offerExpiresAt = freezed,Object? offerSecondsLeft = freezed,Object? klass = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,offerExpiresAt: freezed == offerExpiresAt ? _self.offerExpiresAt : offerExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,offerSecondsLeft: freezed == offerSecondsLeft ? _self.offerSecondsLeft : offerSecondsLeft // ignore: cast_nullable_to_non_nullable
as int?,klass: null == klass ? _self.klass : klass // ignore: cast_nullable_to_non_nullable
as GymClass,
  ));
}
/// Create a copy of WaitlistEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GymClassCopyWith<$Res> get klass {
  
  return $GymClassCopyWith<$Res>(_self.klass, (value) {
    return _then(_self.copyWith(klass: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _WaitlistEntry implements WaitlistEntry {
  const _WaitlistEntry({required this.id, required this.status, this.position, this.offerExpiresAt, this.offerSecondsLeft, @JsonKey(name: 'class') required this.klass});
  factory _WaitlistEntry.fromJson(Map<String, dynamic> json) => _$WaitlistEntryFromJson(json);

@override final  int id;
@override final  String status;
@override final  int? position;
@override final  DateTime? offerExpiresAt;
@override final  int? offerSecondsLeft;
@override@JsonKey(name: 'class') final  GymClass klass;

/// Create a copy of WaitlistEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaitlistEntryCopyWith<_WaitlistEntry> get copyWith => __$WaitlistEntryCopyWithImpl<_WaitlistEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaitlistEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaitlistEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.position, position) || other.position == position)&&(identical(other.offerExpiresAt, offerExpiresAt) || other.offerExpiresAt == offerExpiresAt)&&(identical(other.offerSecondsLeft, offerSecondsLeft) || other.offerSecondsLeft == offerSecondsLeft)&&(identical(other.klass, klass) || other.klass == klass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,position,offerExpiresAt,offerSecondsLeft,klass);

@override
String toString() {
  return 'WaitlistEntry(id: $id, status: $status, position: $position, offerExpiresAt: $offerExpiresAt, offerSecondsLeft: $offerSecondsLeft, klass: $klass)';
}


}

/// @nodoc
abstract mixin class _$WaitlistEntryCopyWith<$Res> implements $WaitlistEntryCopyWith<$Res> {
  factory _$WaitlistEntryCopyWith(_WaitlistEntry value, $Res Function(_WaitlistEntry) _then) = __$WaitlistEntryCopyWithImpl;
@override @useResult
$Res call({
 int id, String status, int? position, DateTime? offerExpiresAt, int? offerSecondsLeft,@JsonKey(name: 'class') GymClass klass
});


@override $GymClassCopyWith<$Res> get klass;

}
/// @nodoc
class __$WaitlistEntryCopyWithImpl<$Res>
    implements _$WaitlistEntryCopyWith<$Res> {
  __$WaitlistEntryCopyWithImpl(this._self, this._then);

  final _WaitlistEntry _self;
  final $Res Function(_WaitlistEntry) _then;

/// Create a copy of WaitlistEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? position = freezed,Object? offerExpiresAt = freezed,Object? offerSecondsLeft = freezed,Object? klass = null,}) {
  return _then(_WaitlistEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,offerExpiresAt: freezed == offerExpiresAt ? _self.offerExpiresAt : offerExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,offerSecondsLeft: freezed == offerSecondsLeft ? _self.offerSecondsLeft : offerSecondsLeft // ignore: cast_nullable_to_non_nullable
as int?,klass: null == klass ? _self.klass : klass // ignore: cast_nullable_to_non_nullable
as GymClass,
  ));
}

/// Create a copy of WaitlistEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GymClassCopyWith<$Res> get klass {
  
  return $GymClassCopyWith<$Res>(_self.klass, (value) {
    return _then(_self.copyWith(klass: value));
  });
}
}


/// @nodoc
mixin _$BookingsData {

 List<Booking> get bookings; List<WaitlistEntry> get waitlist;
/// Create a copy of BookingsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingsDataCopyWith<BookingsData> get copyWith => _$BookingsDataCopyWithImpl<BookingsData>(this as BookingsData, _$identity);

  /// Serializes this BookingsData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingsData&&const DeepCollectionEquality().equals(other.bookings, bookings)&&const DeepCollectionEquality().equals(other.waitlist, waitlist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bookings),const DeepCollectionEquality().hash(waitlist));

@override
String toString() {
  return 'BookingsData(bookings: $bookings, waitlist: $waitlist)';
}


}

/// @nodoc
abstract mixin class $BookingsDataCopyWith<$Res>  {
  factory $BookingsDataCopyWith(BookingsData value, $Res Function(BookingsData) _then) = _$BookingsDataCopyWithImpl;
@useResult
$Res call({
 List<Booking> bookings, List<WaitlistEntry> waitlist
});




}
/// @nodoc
class _$BookingsDataCopyWithImpl<$Res>
    implements $BookingsDataCopyWith<$Res> {
  _$BookingsDataCopyWithImpl(this._self, this._then);

  final BookingsData _self;
  final $Res Function(BookingsData) _then;

/// Create a copy of BookingsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookings = null,Object? waitlist = null,}) {
  return _then(_self.copyWith(
bookings: null == bookings ? _self.bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<Booking>,waitlist: null == waitlist ? _self.waitlist : waitlist // ignore: cast_nullable_to_non_nullable
as List<WaitlistEntry>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _BookingsData implements BookingsData {
  const _BookingsData({required final  List<Booking> bookings, required final  List<WaitlistEntry> waitlist}): _bookings = bookings,_waitlist = waitlist;
  factory _BookingsData.fromJson(Map<String, dynamic> json) => _$BookingsDataFromJson(json);

 final  List<Booking> _bookings;
@override List<Booking> get bookings {
  if (_bookings is EqualUnmodifiableListView) return _bookings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookings);
}

 final  List<WaitlistEntry> _waitlist;
@override List<WaitlistEntry> get waitlist {
  if (_waitlist is EqualUnmodifiableListView) return _waitlist;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_waitlist);
}


/// Create a copy of BookingsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingsDataCopyWith<_BookingsData> get copyWith => __$BookingsDataCopyWithImpl<_BookingsData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingsDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingsData&&const DeepCollectionEquality().equals(other._bookings, _bookings)&&const DeepCollectionEquality().equals(other._waitlist, _waitlist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bookings),const DeepCollectionEquality().hash(_waitlist));

@override
String toString() {
  return 'BookingsData(bookings: $bookings, waitlist: $waitlist)';
}


}

/// @nodoc
abstract mixin class _$BookingsDataCopyWith<$Res> implements $BookingsDataCopyWith<$Res> {
  factory _$BookingsDataCopyWith(_BookingsData value, $Res Function(_BookingsData) _then) = __$BookingsDataCopyWithImpl;
@override @useResult
$Res call({
 List<Booking> bookings, List<WaitlistEntry> waitlist
});




}
/// @nodoc
class __$BookingsDataCopyWithImpl<$Res>
    implements _$BookingsDataCopyWith<$Res> {
  __$BookingsDataCopyWithImpl(this._self, this._then);

  final _BookingsData _self;
  final $Res Function(_BookingsData) _then;

/// Create a copy of BookingsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookings = null,Object? waitlist = null,}) {
  return _then(_BookingsData(
bookings: null == bookings ? _self._bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<Booking>,waitlist: null == waitlist ? _self._waitlist : waitlist // ignore: cast_nullable_to_non_nullable
as List<WaitlistEntry>,
  ));
}


}


/// @nodoc
mixin _$CancelResult {

 bool get late; String get message;
/// Create a copy of CancelResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancelResultCopyWith<CancelResult> get copyWith => _$CancelResultCopyWithImpl<CancelResult>(this as CancelResult, _$identity);

  /// Serializes this CancelResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelResult&&(identical(other.late, late) || other.late == late)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,late,message);

@override
String toString() {
  return 'CancelResult(late: $late, message: $message)';
}


}

/// @nodoc
abstract mixin class $CancelResultCopyWith<$Res>  {
  factory $CancelResultCopyWith(CancelResult value, $Res Function(CancelResult) _then) = _$CancelResultCopyWithImpl;
@useResult
$Res call({
 bool late, String message
});




}
/// @nodoc
class _$CancelResultCopyWithImpl<$Res>
    implements $CancelResultCopyWith<$Res> {
  _$CancelResultCopyWithImpl(this._self, this._then);

  final CancelResult _self;
  final $Res Function(CancelResult) _then;

/// Create a copy of CancelResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? late = null,Object? message = null,}) {
  return _then(_self.copyWith(
late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _CancelResult implements CancelResult {
  const _CancelResult({required this.late, required this.message});
  factory _CancelResult.fromJson(Map<String, dynamic> json) => _$CancelResultFromJson(json);

@override final  bool late;
@override final  String message;

/// Create a copy of CancelResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancelResultCopyWith<_CancelResult> get copyWith => __$CancelResultCopyWithImpl<_CancelResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CancelResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelResult&&(identical(other.late, late) || other.late == late)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,late,message);

@override
String toString() {
  return 'CancelResult(late: $late, message: $message)';
}


}

/// @nodoc
abstract mixin class _$CancelResultCopyWith<$Res> implements $CancelResultCopyWith<$Res> {
  factory _$CancelResultCopyWith(_CancelResult value, $Res Function(_CancelResult) _then) = __$CancelResultCopyWithImpl;
@override @useResult
$Res call({
 bool late, String message
});




}
/// @nodoc
class __$CancelResultCopyWithImpl<$Res>
    implements _$CancelResultCopyWith<$Res> {
  __$CancelResultCopyWithImpl(this._self, this._then);

  final _CancelResult _self;
  final $Res Function(_CancelResult) _then;

/// Create a copy of CancelResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? late = null,Object? message = null,}) {
  return _then(_CancelResult(
late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PendingRating {

@JsonKey(name: 'class') GymClass? get klass;
/// Create a copy of PendingRating
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingRatingCopyWith<PendingRating> get copyWith => _$PendingRatingCopyWithImpl<PendingRating>(this as PendingRating, _$identity);

  /// Serializes this PendingRating to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingRating&&(identical(other.klass, klass) || other.klass == klass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,klass);

@override
String toString() {
  return 'PendingRating(klass: $klass)';
}


}

/// @nodoc
abstract mixin class $PendingRatingCopyWith<$Res>  {
  factory $PendingRatingCopyWith(PendingRating value, $Res Function(PendingRating) _then) = _$PendingRatingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'class') GymClass? klass
});


$GymClassCopyWith<$Res>? get klass;

}
/// @nodoc
class _$PendingRatingCopyWithImpl<$Res>
    implements $PendingRatingCopyWith<$Res> {
  _$PendingRatingCopyWithImpl(this._self, this._then);

  final PendingRating _self;
  final $Res Function(PendingRating) _then;

/// Create a copy of PendingRating
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? klass = freezed,}) {
  return _then(_self.copyWith(
klass: freezed == klass ? _self.klass : klass // ignore: cast_nullable_to_non_nullable
as GymClass?,
  ));
}
/// Create a copy of PendingRating
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GymClassCopyWith<$Res>? get klass {
    if (_self.klass == null) {
    return null;
  }

  return $GymClassCopyWith<$Res>(_self.klass!, (value) {
    return _then(_self.copyWith(klass: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _PendingRating implements PendingRating {
  const _PendingRating({@JsonKey(name: 'class') this.klass});
  factory _PendingRating.fromJson(Map<String, dynamic> json) => _$PendingRatingFromJson(json);

@override@JsonKey(name: 'class') final  GymClass? klass;

/// Create a copy of PendingRating
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingRatingCopyWith<_PendingRating> get copyWith => __$PendingRatingCopyWithImpl<_PendingRating>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingRatingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingRating&&(identical(other.klass, klass) || other.klass == klass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,klass);

@override
String toString() {
  return 'PendingRating(klass: $klass)';
}


}

/// @nodoc
abstract mixin class _$PendingRatingCopyWith<$Res> implements $PendingRatingCopyWith<$Res> {
  factory _$PendingRatingCopyWith(_PendingRating value, $Res Function(_PendingRating) _then) = __$PendingRatingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'class') GymClass? klass
});


@override $GymClassCopyWith<$Res>? get klass;

}
/// @nodoc
class __$PendingRatingCopyWithImpl<$Res>
    implements _$PendingRatingCopyWith<$Res> {
  __$PendingRatingCopyWithImpl(this._self, this._then);

  final _PendingRating _self;
  final $Res Function(_PendingRating) _then;

/// Create a copy of PendingRating
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? klass = freezed,}) {
  return _then(_PendingRating(
klass: freezed == klass ? _self.klass : klass // ignore: cast_nullable_to_non_nullable
as GymClass?,
  ));
}

/// Create a copy of PendingRating
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GymClassCopyWith<$Res>? get klass {
    if (_self.klass == null) {
    return null;
  }

  return $GymClassCopyWith<$Res>(_self.klass!, (value) {
    return _then(_self.copyWith(klass: value));
  });
}
}


/// @nodoc
mixin _$RatingResult {

 int get id; int get score; String get message;
/// Create a copy of RatingResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RatingResultCopyWith<RatingResult> get copyWith => _$RatingResultCopyWithImpl<RatingResult>(this as RatingResult, _$identity);

  /// Serializes this RatingResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RatingResult&&(identical(other.id, id) || other.id == id)&&(identical(other.score, score) || other.score == score)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,score,message);

@override
String toString() {
  return 'RatingResult(id: $id, score: $score, message: $message)';
}


}

/// @nodoc
abstract mixin class $RatingResultCopyWith<$Res>  {
  factory $RatingResultCopyWith(RatingResult value, $Res Function(RatingResult) _then) = _$RatingResultCopyWithImpl;
@useResult
$Res call({
 int id, int score, String message
});




}
/// @nodoc
class _$RatingResultCopyWithImpl<$Res>
    implements $RatingResultCopyWith<$Res> {
  _$RatingResultCopyWithImpl(this._self, this._then);

  final RatingResult _self;
  final $Res Function(RatingResult) _then;

/// Create a copy of RatingResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? score = null,Object? message = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _RatingResult implements RatingResult {
  const _RatingResult({required this.id, required this.score, required this.message});
  factory _RatingResult.fromJson(Map<String, dynamic> json) => _$RatingResultFromJson(json);

@override final  int id;
@override final  int score;
@override final  String message;

/// Create a copy of RatingResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RatingResultCopyWith<_RatingResult> get copyWith => __$RatingResultCopyWithImpl<_RatingResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RatingResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingResult&&(identical(other.id, id) || other.id == id)&&(identical(other.score, score) || other.score == score)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,score,message);

@override
String toString() {
  return 'RatingResult(id: $id, score: $score, message: $message)';
}


}

/// @nodoc
abstract mixin class _$RatingResultCopyWith<$Res> implements $RatingResultCopyWith<$Res> {
  factory _$RatingResultCopyWith(_RatingResult value, $Res Function(_RatingResult) _then) = __$RatingResultCopyWithImpl;
@override @useResult
$Res call({
 int id, int score, String message
});




}
/// @nodoc
class __$RatingResultCopyWithImpl<$Res>
    implements _$RatingResultCopyWith<$Res> {
  __$RatingResultCopyWithImpl(this._self, this._then);

  final _RatingResult _self;
  final $Res Function(_RatingResult) _then;

/// Create a copy of RatingResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? score = null,Object? message = null,}) {
  return _then(_RatingResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
