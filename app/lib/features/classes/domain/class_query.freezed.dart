// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'class_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClassQuery {

 DateTime get day; Set<String> get types; String? get timeOfDay; Set<String> get intensities; bool get hasSpace;
/// Create a copy of ClassQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClassQueryCopyWith<ClassQuery> get copyWith => _$ClassQueryCopyWithImpl<ClassQuery>(this as ClassQuery, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClassQuery&&(identical(other.day, day) || other.day == day)&&const DeepCollectionEquality().equals(other.types, types)&&(identical(other.timeOfDay, timeOfDay) || other.timeOfDay == timeOfDay)&&const DeepCollectionEquality().equals(other.intensities, intensities)&&(identical(other.hasSpace, hasSpace) || other.hasSpace == hasSpace));
}


@override
int get hashCode => Object.hash(runtimeType,day,const DeepCollectionEquality().hash(types),timeOfDay,const DeepCollectionEquality().hash(intensities),hasSpace);

@override
String toString() {
  return 'ClassQuery(day: $day, types: $types, timeOfDay: $timeOfDay, intensities: $intensities, hasSpace: $hasSpace)';
}


}

/// @nodoc
abstract mixin class $ClassQueryCopyWith<$Res>  {
  factory $ClassQueryCopyWith(ClassQuery value, $Res Function(ClassQuery) _then) = _$ClassQueryCopyWithImpl;
@useResult
$Res call({
 DateTime day, Set<String> types, String? timeOfDay, Set<String> intensities, bool hasSpace
});




}
/// @nodoc
class _$ClassQueryCopyWithImpl<$Res>
    implements $ClassQueryCopyWith<$Res> {
  _$ClassQueryCopyWithImpl(this._self, this._then);

  final ClassQuery _self;
  final $Res Function(ClassQuery) _then;

/// Create a copy of ClassQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? types = null,Object? timeOfDay = freezed,Object? intensities = null,Object? hasSpace = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as Set<String>,timeOfDay: freezed == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as String?,intensities: null == intensities ? _self.intensities : intensities // ignore: cast_nullable_to_non_nullable
as Set<String>,hasSpace: null == hasSpace ? _self.hasSpace : hasSpace // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc


class _ClassQuery extends ClassQuery {
  const _ClassQuery({required this.day, final  Set<String> types = const <String>{}, this.timeOfDay, final  Set<String> intensities = const <String>{}, this.hasSpace = false}): _types = types,_intensities = intensities,super._();
  

@override final  DateTime day;
 final  Set<String> _types;
@override@JsonKey() Set<String> get types {
  if (_types is EqualUnmodifiableSetView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_types);
}

@override final  String? timeOfDay;
 final  Set<String> _intensities;
@override@JsonKey() Set<String> get intensities {
  if (_intensities is EqualUnmodifiableSetView) return _intensities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_intensities);
}

@override@JsonKey() final  bool hasSpace;

/// Create a copy of ClassQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClassQueryCopyWith<_ClassQuery> get copyWith => __$ClassQueryCopyWithImpl<_ClassQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClassQuery&&(identical(other.day, day) || other.day == day)&&const DeepCollectionEquality().equals(other._types, _types)&&(identical(other.timeOfDay, timeOfDay) || other.timeOfDay == timeOfDay)&&const DeepCollectionEquality().equals(other._intensities, _intensities)&&(identical(other.hasSpace, hasSpace) || other.hasSpace == hasSpace));
}


@override
int get hashCode => Object.hash(runtimeType,day,const DeepCollectionEquality().hash(_types),timeOfDay,const DeepCollectionEquality().hash(_intensities),hasSpace);

@override
String toString() {
  return 'ClassQuery(day: $day, types: $types, timeOfDay: $timeOfDay, intensities: $intensities, hasSpace: $hasSpace)';
}


}

/// @nodoc
abstract mixin class _$ClassQueryCopyWith<$Res> implements $ClassQueryCopyWith<$Res> {
  factory _$ClassQueryCopyWith(_ClassQuery value, $Res Function(_ClassQuery) _then) = __$ClassQueryCopyWithImpl;
@override @useResult
$Res call({
 DateTime day, Set<String> types, String? timeOfDay, Set<String> intensities, bool hasSpace
});




}
/// @nodoc
class __$ClassQueryCopyWithImpl<$Res>
    implements _$ClassQueryCopyWith<$Res> {
  __$ClassQueryCopyWithImpl(this._self, this._then);

  final _ClassQuery _self;
  final $Res Function(_ClassQuery) _then;

/// Create a copy of ClassQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? types = null,Object? timeOfDay = freezed,Object? intensities = null,Object? hasSpace = null,}) {
  return _then(_ClassQuery(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as Set<String>,timeOfDay: freezed == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as String?,intensities: null == intensities ? _self._intensities : intensities // ignore: cast_nullable_to_non_nullable
as Set<String>,hasSpace: null == hasSpace ? _self.hasSpace : hasSpace // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
