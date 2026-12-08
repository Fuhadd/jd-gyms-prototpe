// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProgressSummary {

 int get streakWeeks; String get streakMessage; bool get streakPaused; int get thisWeek; int get weeklyGoal; String get monthName; MonthStats get month; List<List<String>> get heatMap; List<Visit> get recent;
/// Create a copy of ProgressSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressSummaryCopyWith<ProgressSummary> get copyWith => _$ProgressSummaryCopyWithImpl<ProgressSummary>(this as ProgressSummary, _$identity);

  /// Serializes this ProgressSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressSummary&&(identical(other.streakWeeks, streakWeeks) || other.streakWeeks == streakWeeks)&&(identical(other.streakMessage, streakMessage) || other.streakMessage == streakMessage)&&(identical(other.streakPaused, streakPaused) || other.streakPaused == streakPaused)&&(identical(other.thisWeek, thisWeek) || other.thisWeek == thisWeek)&&(identical(other.weeklyGoal, weeklyGoal) || other.weeklyGoal == weeklyGoal)&&(identical(other.monthName, monthName) || other.monthName == monthName)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.heatMap, heatMap)&&const DeepCollectionEquality().equals(other.recent, recent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,streakWeeks,streakMessage,streakPaused,thisWeek,weeklyGoal,monthName,month,const DeepCollectionEquality().hash(heatMap),const DeepCollectionEquality().hash(recent));

@override
String toString() {
  return 'ProgressSummary(streakWeeks: $streakWeeks, streakMessage: $streakMessage, streakPaused: $streakPaused, thisWeek: $thisWeek, weeklyGoal: $weeklyGoal, monthName: $monthName, month: $month, heatMap: $heatMap, recent: $recent)';
}


}

/// @nodoc
abstract mixin class $ProgressSummaryCopyWith<$Res>  {
  factory $ProgressSummaryCopyWith(ProgressSummary value, $Res Function(ProgressSummary) _then) = _$ProgressSummaryCopyWithImpl;
@useResult
$Res call({
 int streakWeeks, String streakMessage, bool streakPaused, int thisWeek, int weeklyGoal, String monthName, MonthStats month, List<List<String>> heatMap, List<Visit> recent
});


$MonthStatsCopyWith<$Res> get month;

}
/// @nodoc
class _$ProgressSummaryCopyWithImpl<$Res>
    implements $ProgressSummaryCopyWith<$Res> {
  _$ProgressSummaryCopyWithImpl(this._self, this._then);

  final ProgressSummary _self;
  final $Res Function(ProgressSummary) _then;

/// Create a copy of ProgressSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? streakWeeks = null,Object? streakMessage = null,Object? streakPaused = null,Object? thisWeek = null,Object? weeklyGoal = null,Object? monthName = null,Object? month = null,Object? heatMap = null,Object? recent = null,}) {
  return _then(_self.copyWith(
streakWeeks: null == streakWeeks ? _self.streakWeeks : streakWeeks // ignore: cast_nullable_to_non_nullable
as int,streakMessage: null == streakMessage ? _self.streakMessage : streakMessage // ignore: cast_nullable_to_non_nullable
as String,streakPaused: null == streakPaused ? _self.streakPaused : streakPaused // ignore: cast_nullable_to_non_nullable
as bool,thisWeek: null == thisWeek ? _self.thisWeek : thisWeek // ignore: cast_nullable_to_non_nullable
as int,weeklyGoal: null == weeklyGoal ? _self.weeklyGoal : weeklyGoal // ignore: cast_nullable_to_non_nullable
as int,monthName: null == monthName ? _self.monthName : monthName // ignore: cast_nullable_to_non_nullable
as String,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as MonthStats,heatMap: null == heatMap ? _self.heatMap : heatMap // ignore: cast_nullable_to_non_nullable
as List<List<String>>,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as List<Visit>,
  ));
}
/// Create a copy of ProgressSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthStatsCopyWith<$Res> get month {
  
  return $MonthStatsCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _ProgressSummary implements ProgressSummary {
  const _ProgressSummary({required this.streakWeeks, required this.streakMessage, required this.streakPaused, required this.thisWeek, required this.weeklyGoal, required this.monthName, required this.month, required final  List<List<String>> heatMap, required final  List<Visit> recent}): _heatMap = heatMap,_recent = recent;
  factory _ProgressSummary.fromJson(Map<String, dynamic> json) => _$ProgressSummaryFromJson(json);

@override final  int streakWeeks;
@override final  String streakMessage;
@override final  bool streakPaused;
@override final  int thisWeek;
@override final  int weeklyGoal;
@override final  String monthName;
@override final  MonthStats month;
 final  List<List<String>> _heatMap;
@override List<List<String>> get heatMap {
  if (_heatMap is EqualUnmodifiableListView) return _heatMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_heatMap);
}

 final  List<Visit> _recent;
