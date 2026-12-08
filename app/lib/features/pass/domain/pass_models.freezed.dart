// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pass_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PassData {

 String get token; DateTime get issuedAt; DateTime get expiresAt; int get validForS; String get memberName; String get memberNumber; String get planName; String get homeGym; String get accessLine; String get status; String get statusLabel; OfflineSpec get offline;
/// Create a copy of PassData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassDataCopyWith<PassData> get copyWith => _$PassDataCopyWithImpl<PassData>(this as PassData, _$identity);

  /// Serializes this PassData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassData&&(identical(other.token, token) || other.token == token)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.validForS, validForS) || other.validForS == validForS)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.memberNumber, memberNumber) || other.memberNumber == memberNumber)&&(identical(other.planName, planName) || other.planName == planName)&&(identical(other.homeGym, homeGym) || other.homeGym == homeGym)&&(identical(other.accessLine, accessLine) || other.accessLine == accessLine)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.offline, offline) || other.offline == offline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,issuedAt,expiresAt,validForS,memberName,memberNumber,planName,homeGym,accessLine,status,statusLabel,offline);

@override
String toString() {
  return 'PassData(token: $token, issuedAt: $issuedAt, expiresAt: $expiresAt, validForS: $validForS, memberName: $memberName, memberNumber: $memberNumber, planName: $planName, homeGym: $homeGym, accessLine: $accessLine, status: $status, statusLabel: $statusLabel, offline: $offline)';
}


}

