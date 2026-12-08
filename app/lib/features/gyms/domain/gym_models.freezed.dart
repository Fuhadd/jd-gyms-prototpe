// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gym_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GymSummary {

 String get id; String get name; String get town; String get address; double get lat; double get lon; double get distanceMi; String get distanceLabel; String get opening; int get count; int get capacity;@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel get level; String get levelLabel; bool get isHome;
/// Create a copy of GymSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GymSummaryCopyWith<GymSummary> get copyWith => _$GymSummaryCopyWithImpl<GymSummary>(this as GymSummary, _$identity);

  /// Serializes this GymSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GymSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.town, town) || other.town == town)&&(identical(other.address, address) || other.address == address)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.distanceMi, distanceMi) || other.distanceMi == distanceMi)&&(identical(other.distanceLabel, distanceLabel) || other.distanceLabel == distanceLabel)&&(identical(other.opening, opening) || other.opening == opening)&&(identical(other.count, count) || other.count == count)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.level, level) || other.level == level)&&(identical(other.levelLabel, levelLabel) || other.levelLabel == levelLabel)&&(identical(other.isHome, isHome) || other.isHome == isHome));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,town,address,lat,lon,distanceMi,distanceLabel,opening,count,capacity,level,levelLabel,isHome);

@override
String toString() {
  return 'GymSummary(id: $id, name: $name, town: $town, address: $address, lat: $lat, lon: $lon, distanceMi: $distanceMi, distanceLabel: $distanceLabel, opening: $opening, count: $count, capacity: $capacity, level: $level, levelLabel: $levelLabel, isHome: $isHome)';
}


}

/// @nodoc
abstract mixin class $GymSummaryCopyWith<$Res>  {
  factory $GymSummaryCopyWith(GymSummary value, $Res Function(GymSummary) _then) = _$GymSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String town, String address, double lat, double lon, double distanceMi, String distanceLabel, String opening, int count, int capacity,@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel level, String levelLabel, bool isHome
});




}
/// @nodoc
class _$GymSummaryCopyWithImpl<$Res>
    implements $GymSummaryCopyWith<$Res> {
  _$GymSummaryCopyWithImpl(this._self, this._then);

  final GymSummary _self;
  final $Res Function(GymSummary) _then;

/// Create a copy of GymSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? town = null,Object? address = null,Object? lat = null,Object? lon = null,Object? distanceMi = null,Object? distanceLabel = null,Object? opening = null,Object? count = null,Object? capacity = null,Object? level = null,Object? levelLabel = null,Object? isHome = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,town: null == town ? _self.town : town // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,distanceMi: null == distanceMi ? _self.distanceMi : distanceMi // ignore: cast_nullable_to_non_nullable
as double,distanceLabel: null == distanceLabel ? _self.distanceLabel : distanceLabel // ignore: cast_nullable_to_non_nullable
as String,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as BusyLevel,levelLabel: null == levelLabel ? _self.levelLabel : levelLabel // ignore: cast_nullable_to_non_nullable
as String,isHome: null == isHome ? _self.isHome : isHome // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _GymSummary implements GymSummary {
  const _GymSummary({required this.id, required this.name, required this.town, required this.address, required this.lat, required this.lon, required this.distanceMi, required this.distanceLabel, required this.opening, required this.count, required this.capacity, @JsonKey(unknownEnumValue: BusyLevel.quiet) required this.level, required this.levelLabel, required this.isHome});
  factory _GymSummary.fromJson(Map<String, dynamic> json) => _$GymSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String town;
@override final  String address;
@override final  double lat;
@override final  double lon;
@override final  double distanceMi;
@override final  String distanceLabel;
@override final  String opening;
@override final  int count;
@override final  int capacity;
@override@JsonKey(unknownEnumValue: BusyLevel.quiet) final  BusyLevel level;
@override final  String levelLabel;
@override final  bool isHome;

/// Create a copy of GymSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GymSummaryCopyWith<_GymSummary> get copyWith => __$GymSummaryCopyWithImpl<_GymSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GymSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GymSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.town, town) || other.town == town)&&(identical(other.address, address) || other.address == address)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.distanceMi, distanceMi) || other.distanceMi == distanceMi)&&(identical(other.distanceLabel, distanceLabel) || other.distanceLabel == distanceLabel)&&(identical(other.opening, opening) || other.opening == opening)&&(identical(other.count, count) || other.count == count)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.level, level) || other.level == level)&&(identical(other.levelLabel, levelLabel) || other.levelLabel == levelLabel)&&(identical(other.isHome, isHome) || other.isHome == isHome));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,town,address,lat,lon,distanceMi,distanceLabel,opening,count,capacity,level,levelLabel,isHome);

@override
String toString() {
  return 'GymSummary(id: $id, name: $name, town: $town, address: $address, lat: $lat, lon: $lon, distanceMi: $distanceMi, distanceLabel: $distanceLabel, opening: $opening, count: $count, capacity: $capacity, level: $level, levelLabel: $levelLabel, isHome: $isHome)';
}


}