@override List<Visit> get recent {
  if (_recent is EqualUnmodifiableListView) return _recent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recent);
}


/// Create a copy of ProgressSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressSummaryCopyWith<_ProgressSummary> get copyWith => __$ProgressSummaryCopyWithImpl<_ProgressSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressSummary&&(identical(other.streakWeeks, streakWeeks) || other.streakWeeks == streakWeeks)&&(identical(other.streakMessage, streakMessage) || other.streakMessage == streakMessage)&&(identical(other.streakPaused, streakPaused) || other.streakPaused == streakPaused)&&(identical(other.thisWeek, thisWeek) || other.thisWeek == thisWeek)&&(identical(other.weeklyGoal, weeklyGoal) || other.weeklyGoal == weeklyGoal)&&(identical(other.monthName, monthName) || other.monthName == monthName)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other._heatMap, _heatMap)&&const DeepCollectionEquality().equals(other._recent, _recent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,streakWeeks,streakMessage,streakPaused,thisWeek,weeklyGoal,monthName,month,const DeepCollectionEquality().hash(_heatMap),const DeepCollectionEquality().hash(_recent));

@override
String toString() {
  return 'ProgressSummary(streakWeeks: $streakWeeks, streakMessage: $streakMessage, streakPaused: $streakPaused, thisWeek: $thisWeek, weeklyGoal: $weeklyGoal, monthName: $monthName, month: $month, heatMap: $heatMap, recent: $recent)';
}


}

/// @nodoc
abstract mixin class _$ProgressSummaryCopyWith<$Res> implements $ProgressSummaryCopyWith<$Res> {
  factory _$ProgressSummaryCopyWith(_ProgressSummary value, $Res Function(_ProgressSummary) _then) = __$ProgressSummaryCopyWithImpl;
@override @useResult
$Res call({
 int streakWeeks, String streakMessage, bool streakPaused, int thisWeek, int weeklyGoal, String monthName, MonthStats month, List<List<String>> heatMap, List<Visit> recent
});


@override $MonthStatsCopyWith<$Res> get month;

}
/// @nodoc
class __$ProgressSummaryCopyWithImpl<$Res>
    implements _$ProgressSummaryCopyWith<$Res> {
  __$ProgressSummaryCopyWithImpl(this._self, this._then);

  final _ProgressSummary _self;
  final $Res Function(_ProgressSummary) _then;

/// Create a copy of ProgressSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? streakWeeks = null,Object? streakMessage = null,Object? streakPaused = null,Object? thisWeek = null,Object? weeklyGoal = null,Object? monthName = null,Object? month = null,Object? heatMap = null,Object? recent = null,}) {
  return _then(_ProgressSummary(
streakWeeks: null == streakWeeks ? _self.streakWeeks : streakWeeks // ignore: cast_nullable_to_non_nullable
as int,streakMessage: null == streakMessage ? _self.streakMessage : streakMessage // ignore: cast_nullable_to_non_nullable
as String,streakPaused: null == streakPaused ? _self.streakPaused : streakPaused // ignore: cast_nullable_to_non_nullable
as bool,thisWeek: null == thisWeek ? _self.thisWeek : thisWeek // ignore: cast_nullable_to_non_nullable
as int,weeklyGoal: null == weeklyGoal ? _self.weeklyGoal : weeklyGoal // ignore: cast_nullable_to_non_nullable
as int,monthName: null == monthName ? _self.monthName : monthName // ignore: cast_nullable_to_non_nullable
as String,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as MonthStats,heatMap: null == heatMap ? _self._heatMap : heatMap // ignore: cast_nullable_to_non_nullable
as List<List<String>>,recent: null == recent ? _self._recent : recent // ignore: cast_nullable_to_non_nullable
as List<Visit>,
  ));
}

/// Create a copy of ProgressSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthStatsCopyWith<$Res> get month {
  
  return $MonthStatsCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}
}


/// @nodoc
mixin _$MonthStats {

 String get monthLabel; int get visits; String? get averageLabel; int? get changePct; String? get changeLabel; String get previousMonthLabel;
/// Create a copy of MonthStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthStatsCopyWith<MonthStats> get copyWith => _$MonthStatsCopyWithImpl<MonthStats>(this as MonthStats, _$identity);

  /// Serializes this MonthStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthStats&&(identical(other.monthLabel, monthLabel) || other.monthLabel == monthLabel)&&(identical(other.visits, visits) || other.visits == visits)&&(identical(other.averageLabel, averageLabel) || other.averageLabel == averageLabel)&&(identical(other.changePct, changePct) || other.changePct == changePct)&&(identical(other.changeLabel, changeLabel) || other.changeLabel == changeLabel)&&(identical(other.previousMonthLabel, previousMonthLabel) || other.previousMonthLabel == previousMonthLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,monthLabel,visits,averageLabel,changePct,changeLabel,previousMonthLabel);

@override
String toString() {
  return 'MonthStats(monthLabel: $monthLabel, visits: $visits, averageLabel: $averageLabel, changePct: $changePct, changeLabel: $changeLabel, previousMonthLabel: $previousMonthLabel)';
}


}