/// @nodoc
abstract mixin class $PassDataCopyWith<$Res>  {
  factory $PassDataCopyWith(PassData value, $Res Function(PassData) _then) = _$PassDataCopyWithImpl;
@useResult
$Res call({
 String token, DateTime issuedAt, DateTime expiresAt, int validForS, String memberName, String memberNumber, String planName, String homeGym, String accessLine, String status, String statusLabel, OfflineSpec offline
});


$OfflineSpecCopyWith<$Res> get offline;

}
/// @nodoc
class _$PassDataCopyWithImpl<$Res>
    implements $PassDataCopyWith<$Res> {
  _$PassDataCopyWithImpl(this._self, this._then);

  final PassData _self;
  final $Res Function(PassData) _then;

/// Create a copy of PassData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? issuedAt = null,Object? expiresAt = null,Object? validForS = null,Object? memberName = null,Object? memberNumber = null,Object? planName = null,Object? homeGym = null,Object? accessLine = null,Object? status = null,Object? statusLabel = null,Object? offline = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,issuedAt: null == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,validForS: null == validForS ? _self.validForS : validForS // ignore: cast_nullable_to_non_nullable
as int,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,memberNumber: null == memberNumber ? _self.memberNumber : memberNumber // ignore: cast_nullable_to_non_nullable
as String,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,homeGym: null == homeGym ? _self.homeGym : homeGym // ignore: cast_nullable_to_non_nullable
as String,accessLine: null == accessLine ? _self.accessLine : accessLine // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as OfflineSpec,
  ));
}
/// Create a copy of PassData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfflineSpecCopyWith<$Res> get offline {
  
  return $OfflineSpecCopyWith<$Res>(_self.offline, (value) {
    return _then(_self.copyWith(offline: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _PassData implements PassData {
  const _PassData({required this.token, required this.issuedAt, required this.expiresAt, required this.validForS, required this.memberName, required this.memberNumber, required this.planName, required this.homeGym, required this.accessLine, required this.status, required this.statusLabel, required this.offline});
  factory _PassData.fromJson(Map<String, dynamic> json) => _$PassDataFromJson(json);

@override final  String token;
@override final  DateTime issuedAt;
@override final  DateTime expiresAt;
@override final  int validForS;
@override final  String memberName;
@override final  String memberNumber;
@override final  String planName;
@override final  String homeGym;
@override final  String accessLine;
@override final  String status;
@override final  String statusLabel;
@override final  OfflineSpec offline;

/// Create a copy of PassData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassDataCopyWith<_PassData> get copyWith => __$PassDataCopyWithImpl<_PassData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassData&&(identical(other.token, token) || other.token == token)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.validForS, validForS) || other.validForS == validForS)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.memberNumber, memberNumber) || other.memberNumber == memberNumber)&&(identical(other.planName, planName) || other.planName == planName)&&(identical(other.homeGym, homeGym) || other.homeGym == homeGym)&&(identical(other.accessLine, accessLine) || other.accessLine == accessLine)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.offline, offline) || other.offline == offline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,issuedAt,expiresAt,validForS,memberName,memberNumber,planName,homeGym,accessLine,status,statusLabel,offline);

@override
String toString() {
  return 'PassData(token: $token, issuedAt: $issuedAt, expiresAt: $expiresAt, validForS: $validForS, memberName: $memberName, memberNumber: $memberNumber, planName: $planName, homeGym: $homeGym, accessLine: $accessLine, status: $status, statusLabel: $statusLabel, offline: $offline)';
}


}

/// @nodoc
abstract mixin class _$PassDataCopyWith<$Res> implements $PassDataCopyWith<$Res> {
  factory _$PassDataCopyWith(_PassData value, $Res Function(_PassData) _then) = __$PassDataCopyWithImpl;
@override @useResult
$Res call({
 String token, DateTime issuedAt, DateTime expiresAt, int validForS, String memberName, String memberNumber, String planName, String homeGym, String accessLine, String status, String statusLabel, OfflineSpec offline
});


@override $OfflineSpecCopyWith<$Res> get offline;

}
/// @nodoc
class __$PassDataCopyWithImpl<$Res>
    implements _$PassDataCopyWith<$Res> {
  __$PassDataCopyWithImpl(this._self, this._then);

  final _PassData _self;
  final $Res Function(_PassData) _then;

/// Create a copy of PassData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? issuedAt = null,Object? expiresAt = null,Object? validForS = null,Object? memberName = null,Object? memberNumber = null,Object? planName = null,Object? homeGym = null,Object? accessLine = null,Object? status = null,Object? statusLabel = null,Object? offline = null,}) {
  return _then(_PassData(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,issuedAt: null == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,validForS: null == validForS ? _self.validForS : validForS // ignore: cast_nullable_to_non_nullable
as int,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,memberNumber: null == memberNumber ? _self.memberNumber : memberNumber // ignore: cast_nullable_to_non_nullable
as String,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,homeGym: null == homeGym ? _self.homeGym : homeGym // ignore: cast_nullable_to_non_nullable
as String,accessLine: null == accessLine ? _self.accessLine : accessLine // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as OfflineSpec,
  ));
}

/// Create a copy of PassData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfflineSpecCopyWith<$Res> get offline {
  
  return $OfflineSpecCopyWith<$Res>(_self.offline, (value) {
    return _then(_self.copyWith(offline: value));
  });
}
}


/// @nodoc
mixin _$OfflineSpec {

 String get algorithm; int get stepS; String get format; int get deviceId;
/// Create a copy of OfflineSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineSpecCopyWith<OfflineSpec> get copyWith => _$OfflineSpecCopyWithImpl<OfflineSpec>(this as OfflineSpec, _$identity);

  /// Serializes this OfflineSpec to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineSpec&&(identical(other.algorithm, algorithm) || other.algorithm == algorithm)&&(identical(other.stepS, stepS) || other.stepS == stepS)&&(identical(other.format, format) || other.format == format)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,algorithm,stepS,format,deviceId);

@override
String toString() {
  return 'OfflineSpec(algorithm: $algorithm, stepS: $stepS, format: $format, deviceId: $deviceId)';
}


}

/// @nodoc
abstract mixin class $OfflineSpecCopyWith<$Res>  {
  factory $OfflineSpecCopyWith(OfflineSpec value, $Res Function(OfflineSpec) _then) = _$OfflineSpecCopyWithImpl;
@useResult
$Res call({
 String algorithm, int stepS, String format, int deviceId
});




}
/// @nodoc
class _$OfflineSpecCopyWithImpl<$Res>
    implements $OfflineSpecCopyWith<$Res> {
  _$OfflineSpecCopyWithImpl(this._self, this._then);

  final OfflineSpec _self;
  final $Res Function(OfflineSpec) _then;

/// Create a copy of OfflineSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? algorithm = null,Object? stepS = null,Object? format = null,Object? deviceId = null,}) {
  return _then(_self.copyWith(
algorithm: null == algorithm ? _self.algorithm : algorithm // ignore: cast_nullable_to_non_nullable
as String,stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as int,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _OfflineSpec implements OfflineSpec {
  const _OfflineSpec({required this.algorithm, required this.stepS, required this.format, required this.deviceId});
  factory _OfflineSpec.fromJson(Map<String, dynamic> json) => _$OfflineSpecFromJson(json);

@override final  String algorithm;
@override final  int stepS;
@override final  String format;
@override final  int deviceId;

/// Create a copy of OfflineSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineSpecCopyWith<_OfflineSpec> get copyWith => __$OfflineSpecCopyWithImpl<_OfflineSpec>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfflineSpecToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineSpec&&(identical(other.algorithm, algorithm) || other.algorithm == algorithm)&&(identical(other.stepS, stepS) || other.stepS == stepS)&&(identical(other.format, format) || other.format == format)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,algorithm,stepS,format,deviceId);

@override
String toString() {
  return 'OfflineSpec(algorithm: $algorithm, stepS: $stepS, format: $format, deviceId: $deviceId)';
}


}

/// @nodoc
abstract mixin class _$OfflineSpecCopyWith<$Res> implements $OfflineSpecCopyWith<$Res> {
  factory _$OfflineSpecCopyWith(_OfflineSpec value, $Res Function(_OfflineSpec) _then) = __$OfflineSpecCopyWithImpl;
@override @useResult
$Res call({
 String algorithm, int stepS, String format, int deviceId
});




}
/// @nodoc
class __$OfflineSpecCopyWithImpl<$Res>
    implements _$OfflineSpecCopyWith<$Res> {
  __$OfflineSpecCopyWithImpl(this._self, this._then);

  final _OfflineSpec _self;
  final $Res Function(_OfflineSpec) _then;

/// Create a copy of OfflineSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? algorithm = null,Object? stepS = null,Object? format = null,Object? deviceId = null,}) {
  return _then(_OfflineSpec(
algorithm: null == algorithm ? _self.algorithm : algorithm // ignore: cast_nullable_to_non_nullable
as String,stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as int,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PinData {

 String get pin; DateTime get expiresAt; int get validForS; int get stepS;
/// Create a copy of PinData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PinDataCopyWith<PinData> get copyWith => _$PinDataCopyWithImpl<PinData>(this as PinData, _$identity);

  /// Serializes this PinData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PinData&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.validForS, validForS) || other.validForS == validForS)&&(identical(other.stepS, stepS) || other.stepS == stepS));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pin,expiresAt,validForS,stepS);

@override
String toString() {
  return 'PinData(pin: $pin, expiresAt: $expiresAt, validForS: $validForS, stepS: $stepS)';
}


}

/// @nodoc
abstract mixin class $PinDataCopyWith<$Res>  {
  factory $PinDataCopyWith(PinData value, $Res Function(PinData) _then) = _$PinDataCopyWithImpl;
@useResult
$Res call({
 String pin, DateTime expiresAt, int validForS, int stepS
});




}
/// @nodoc
class _$PinDataCopyWithImpl<$Res>
    implements $PinDataCopyWith<$Res> {
  _$PinDataCopyWithImpl(this._self, this._then);

  final PinData _self;
  final $Res Function(PinData) _then;

/// Create a copy of PinData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pin = null,Object? expiresAt = null,Object? validForS = null,Object? stepS = null,}) {
  return _then(_self.copyWith(
pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,validForS: null == validForS ? _self.validForS : validForS // ignore: cast_nullable_to_non_nullable
as int,stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PinData implements PinData {
  const _PinData({required this.pin, required this.expiresAt, required this.validForS, required this.stepS});
  factory _PinData.fromJson(Map<String, dynamic> json) => _$PinDataFromJson(json);

@override final  String pin;
@override final  DateTime expiresAt;
@override final  int validForS;
@override final  int stepS;

/// Create a copy of PinData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PinDataCopyWith<_PinData> get copyWith => __$PinDataCopyWithImpl<_PinData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PinDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PinData&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.validForS, validForS) || other.validForS == validForS)&&(identical(other.stepS, stepS) || other.stepS == stepS));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pin,expiresAt,validForS,stepS);

@override
String toString() {
  return 'PinData(pin: $pin, expiresAt: $expiresAt, validForS: $validForS, stepS: $stepS)';
}


}

/// @nodoc
abstract mixin class _$PinDataCopyWith<$Res> implements $PinDataCopyWith<$Res> {
  factory _$PinDataCopyWith(_PinData value, $Res Function(_PinData) _then) = __$PinDataCopyWithImpl;
@override @useResult
$Res call({
 String pin, DateTime expiresAt, int validForS, int stepS
});




}
/// @nodoc
class __$PinDataCopyWithImpl<$Res>
    implements _$PinDataCopyWith<$Res> {
  __$PinDataCopyWithImpl(this._self, this._then);

  final _PinData _self;
  final $Res Function(_PinData) _then;

/// Create a copy of PinData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pin = null,Object? expiresAt = null,Object? validForS = null,Object? stepS = null,}) {
  return _then(_PinData(
pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,validForS: null == validForS ? _self.validForS : validForS // ignore: cast_nullable_to_non_nullable
as int,stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
