// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuietAlert {

 int get id; String get gymId; int get threshold; bool get active; String get message;
/// Create a copy of QuietAlert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuietAlertCopyWith<QuietAlert> get copyWith => _$QuietAlertCopyWithImpl<QuietAlert>(this as QuietAlert, _$identity);

  /// Serializes this QuietAlert to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuietAlert&&(identical(other.id, id) || other.id == id)&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.active, active) || other.active == active)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gymId,threshold,active,message);

@override
String toString() {
  return 'QuietAlert(id: $id, gymId: $gymId, threshold: $threshold, active: $active, message: $message)';
}


}

/// @nodoc
abstract mixin class $QuietAlertCopyWith<$Res>  {
  factory $QuietAlertCopyWith(QuietAlert value, $Res Function(QuietAlert) _then) = _$QuietAlertCopyWithImpl;
@useResult
$Res call({
 int id, String gymId, int threshold, bool active, String message
});




}
/// @nodoc
class _$QuietAlertCopyWithImpl<$Res>
    implements $QuietAlertCopyWith<$Res> {
  _$QuietAlertCopyWithImpl(this._self, this._then);

  final QuietAlert _self;
  final $Res Function(QuietAlert) _then;

/// Create a copy of QuietAlert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gymId = null,Object? threshold = null,Object? active = null,Object? message = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _QuietAlert implements QuietAlert {
  const _QuietAlert({required this.id, required this.gymId, required this.threshold, required this.active, required this.message});
  factory _QuietAlert.fromJson(Map<String, dynamic> json) => _$QuietAlertFromJson(json);

@override final  int id;
@override final  String gymId;
@override final  int threshold;
@override final  bool active;
@override final  String message;

/// Create a copy of QuietAlert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuietAlertCopyWith<_QuietAlert> get copyWith => __$QuietAlertCopyWithImpl<_QuietAlert>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuietAlertToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuietAlert&&(identical(other.id, id) || other.id == id)&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.active, active) || other.active == active)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gymId,threshold,active,message);

@override
String toString() {
  return 'QuietAlert(id: $id, gymId: $gymId, threshold: $threshold, active: $active, message: $message)';
}


}

/// @nodoc
abstract mixin class _$QuietAlertCopyWith<$Res> implements $QuietAlertCopyWith<$Res> {
  factory _$QuietAlertCopyWith(_QuietAlert value, $Res Function(_QuietAlert) _then) = __$QuietAlertCopyWithImpl;
@override @useResult
$Res call({
 int id, String gymId, int threshold, bool active, String message
});




}
/// @nodoc
class __$QuietAlertCopyWithImpl<$Res>
    implements _$QuietAlertCopyWith<$Res> {
  __$QuietAlertCopyWithImpl(this._self, this._then);

  final _QuietAlert _self;
  final $Res Function(_QuietAlert) _then;

/// Create a copy of QuietAlert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gymId = null,Object? threshold = null,Object? active = null,Object? message = null,}) {
  return _then(_QuietAlert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