/// @nodoc
abstract mixin class $MonthStatsCopyWith<$Res>  {
  factory $MonthStatsCopyWith(MonthStats value, $Res Function(MonthStats) _then) = _$MonthStatsCopyWithImpl;
@useResult
$Res call({
 String monthLabel, int visits, String? averageLabel, int? changePct, String? changeLabel, String previousMonthLabel
});




}
/// @nodoc
class _$MonthStatsCopyWithImpl<$Res>
    implements $MonthStatsCopyWith<$Res> {
  _$MonthStatsCopyWithImpl(this._self, this._then);

  final MonthStats _self;
  final $Res Function(MonthStats) _then;

/// Create a copy of MonthStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monthLabel = null,Object? visits = null,Object? averageLabel = freezed,Object? changePct = freezed,Object? changeLabel = freezed,Object? previousMonthLabel = null,}) {
  return _then(_self.copyWith(
monthLabel: null == monthLabel ? _self.monthLabel : monthLabel // ignore: cast_nullable_to_non_nullable
as String,visits: null == visits ? _self.visits : visits // ignore: cast_nullable_to_non_nullable
as int,averageLabel: freezed == averageLabel ? _self.averageLabel : averageLabel // ignore: cast_nullable_to_non_nullable
as String?,changePct: freezed == changePct ? _self.changePct : changePct // ignore: cast_nullable_to_non_nullable
as int?,changeLabel: freezed == changeLabel ? _self.changeLabel : changeLabel // ignore: cast_nullable_to_non_nullable
as String?,previousMonthLabel: null == previousMonthLabel ? _self.previousMonthLabel : previousMonthLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _MonthStats implements MonthStats {
  const _MonthStats({required this.monthLabel, required this.visits, this.averageLabel, this.changePct, this.changeLabel, required this.previousMonthLabel});
  factory _MonthStats.fromJson(Map<String, dynamic> json) => _$MonthStatsFromJson(json);

@override final  String monthLabel;
@override final  int visits;
@override final  String? averageLabel;
@override final  int? changePct;
@override final  String? changeLabel;
@override final  String previousMonthLabel;

/// Create a copy of MonthStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthStatsCopyWith<_MonthStats> get copyWith => __$MonthStatsCopyWithImpl<_MonthStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthStats&&(identical(other.monthLabel, monthLabel) || other.monthLabel == monthLabel)&&(identical(other.visits, visits) || other.visits == visits)&&(identical(other.averageLabel, averageLabel) || other.averageLabel == averageLabel)&&(identical(other.changePct, changePct) || other.changePct == changePct)&&(identical(other.changeLabel, changeLabel) || other.changeLabel == changeLabel)&&(identical(other.previousMonthLabel, previousMonthLabel) || other.previousMonthLabel == previousMonthLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,monthLabel,visits,averageLabel,changePct,changeLabel,previousMonthLabel);

@override
String toString() {
  return 'MonthStats(monthLabel: $monthLabel, visits: $visits, averageLabel: $averageLabel, changePct: $changePct, changeLabel: $changeLabel, previousMonthLabel: $previousMonthLabel)';
}


}

/// @nodoc
abstract mixin class _$MonthStatsCopyWith<$Res> implements $MonthStatsCopyWith<$Res> {
  factory _$MonthStatsCopyWith(_MonthStats value, $Res Function(_MonthStats) _then) = __$MonthStatsCopyWithImpl;
@override @useResult
$Res call({
 String monthLabel, int visits, String? averageLabel, int? changePct, String? changeLabel, String previousMonthLabel
});




}
/// @nodoc
class __$MonthStatsCopyWithImpl<$Res>
    implements _$MonthStatsCopyWith<$Res> {
  __$MonthStatsCopyWithImpl(this._self, this._then);

  final _MonthStats _self;
  final $Res Function(_MonthStats) _then;

/// Create a copy of MonthStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monthLabel = null,Object? visits = null,Object? averageLabel = freezed,Object? changePct = freezed,Object? changeLabel = freezed,Object? previousMonthLabel = null,}) {
  return _then(_MonthStats(
monthLabel: null == monthLabel ? _self.monthLabel : monthLabel // ignore: cast_nullable_to_non_nullable
as String,visits: null == visits ? _self.visits : visits // ignore: cast_nullable_to_non_nullable
as int,averageLabel: freezed == averageLabel ? _self.averageLabel : averageLabel // ignore: cast_nullable_to_non_nullable
as String?,changePct: freezed == changePct ? _self.changePct : changePct // ignore: cast_nullable_to_non_nullable
as int?,changeLabel: freezed == changeLabel ? _self.changeLabel : changeLabel // ignore: cast_nullable_to_non_nullable
as String?,previousMonthLabel: null == previousMonthLabel ? _self.previousMonthLabel : previousMonthLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Visit {

 int get id; String get gymId; DateTime get checkedInAt; DateTime? get checkedOutAt; String get dayLabel; String get detail; String get durationLabel;
/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitCopyWith<Visit> get copyWith => _$VisitCopyWithImpl<Visit>(this as Visit, _$identity);

  /// Serializes this Visit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Visit&&(identical(other.id, id) || other.id == id)&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt)&&(identical(other.checkedOutAt, checkedOutAt) || other.checkedOutAt == checkedOutAt)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.durationLabel, durationLabel) || other.durationLabel == durationLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gymId,checkedInAt,checkedOutAt,dayLabel,detail,durationLabel);

@override
String toString() {
  return 'Visit(id: $id, gymId: $gymId, checkedInAt: $checkedInAt, checkedOutAt: $checkedOutAt, dayLabel: $dayLabel, detail: $detail, durationLabel: $durationLabel)';
}


}

/// @nodoc
abstract mixin class $VisitCopyWith<$Res>  {
  factory $VisitCopyWith(Visit value, $Res Function(Visit) _then) = _$VisitCopyWithImpl;
@useResult
$Res call({
 int id, String gymId, DateTime checkedInAt, DateTime? checkedOutAt, String dayLabel, String detail, String durationLabel
});




}
/// @nodoc
class _$VisitCopyWithImpl<$Res>
    implements $VisitCopyWith<$Res> {
  _$VisitCopyWithImpl(this._self, this._then);

  final Visit _self;
  final $Res Function(Visit) _then;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gymId = null,Object? checkedInAt = null,Object? checkedOutAt = freezed,Object? dayLabel = null,Object? detail = null,Object? durationLabel = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,checkedInAt: null == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime,checkedOutAt: freezed == checkedOutAt ? _self.checkedOutAt : checkedOutAt // ignore: cast_nullable_to_non_nullable
as DateTime?,dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,durationLabel: null == durationLabel ? _self.durationLabel : durationLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Visit implements Visit {
  const _Visit({required this.id, required this.gymId, required this.checkedInAt, this.checkedOutAt, required this.dayLabel, required this.detail, required this.durationLabel});
  factory _Visit.fromJson(Map<String, dynamic> json) => _$VisitFromJson(json);

@override final  int id;
@override final  String gymId;
@override final  DateTime checkedInAt;
@override final  DateTime? checkedOutAt;
@override final  String dayLabel;
@override final  String detail;
@override final  String durationLabel;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitCopyWith<_Visit> get copyWith => __$VisitCopyWithImpl<_Visit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisitToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Visit&&(identical(other.id, id) || other.id == id)&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt)&&(identical(other.checkedOutAt, checkedOutAt) || other.checkedOutAt == checkedOutAt)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.durationLabel, durationLabel) || other.durationLabel == durationLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gymId,checkedInAt,checkedOutAt,dayLabel,detail,durationLabel);

@override
String toString() {
  return 'Visit(id: $id, gymId: $gymId, checkedInAt: $checkedInAt, checkedOutAt: $checkedOutAt, dayLabel: $dayLabel, detail: $detail, durationLabel: $durationLabel)';
}


}

/// @nodoc
abstract mixin class _$VisitCopyWith<$Res> implements $VisitCopyWith<$Res> {
  factory _$VisitCopyWith(_Visit value, $Res Function(_Visit) _then) = __$VisitCopyWithImpl;
@override @useResult
$Res call({
 int id, String gymId, DateTime checkedInAt, DateTime? checkedOutAt, String dayLabel, String detail, String durationLabel
});




}
/// @nodoc
class __$VisitCopyWithImpl<$Res>
    implements _$VisitCopyWith<$Res> {
  __$VisitCopyWithImpl(this._self, this._then);

  final _Visit _self;
  final $Res Function(_Visit) _then;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gymId = null,Object? checkedInAt = null,Object? checkedOutAt = freezed,Object? dayLabel = null,Object? detail = null,Object? durationLabel = null,}) {
  return _then(_Visit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,checkedInAt: null == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime,checkedOutAt: freezed == checkedOutAt ? _self.checkedOutAt : checkedOutAt // ignore: cast_nullable_to_non_nullable
as DateTime?,dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,durationLabel: null == durationLabel ? _self.durationLabel : durationLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