/// @nodoc
abstract mixin class _$GymSummaryCopyWith<$Res> implements $GymSummaryCopyWith<$Res> {
  factory _$GymSummaryCopyWith(_GymSummary value, $Res Function(_GymSummary) _then) = __$GymSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String town, String address, double lat, double lon, double distanceMi, String distanceLabel, String opening, int count, int capacity,@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel level, String levelLabel, bool isHome
});




}
/// @nodoc
class __$GymSummaryCopyWithImpl<$Res>
    implements _$GymSummaryCopyWith<$Res> {
  __$GymSummaryCopyWithImpl(this._self, this._then);

  final _GymSummary _self;
  final $Res Function(_GymSummary) _then;

/// Create a copy of GymSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? town = null,Object? address = null,Object? lat = null,Object? lon = null,Object? distanceMi = null,Object? distanceLabel = null,Object? opening = null,Object? count = null,Object? capacity = null,Object? level = null,Object? levelLabel = null,Object? isHome = null,}) {
  return _then(_GymSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,town: null == town ? _self.town : town // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,distanceMi: null == distanceMi ? _self.distanceMi : distanceMi // ignore: cast_nullable_to_non_nullable
as double,distanceLabel: null == distanceLabel ? _self.distanceLabel : distanceLabel // ignore: cast_nullable_to_non_nullable
as String,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as BusyLevel,levelLabel: null == levelLabel ? _self.levelLabel : levelLabel // ignore: cast_nullable_to_non_nullable
as String,isHome: null == isHome ? _self.isHome : isHome // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$GymDetail {

 String get id; String get name; String get town; String get address; double get lat; double get lon; double get distanceMi; String get distanceLabel; String get opening; int get count; int get capacity;@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel get level; String get levelLabel; bool get isHome; String get phone; String get email; String get staffedWeekdays; String get staffedWeekend; bool get staffedNow; String get staffedToday; List<String> get facilities; String? get usuallyBusyFrom;
/// Create a copy of GymDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GymDetailCopyWith<GymDetail> get copyWith => _$GymDetailCopyWithImpl<GymDetail>(this as GymDetail, _$identity);

  /// Serializes this GymDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GymDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.town, town) || other.town == town)&&(identical(other.address, address) || other.address == address)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.distanceMi, distanceMi) || other.distanceMi == distanceMi)&&(identical(other.distanceLabel, distanceLabel) || other.distanceLabel == distanceLabel)&&(identical(other.opening, opening) || other.opening == opening)&&(identical(other.count, count) || other.count == count)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.level, level) || other.level == level)&&(identical(other.levelLabel, levelLabel) || other.levelLabel == levelLabel)&&(identical(other.isHome, isHome) || other.isHome == isHome)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.staffedWeekdays, staffedWeekdays) || other.staffedWeekdays == staffedWeekdays)&&(identical(other.staffedWeekend, staffedWeekend) || other.staffedWeekend == staffedWeekend)&&(identical(other.staffedNow, staffedNow) || other.staffedNow == staffedNow)&&(identical(other.staffedToday, staffedToday) || other.staffedToday == staffedToday)&&const DeepCollectionEquality().equals(other.facilities, facilities)&&(identical(other.usuallyBusyFrom, usuallyBusyFrom) || other.usuallyBusyFrom == usuallyBusyFrom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,town,address,lat,lon,distanceMi,distanceLabel,opening,count,capacity,level,levelLabel,isHome,phone,email,staffedWeekdays,staffedWeekend,staffedNow,staffedToday,const DeepCollectionEquality().hash(facilities),usuallyBusyFrom]);

@override
String toString() {
  return 'GymDetail(id: $id, name: $name, town: $town, address: $address, lat: $lat, lon: $lon, distanceMi: $distanceMi, distanceLabel: $distanceLabel, opening: $opening, count: $count, capacity: $capacity, level: $level, levelLabel: $levelLabel, isHome: $isHome, phone: $phone, email: $email, staffedWeekdays: $staffedWeekdays, staffedWeekend: $staffedWeekend, staffedNow: $staffedNow, staffedToday: $staffedToday, facilities: $facilities, usuallyBusyFrom: $usuallyBusyFrom)';
}


}

/// @nodoc
abstract mixin class $GymDetailCopyWith<$Res>  {
  factory $GymDetailCopyWith(GymDetail value, $Res Function(GymDetail) _then) = _$GymDetailCopyWithImpl;
@useResult
$Res call({
 String id, String name, String town, String address, double lat, double lon, double distanceMi, String distanceLabel, String opening, int count, int capacity,@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel level, String levelLabel, bool isHome, String phone, String email, String staffedWeekdays, String staffedWeekend, bool staffedNow, String staffedToday, List<String> facilities, String? usuallyBusyFrom
});




}
/// @nodoc
class _$GymDetailCopyWithImpl<$Res>
    implements $GymDetailCopyWith<$Res> {
  _$GymDetailCopyWithImpl(this._self, this._then);

  final GymDetail _self;
  final $Res Function(GymDetail) _then;

/// Create a copy of GymDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? town = null,Object? address = null,Object? lat = null,Object? lon = null,Object? distanceMi = null,Object? distanceLabel = null,Object? opening = null,Object? count = null,Object? capacity = null,Object? level = null,Object? levelLabel = null,Object? isHome = null,Object? phone = null,Object? email = null,Object? staffedWeekdays = null,Object? staffedWeekend = null,Object? staffedNow = null,Object? staffedToday = null,Object? facilities = null,Object? usuallyBusyFrom = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,town: null == town ? _self.town : town // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,distanceMi: null == distanceMi ? _self.distanceMi : distanceMi // ignore: cast_nullable_to_non_nullable
as double,distanceLabel: null == distanceLabel ? _self.distanceLabel : distanceLabel // ignore: cast_nullable_to_non_nullable
as String,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as BusyLevel,levelLabel: null == levelLabel ? _self.levelLabel : levelLabel // ignore: cast_nullable_to_non_nullable
as String,isHome: null == isHome ? _self.isHome : isHome // ignore: cast_nullable_to_non_nullable
as bool,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,staffedWeekdays: null == staffedWeekdays ? _self.staffedWeekdays : staffedWeekdays // ignore: cast_nullable_to_non_nullable
as String,staffedWeekend: null == staffedWeekend ? _self.staffedWeekend : staffedWeekend // ignore: cast_nullable_to_non_nullable
as String,staffedNow: null == staffedNow ? _self.staffedNow : staffedNow // ignore: cast_nullable_to_non_nullable
as bool,staffedToday: null == staffedToday ? _self.staffedToday : staffedToday // ignore: cast_nullable_to_non_nullable
as String,facilities: null == facilities ? _self.facilities : facilities // ignore: cast_nullable_to_non_nullable
as List<String>,usuallyBusyFrom: freezed == usuallyBusyFrom ? _self.usuallyBusyFrom : usuallyBusyFrom // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _GymDetail implements GymDetail {
  const _GymDetail({required this.id, required this.name, required this.town, required this.address, required this.lat, required this.lon, required this.distanceMi, required this.distanceLabel, required this.opening, required this.count, required this.capacity, @JsonKey(unknownEnumValue: BusyLevel.quiet) required this.level, required this.levelLabel, required this.isHome, required this.phone, required this.email, required this.staffedWeekdays, required this.staffedWeekend, required this.staffedNow, required this.staffedToday, required final  List<String> facilities, this.usuallyBusyFrom}): _facilities = facilities;
  factory _GymDetail.fromJson(Map<String, dynamic> json) => _$GymDetailFromJson(json);

@override final  String id;
@override final  String name;
@override final  String town;
@override final  String address;
@override final  double lat;
@override final  double lon;
@override final  double distanceMi;
@override final  String distanceLabel;
@override final  String opening;
@override final  int count;
@override final  int capacity;
@override@JsonKey(unknownEnumValue: BusyLevel.quiet) final  BusyLevel level;
@override final  String levelLabel;
@override final  bool isHome;
@override final  String phone;
@override final  String email;
@override final  String staffedWeekdays;
@override final  String staffedWeekend;
@override final  bool staffedNow;
@override final  String staffedToday;
 final  List<String> _facilities;
@override List<String> get facilities {
  if (_facilities is EqualUnmodifiableListView) return _facilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_facilities);
}

@override final  String? usuallyBusyFrom;

/// Create a copy of GymDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GymDetailCopyWith<_GymDetail> get copyWith => __$GymDetailCopyWithImpl<_GymDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GymDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GymDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.town, town) || other.town == town)&&(identical(other.address, address) || other.address == address)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.distanceMi, distanceMi) || other.distanceMi == distanceMi)&&(identical(other.distanceLabel, distanceLabel) || other.distanceLabel == distanceLabel)&&(identical(other.opening, opening) || other.opening == opening)&&(identical(other.count, count) || other.count == count)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.level, level) || other.level == level)&&(identical(other.levelLabel, levelLabel) || other.levelLabel == levelLabel)&&(identical(other.isHome, isHome) || other.isHome == isHome)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.staffedWeekdays, staffedWeekdays) || other.staffedWeekdays == staffedWeekdays)&&(identical(other.staffedWeekend, staffedWeekend) || other.staffedWeekend == staffedWeekend)&&(identical(other.staffedNow, staffedNow) || other.staffedNow == staffedNow)&&(identical(other.staffedToday, staffedToday) || other.staffedToday == staffedToday)&&const DeepCollectionEquality().equals(other._facilities, _facilities)&&(identical(other.usuallyBusyFrom, usuallyBusyFrom) || other.usuallyBusyFrom == usuallyBusyFrom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,town,address,lat,lon,distanceMi,distanceLabel,opening,count,capacity,level,levelLabel,isHome,phone,email,staffedWeekdays,staffedWeekend,staffedNow,staffedToday,const DeepCollectionEquality().hash(_facilities),usuallyBusyFrom]);

@override
String toString() {
  return 'GymDetail(id: $id, name: $name, town: $town, address: $address, lat: $lat, lon: $lon, distanceMi: $distanceMi, distanceLabel: $distanceLabel, opening: $opening, count: $count, capacity: $capacity, level: $level, levelLabel: $levelLabel, isHome: $isHome, phone: $phone, email: $email, staffedWeekdays: $staffedWeekdays, staffedWeekend: $staffedWeekend, staffedNow: $staffedNow, staffedToday: $staffedToday, facilities: $facilities, usuallyBusyFrom: $usuallyBusyFrom)';
}


}

/// @nodoc
abstract mixin class _$GymDetailCopyWith<$Res> implements $GymDetailCopyWith<$Res> {
  factory _$GymDetailCopyWith(_GymDetail value, $Res Function(_GymDetail) _then) = __$GymDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String town, String address, double lat, double lon, double distanceMi, String distanceLabel, String opening, int count, int capacity,@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel level, String levelLabel, bool isHome, String phone, String email, String staffedWeekdays, String staffedWeekend, bool staffedNow, String staffedToday, List<String> facilities, String? usuallyBusyFrom
});




}
/// @nodoc
class __$GymDetailCopyWithImpl<$Res>
    implements _$GymDetailCopyWith<$Res> {
  __$GymDetailCopyWithImpl(this._self, this._then);

  final _GymDetail _self;
  final $Res Function(_GymDetail) _then;

/// Create a copy of GymDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? town = null,Object? address = null,Object? lat = null,Object? lon = null,Object? distanceMi = null,Object? distanceLabel = null,Object? opening = null,Object? count = null,Object? capacity = null,Object? level = null,Object? levelLabel = null,Object? isHome = null,Object? phone = null,Object? email = null,Object? staffedWeekdays = null,Object? staffedWeekend = null,Object? staffedNow = null,Object? staffedToday = null,Object? facilities = null,Object? usuallyBusyFrom = freezed,}) {
  return _then(_GymDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,town: null == town ? _self.town : town // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,distanceMi: null == distanceMi ? _self.distanceMi : distanceMi // ignore: cast_nullable_to_non_nullable
as double,distanceLabel: null == distanceLabel ? _self.distanceLabel : distanceLabel // ignore: cast_nullable_to_non_nullable
as String,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as BusyLevel,levelLabel: null == levelLabel ? _self.levelLabel : levelLabel // ignore: cast_nullable_to_non_nullable
as String,isHome: null == isHome ? _self.isHome : isHome // ignore: cast_nullable_to_non_nullable
as bool,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,staffedWeekdays: null == staffedWeekdays ? _self.staffedWeekdays : staffedWeekdays // ignore: cast_nullable_to_non_nullable
as String,staffedWeekend: null == staffedWeekend ? _self.staffedWeekend : staffedWeekend // ignore: cast_nullable_to_non_nullable
as String,staffedNow: null == staffedNow ? _self.staffedNow : staffedNow // ignore: cast_nullable_to_non_nullable
as bool,staffedToday: null == staffedToday ? _self.staffedToday : staffedToday // ignore: cast_nullable_to_non_nullable
as String,facilities: null == facilities ? _self._facilities : facilities // ignore: cast_nullable_to_non_nullable
as List<String>,usuallyBusyFrom: freezed == usuallyBusyFrom ? _self.usuallyBusyFrom : usuallyBusyFrom // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Zone {

 String get name; int get count;@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel get level; String get label;
/// Create a copy of Zone
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ZoneCopyWith<Zone> get copyWith => _$ZoneCopyWithImpl<Zone>(this as Zone, _$identity);

  /// Serializes this Zone to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Zone&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.level, level) || other.level == level)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,count,level,label);

@override
String toString() {
  return 'Zone(name: $name, count: $count, level: $level, label: $label)';
}


}

/// @nodoc
abstract mixin class $ZoneCopyWith<$Res>  {
  factory $ZoneCopyWith(Zone value, $Res Function(Zone) _then) = _$ZoneCopyWithImpl;
@useResult
$Res call({
 String name, int count,@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel level, String label
});




}
/// @nodoc
class _$ZoneCopyWithImpl<$Res>
    implements $ZoneCopyWith<$Res> {
  _$ZoneCopyWithImpl(this._self, this._then);

  final Zone _self;
  final $Res Function(Zone) _then;

/// Create a copy of Zone
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? count = null,Object? level = null,Object? label = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as BusyLevel,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Zone implements Zone {
  const _Zone({required this.name, required this.count, @JsonKey(unknownEnumValue: BusyLevel.quiet) required this.level, required this.label});
  factory _Zone.fromJson(Map<String, dynamic> json) => _$ZoneFromJson(json);

@override final  String name;
@override final  int count;
@override@JsonKey(unknownEnumValue: BusyLevel.quiet) final  BusyLevel level;
@override final  String label;

/// Create a copy of Zone
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ZoneCopyWith<_Zone> get copyWith => __$ZoneCopyWithImpl<_Zone>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ZoneToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Zone&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.level, level) || other.level == level)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,count,level,label);

@override
String toString() {
  return 'Zone(name: $name, count: $count, level: $level, label: $label)';
}


}

/// @nodoc
abstract mixin class _$ZoneCopyWith<$Res> implements $ZoneCopyWith<$Res> {
  factory _$ZoneCopyWith(_Zone value, $Res Function(_Zone) _then) = __$ZoneCopyWithImpl;
@override @useResult
$Res call({
 String name, int count,@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel level, String label
});




}
/// @nodoc
class __$ZoneCopyWithImpl<$Res>
    implements _$ZoneCopyWith<$Res> {
  __$ZoneCopyWithImpl(this._self, this._then);

  final _Zone _self;
  final $Res Function(_Zone) _then;

/// Create a copy of Zone
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? count = null,Object? level = null,Object? label = null,}) {
  return _then(_Zone(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as BusyLevel,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CurvePoint {

 String get time; double get fraction;
/// Create a copy of CurvePoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurvePointCopyWith<CurvePoint> get copyWith => _$CurvePointCopyWithImpl<CurvePoint>(this as CurvePoint, _$identity);

  /// Serializes this CurvePoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurvePoint&&(identical(other.time, time) || other.time == time)&&(identical(other.fraction, fraction) || other.fraction == fraction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,time,fraction);

@override
String toString() {
  return 'CurvePoint(time: $time, fraction: $fraction)';
}


}

/// @nodoc
abstract mixin class $CurvePointCopyWith<$Res>  {
  factory $CurvePointCopyWith(CurvePoint value, $Res Function(CurvePoint) _then) = _$CurvePointCopyWithImpl;
@useResult
$Res call({
 String time, double fraction
});




}
/// @nodoc
class _$CurvePointCopyWithImpl<$Res>
    implements $CurvePointCopyWith<$Res> {
  _$CurvePointCopyWithImpl(this._self, this._then);

  final CurvePoint _self;
  final $Res Function(CurvePoint) _then;

/// Create a copy of CurvePoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? fraction = null,}) {
  return _then(_self.copyWith(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as String,fraction: null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _CurvePoint implements CurvePoint {
  const _CurvePoint({required this.time, required this.fraction});
  factory _CurvePoint.fromJson(Map<String, dynamic> json) => _$CurvePointFromJson(json);

@override final  String time;
@override final  double fraction;

/// Create a copy of CurvePoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurvePointCopyWith<_CurvePoint> get copyWith => __$CurvePointCopyWithImpl<_CurvePoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CurvePointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurvePoint&&(identical(other.time, time) || other.time == time)&&(identical(other.fraction, fraction) || other.fraction == fraction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,time,fraction);

@override
String toString() {
  return 'CurvePoint(time: $time, fraction: $fraction)';
}


}

/// @nodoc
abstract mixin class _$CurvePointCopyWith<$Res> implements $CurvePointCopyWith<$Res> {
  factory _$CurvePointCopyWith(_CurvePoint value, $Res Function(_CurvePoint) _then) = __$CurvePointCopyWithImpl;
@override @useResult
$Res call({
 String time, double fraction
});




}
/// @nodoc
class __$CurvePointCopyWithImpl<$Res>
    implements _$CurvePointCopyWith<$Res> {
  __$CurvePointCopyWithImpl(this._self, this._then);

  final _CurvePoint _self;
  final $Res Function(_CurvePoint) _then;

/// Create a copy of CurvePoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? fraction = null,}) {
  return _then(_CurvePoint(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as String,fraction: null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$Typical {

 String get dayLabel; List<CurvePoint> get points; int? get nowIndex;
/// Create a copy of Typical
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypicalCopyWith<Typical> get copyWith => _$TypicalCopyWithImpl<Typical>(this as Typical, _$identity);

  /// Serializes this Typical to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Typical&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&const DeepCollectionEquality().equals(other.points, points)&&(identical(other.nowIndex, nowIndex) || other.nowIndex == nowIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dayLabel,const DeepCollectionEquality().hash(points),nowIndex);

@override
String toString() {
  return 'Typical(dayLabel: $dayLabel, points: $points, nowIndex: $nowIndex)';
}


}

/// @nodoc
abstract mixin class $TypicalCopyWith<$Res>  {
  factory $TypicalCopyWith(Typical value, $Res Function(Typical) _then) = _$TypicalCopyWithImpl;
@useResult
$Res call({
 String dayLabel, List<CurvePoint> points, int? nowIndex
});




}
/// @nodoc
class _$TypicalCopyWithImpl<$Res>
    implements $TypicalCopyWith<$Res> {
  _$TypicalCopyWithImpl(this._self, this._then);

  final Typical _self;
  final $Res Function(Typical) _then;

/// Create a copy of Typical
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dayLabel = null,Object? points = null,Object? nowIndex = freezed,}) {
  return _then(_self.copyWith(
dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<CurvePoint>,nowIndex: freezed == nowIndex ? _self.nowIndex : nowIndex // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Typical implements Typical {
  const _Typical({required this.dayLabel, required final  List<CurvePoint> points, this.nowIndex}): _points = points;
  factory _Typical.fromJson(Map<String, dynamic> json) => _$TypicalFromJson(json);

@override final  String dayLabel;
 final  List<CurvePoint> _points;
@override List<CurvePoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}

@override final  int? nowIndex;

/// Create a copy of Typical
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TypicalCopyWith<_Typical> get copyWith => __$TypicalCopyWithImpl<_Typical>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TypicalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Typical&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&const DeepCollectionEquality().equals(other._points, _points)&&(identical(other.nowIndex, nowIndex) || other.nowIndex == nowIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dayLabel,const DeepCollectionEquality().hash(_points),nowIndex);

@override
String toString() {
  return 'Typical(dayLabel: $dayLabel, points: $points, nowIndex: $nowIndex)';
}


}

/// @nodoc
abstract mixin class _$TypicalCopyWith<$Res> implements $TypicalCopyWith<$Res> {
  factory _$TypicalCopyWith(_Typical value, $Res Function(_Typical) _then) = __$TypicalCopyWithImpl;
@override @useResult
$Res call({
 String dayLabel, List<CurvePoint> points, int? nowIndex
});




}
/// @nodoc
class __$TypicalCopyWithImpl<$Res>
    implements _$TypicalCopyWith<$Res> {
  __$TypicalCopyWithImpl(this._self, this._then);

  final _Typical _self;
  final $Res Function(_Typical) _then;

/// Create a copy of Typical
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayLabel = null,Object? points = null,Object? nowIndex = freezed,}) {
  return _then(_Typical(
dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<CurvePoint>,nowIndex: freezed == nowIndex ? _self.nowIndex : nowIndex // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$Hybrid {

 int get rigsFree; int get rigsTotal;
/// Create a copy of Hybrid
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HybridCopyWith<Hybrid> get copyWith => _$HybridCopyWithImpl<Hybrid>(this as Hybrid, _$identity);

  /// Serializes this Hybrid to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Hybrid&&(identical(other.rigsFree, rigsFree) || other.rigsFree == rigsFree)&&(identical(other.rigsTotal, rigsTotal) || other.rigsTotal == rigsTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rigsFree,rigsTotal);

@override
String toString() {
  return 'Hybrid(rigsFree: $rigsFree, rigsTotal: $rigsTotal)';
}


}

/// @nodoc
abstract mixin class $HybridCopyWith<$Res>  {
  factory $HybridCopyWith(Hybrid value, $Res Function(Hybrid) _then) = _$HybridCopyWithImpl;
@useResult
$Res call({
 int rigsFree, int rigsTotal
});




}
/// @nodoc
class _$HybridCopyWithImpl<$Res>
    implements $HybridCopyWith<$Res> {
  _$HybridCopyWithImpl(this._self, this._then);

  final Hybrid _self;
  final $Res Function(Hybrid) _then;

/// Create a copy of Hybrid
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rigsFree = null,Object? rigsTotal = null,}) {
  return _then(_self.copyWith(
rigsFree: null == rigsFree ? _self.rigsFree : rigsFree // ignore: cast_nullable_to_non_nullable
as int,rigsTotal: null == rigsTotal ? _self.rigsTotal : rigsTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Hybrid implements Hybrid {
  const _Hybrid({required this.rigsFree, required this.rigsTotal});
  factory _Hybrid.fromJson(Map<String, dynamic> json) => _$HybridFromJson(json);

@override final  int rigsFree;
@override final  int rigsTotal;

/// Create a copy of Hybrid
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HybridCopyWith<_Hybrid> get copyWith => __$HybridCopyWithImpl<_Hybrid>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HybridToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Hybrid&&(identical(other.rigsFree, rigsFree) || other.rigsFree == rigsFree)&&(identical(other.rigsTotal, rigsTotal) || other.rigsTotal == rigsTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rigsFree,rigsTotal);

@override
String toString() {
  return 'Hybrid(rigsFree: $rigsFree, rigsTotal: $rigsTotal)';
}


}

/// @nodoc
abstract mixin class _$HybridCopyWith<$Res> implements $HybridCopyWith<$Res> {
  factory _$HybridCopyWith(_Hybrid value, $Res Function(_Hybrid) _then) = __$HybridCopyWithImpl;
@override @useResult
$Res call({
 int rigsFree, int rigsTotal
});




}
/// @nodoc
class __$HybridCopyWithImpl<$Res>
    implements _$HybridCopyWith<$Res> {
  __$HybridCopyWithImpl(this._self, this._then);

  final _Hybrid _self;
  final $Res Function(_Hybrid) _then;

/// Create a copy of Hybrid
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rigsFree = null,Object? rigsTotal = null,}) {
  return _then(_Hybrid(
rigsFree: null == rigsFree ? _self.rigsFree : rigsFree // ignore: cast_nullable_to_non_nullable
as int,rigsTotal: null == rigsTotal ? _self.rigsTotal : rigsTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Occupancy {

 String get gymId; String get town; int get count; int get capacity; double get fraction;@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel get level; String get levelLabel; DateTime get updatedAt; List<Zone> get zones; Hybrid get hybrid; Typical get typical; String? get quietAfter; int get quietThreshold; bool get alertActive;
/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OccupancyCopyWith<Occupancy> get copyWith => _$OccupancyCopyWithImpl<Occupancy>(this as Occupancy, _$identity);

  /// Serializes this Occupancy to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Occupancy&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.town, town) || other.town == town)&&(identical(other.count, count) || other.count == count)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.fraction, fraction) || other.fraction == fraction)&&(identical(other.level, level) || other.level == level)&&(identical(other.levelLabel, levelLabel) || other.levelLabel == levelLabel)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.zones, zones)&&(identical(other.hybrid, hybrid) || other.hybrid == hybrid)&&(identical(other.typical, typical) || other.typical == typical)&&(identical(other.quietAfter, quietAfter) || other.quietAfter == quietAfter)&&(identical(other.quietThreshold, quietThreshold) || other.quietThreshold == quietThreshold)&&(identical(other.alertActive, alertActive) || other.alertActive == alertActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,gymId,town,count,capacity,fraction,level,levelLabel,updatedAt,const DeepCollectionEquality().hash(zones),hybrid,typical,quietAfter,quietThreshold,alertActive);

@override
String toString() {
  return 'Occupancy(gymId: $gymId, town: $town, count: $count, capacity: $capacity, fraction: $fraction, level: $level, levelLabel: $levelLabel, updatedAt: $updatedAt, zones: $zones, hybrid: $hybrid, typical: $typical, quietAfter: $quietAfter, quietThreshold: $quietThreshold, alertActive: $alertActive)';
}


}

/// @nodoc
abstract mixin class $OccupancyCopyWith<$Res>  {
  factory $OccupancyCopyWith(Occupancy value, $Res Function(Occupancy) _then) = _$OccupancyCopyWithImpl;
@useResult
$Res call({
 String gymId, String town, int count, int capacity, double fraction,@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel level, String levelLabel, DateTime updatedAt, List<Zone> zones, Hybrid hybrid, Typical typical, String? quietAfter, int quietThreshold, bool alertActive
});


$HybridCopyWith<$Res> get hybrid;$TypicalCopyWith<$Res> get typical;

}
/// @nodoc
class _$OccupancyCopyWithImpl<$Res>
    implements $OccupancyCopyWith<$Res> {
  _$OccupancyCopyWithImpl(this._self, this._then);

  final Occupancy _self;
  final $Res Function(Occupancy) _then;

/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gymId = null,Object? town = null,Object? count = null,Object? capacity = null,Object? fraction = null,Object? level = null,Object? levelLabel = null,Object? updatedAt = null,Object? zones = null,Object? hybrid = null,Object? typical = null,Object? quietAfter = freezed,Object? quietThreshold = null,Object? alertActive = null,}) {
  return _then(_self.copyWith(
gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,town: null == town ? _self.town : town // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,fraction: null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as BusyLevel,levelLabel: null == levelLabel ? _self.levelLabel : levelLabel // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,zones: null == zones ? _self.zones : zones // ignore: cast_nullable_to_non_nullable
as List<Zone>,hybrid: null == hybrid ? _self.hybrid : hybrid // ignore: cast_nullable_to_non_nullable
as Hybrid,typical: null == typical ? _self.typical : typical // ignore: cast_nullable_to_non_nullable
as Typical,quietAfter: freezed == quietAfter ? _self.quietAfter : quietAfter // ignore: cast_nullable_to_non_nullable
as String?,quietThreshold: null == quietThreshold ? _self.quietThreshold : quietThreshold // ignore: cast_nullable_to_non_nullable
as int,alertActive: null == alertActive ? _self.alertActive : alertActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HybridCopyWith<$Res> get hybrid {
  
  return $HybridCopyWith<$Res>(_self.hybrid, (value) {
    return _then(_self.copyWith(hybrid: value));
  });
}/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TypicalCopyWith<$Res> get typical {
  
  return $TypicalCopyWith<$Res>(_self.typical, (value) {
    return _then(_self.copyWith(typical: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _Occupancy implements Occupancy {
  const _Occupancy({required this.gymId, required this.town, required this.count, required this.capacity, required this.fraction, @JsonKey(unknownEnumValue: BusyLevel.quiet) required this.level, required this.levelLabel, required this.updatedAt, required final  List<Zone> zones, required this.hybrid, required this.typical, this.quietAfter, required this.quietThreshold, required this.alertActive}): _zones = zones;
  factory _Occupancy.fromJson(Map<String, dynamic> json) => _$OccupancyFromJson(json);

@override final  String gymId;
@override final  String town;
@override final  int count;
@override final  int capacity;
@override final  double fraction;
@override@JsonKey(unknownEnumValue: BusyLevel.quiet) final  BusyLevel level;
@override final  String levelLabel;
@override final  DateTime updatedAt;
 final  List<Zone> _zones;
@override List<Zone> get zones {
  if (_zones is EqualUnmodifiableListView) return _zones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_zones);
}

@override final  Hybrid hybrid;
@override final  Typical typical;
@override final  String? quietAfter;
@override final  int quietThreshold;
@override final  bool alertActive;

/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OccupancyCopyWith<_Occupancy> get copyWith => __$OccupancyCopyWithImpl<_Occupancy>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OccupancyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Occupancy&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.town, town) || other.town == town)&&(identical(other.count, count) || other.count == count)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.fraction, fraction) || other.fraction == fraction)&&(identical(other.level, level) || other.level == level)&&(identical(other.levelLabel, levelLabel) || other.levelLabel == levelLabel)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._zones, _zones)&&(identical(other.hybrid, hybrid) || other.hybrid == hybrid)&&(identical(other.typical, typical) || other.typical == typical)&&(identical(other.quietAfter, quietAfter) || other.quietAfter == quietAfter)&&(identical(other.quietThreshold, quietThreshold) || other.quietThreshold == quietThreshold)&&(identical(other.alertActive, alertActive) || other.alertActive == alertActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,gymId,town,count,capacity,fraction,level,levelLabel,updatedAt,const DeepCollectionEquality().hash(_zones),hybrid,typical,quietAfter,quietThreshold,alertActive);

@override
String toString() {
  return 'Occupancy(gymId: $gymId, town: $town, count: $count, capacity: $capacity, fraction: $fraction, level: $level, levelLabel: $levelLabel, updatedAt: $updatedAt, zones: $zones, hybrid: $hybrid, typical: $typical, quietAfter: $quietAfter, quietThreshold: $quietThreshold, alertActive: $alertActive)';
}


}

/// @nodoc
abstract mixin class _$OccupancyCopyWith<$Res> implements $OccupancyCopyWith<$Res> {
  factory _$OccupancyCopyWith(_Occupancy value, $Res Function(_Occupancy) _then) = __$OccupancyCopyWithImpl;
@override @useResult
$Res call({
 String gymId, String town, int count, int capacity, double fraction,@JsonKey(unknownEnumValue: BusyLevel.quiet) BusyLevel level, String levelLabel, DateTime updatedAt, List<Zone> zones, Hybrid hybrid, Typical typical, String? quietAfter, int quietThreshold, bool alertActive
});


@override $HybridCopyWith<$Res> get hybrid;@override $TypicalCopyWith<$Res> get typical;

}
/// @nodoc
class __$OccupancyCopyWithImpl<$Res>
    implements _$OccupancyCopyWith<$Res> {
  __$OccupancyCopyWithImpl(this._self, this._then);

  final _Occupancy _self;
  final $Res Function(_Occupancy) _then;

/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gymId = null,Object? town = null,Object? count = null,Object? capacity = null,Object? fraction = null,Object? level = null,Object? levelLabel = null,Object? updatedAt = null,Object? zones = null,Object? hybrid = null,Object? typical = null,Object? quietAfter = freezed,Object? quietThreshold = null,Object? alertActive = null,}) {
  return _then(_Occupancy(
gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,town: null == town ? _self.town : town // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,fraction: null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as BusyLevel,levelLabel: null == levelLabel ? _self.levelLabel : levelLabel // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,zones: null == zones ? _self._zones : zones // ignore: cast_nullable_to_non_nullable
as List<Zone>,hybrid: null == hybrid ? _self.hybrid : hybrid // ignore: cast_nullable_to_non_nullable
as Hybrid,typical: null == typical ? _self.typical : typical // ignore: cast_nullable_to_non_nullable
as Typical,quietAfter: freezed == quietAfter ? _self.quietAfter : quietAfter // ignore: cast_nullable_to_non_nullable
as String?,quietThreshold: null == quietThreshold ? _self.quietThreshold : quietThreshold // ignore: cast_nullable_to_non_nullable
as int,alertActive: null == alertActive ? _self.alertActive : alertActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HybridCopyWith<$Res> get hybrid {
  
  return $HybridCopyWith<$Res>(_self.hybrid, (value) {
    return _then(_self.copyWith(hybrid: value));
  });
}/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TypicalCopyWith<$Res> get typical {
  
  return $TypicalCopyWith<$Res>(_self.typical, (value) {
    return _then(_self.copyWith(typical: value));
  });
}
}

// dart format on
