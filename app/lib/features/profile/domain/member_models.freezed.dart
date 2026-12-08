// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberProfile {

 int get id; String get fullName; String get firstName; String get initials; String get email; String? get mobile; DateTime? get dateOfBirth; String? get dateOfBirthLabel; String? get address; EmergencyContact get emergencyContact; String get memberNumber; GymRef get homeGym; String get referralCode; int get weeklyGoal; bool get marketingOptIn; bool get faceIdEnabled; bool get walletEnabled; bool get setupDone;
/// Create a copy of MemberProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberProfileCopyWith<MemberProfile> get copyWith => _$MemberProfileCopyWithImpl<MemberProfile>(this as MemberProfile, _$identity);

  /// Serializes this MemberProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.dateOfBirthLabel, dateOfBirthLabel) || other.dateOfBirthLabel == dateOfBirthLabel)&&(identical(other.address, address) || other.address == address)&&(identical(other.emergencyContact, emergencyContact) || other.emergencyContact == emergencyContact)&&(identical(other.memberNumber, memberNumber) || other.memberNumber == memberNumber)&&(identical(other.homeGym, homeGym) || other.homeGym == homeGym)&&(identical(other.referralCode, referralCode) || other.referralCode == referralCode)&&(identical(other.weeklyGoal, weeklyGoal) || other.weeklyGoal == weeklyGoal)&&(identical(other.marketingOptIn, marketingOptIn) || other.marketingOptIn == marketingOptIn)&&(identical(other.faceIdEnabled, faceIdEnabled) || other.faceIdEnabled == faceIdEnabled)&&(identical(other.walletEnabled, walletEnabled) || other.walletEnabled == walletEnabled)&&(identical(other.setupDone, setupDone) || other.setupDone == setupDone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fullName,firstName,initials,email,mobile,dateOfBirth,dateOfBirthLabel,address,emergencyContact,memberNumber,homeGym,referralCode,weeklyGoal,marketingOptIn,faceIdEnabled,walletEnabled,setupDone);

@override
String toString() {
  return 'MemberProfile(id: $id, fullName: $fullName, firstName: $firstName, initials: $initials, email: $email, mobile: $mobile, dateOfBirth: $dateOfBirth, dateOfBirthLabel: $dateOfBirthLabel, address: $address, emergencyContact: $emergencyContact, memberNumber: $memberNumber, homeGym: $homeGym, referralCode: $referralCode, weeklyGoal: $weeklyGoal, marketingOptIn: $marketingOptIn, faceIdEnabled: $faceIdEnabled, walletEnabled: $walletEnabled, setupDone: $setupDone)';
}


}

/// @nodoc
abstract mixin class $MemberProfileCopyWith<$Res>  {
  factory $MemberProfileCopyWith(MemberProfile value, $Res Function(MemberProfile) _then) = _$MemberProfileCopyWithImpl;
@useResult
$Res call({
 int id, String fullName, String firstName, String initials, String email, String? mobile, DateTime? dateOfBirth, String? dateOfBirthLabel, String? address, EmergencyContact emergencyContact, String memberNumber, GymRef homeGym, String referralCode, int weeklyGoal, bool marketingOptIn, bool faceIdEnabled, bool walletEnabled, bool setupDone
});


$EmergencyContactCopyWith<$Res> get emergencyContact;$GymRefCopyWith<$Res> get homeGym;

}
/// @nodoc
class _$MemberProfileCopyWithImpl<$Res>
    implements $MemberProfileCopyWith<$Res> {
  _$MemberProfileCopyWithImpl(this._self, this._then);

  final MemberProfile _self;
  final $Res Function(MemberProfile) _then;

/// Create a copy of MemberProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? firstName = null,Object? initials = null,Object? email = null,Object? mobile = freezed,Object? dateOfBirth = freezed,Object? dateOfBirthLabel = freezed,Object? address = freezed,Object? emergencyContact = null,Object? memberNumber = null,Object? homeGym = null,Object? referralCode = null,Object? weeklyGoal = null,Object? marketingOptIn = null,Object? faceIdEnabled = null,Object? walletEnabled = null,Object? setupDone = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime?,dateOfBirthLabel: freezed == dateOfBirthLabel ? _self.dateOfBirthLabel : dateOfBirthLabel // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,emergencyContact: null == emergencyContact ? _self.emergencyContact : emergencyContact // ignore: cast_nullable_to_non_nullable
as EmergencyContact,memberNumber: null == memberNumber ? _self.memberNumber : memberNumber // ignore: cast_nullable_to_non_nullable
as String,homeGym: null == homeGym ? _self.homeGym : homeGym // ignore: cast_nullable_to_non_nullable
as GymRef,referralCode: null == referralCode ? _self.referralCode : referralCode // ignore: cast_nullable_to_non_nullable
as String,weeklyGoal: null == weeklyGoal ? _self.weeklyGoal : weeklyGoal // ignore: cast_nullable_to_non_nullable
as int,marketingOptIn: null == marketingOptIn ? _self.marketingOptIn : marketingOptIn // ignore: cast_nullable_to_non_nullable
as bool,faceIdEnabled: null == faceIdEnabled ? _self.faceIdEnabled : faceIdEnabled // ignore: cast_nullable_to_non_nullable
as bool,walletEnabled: null == walletEnabled ? _self.walletEnabled : walletEnabled // ignore: cast_nullable_to_non_nullable
as bool,setupDone: null == setupDone ? _self.setupDone : setupDone // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of MemberProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmergencyContactCopyWith<$Res> get emergencyContact {
  
  return $EmergencyContactCopyWith<$Res>(_self.emergencyContact, (value) {
    return _then(_self.copyWith(emergencyContact: value));
  });
}/// Create a copy of MemberProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GymRefCopyWith<$Res> get homeGym {
  
  return $GymRefCopyWith<$Res>(_self.homeGym, (value) {
    return _then(_self.copyWith(homeGym: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _MemberProfile implements MemberProfile {
  const _MemberProfile({required this.id, required this.fullName, required this.firstName, required this.initials, required this.email, this.mobile, this.dateOfBirth, this.dateOfBirthLabel, this.address, required this.emergencyContact, required this.memberNumber, required this.homeGym, required this.referralCode, required this.weeklyGoal, required this.marketingOptIn, required this.faceIdEnabled, required this.walletEnabled, required this.setupDone});
  factory _MemberProfile.fromJson(Map<String, dynamic> json) => _$MemberProfileFromJson(json);

@override final  int id;
@override final  String fullName;
@override final  String firstName;
@override final  String initials;
@override final  String email;
@override final  String? mobile;
@override final  DateTime? dateOfBirth;
@override final  String? dateOfBirthLabel;
@override final  String? address;
@override final  EmergencyContact emergencyContact;
@override final  String memberNumber;
@override final  GymRef homeGym;
@override final  String referralCode;
@override final  int weeklyGoal;
@override final  bool marketingOptIn;
@override final  bool faceIdEnabled;
@override final  bool walletEnabled;
@override final  bool setupDone;

/// Create a copy of MemberProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberProfileCopyWith<_MemberProfile> get copyWith => __$MemberProfileCopyWithImpl<_MemberProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.dateOfBirthLabel, dateOfBirthLabel) || other.dateOfBirthLabel == dateOfBirthLabel)&&(identical(other.address, address) || other.address == address)&&(identical(other.emergencyContact, emergencyContact) || other.emergencyContact == emergencyContact)&&(identical(other.memberNumber, memberNumber) || other.memberNumber == memberNumber)&&(identical(other.homeGym, homeGym) || other.homeGym == homeGym)&&(identical(other.referralCode, referralCode) || other.referralCode == referralCode)&&(identical(other.weeklyGoal, weeklyGoal) || other.weeklyGoal == weeklyGoal)&&(identical(other.marketingOptIn, marketingOptIn) || other.marketingOptIn == marketingOptIn)&&(identical(other.faceIdEnabled, faceIdEnabled) || other.faceIdEnabled == faceIdEnabled)&&(identical(other.walletEnabled, walletEnabled) || other.walletEnabled == walletEnabled)&&(identical(other.setupDone, setupDone) || other.setupDone == setupDone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fullName,firstName,initials,email,mobile,dateOfBirth,dateOfBirthLabel,address,emergencyContact,memberNumber,homeGym,referralCode,weeklyGoal,marketingOptIn,faceIdEnabled,walletEnabled,setupDone);

@override
String toString() {
  return 'MemberProfile(id: $id, fullName: $fullName, firstName: $firstName, initials: $initials, email: $email, mobile: $mobile, dateOfBirth: $dateOfBirth, dateOfBirthLabel: $dateOfBirthLabel, address: $address, emergencyContact: $emergencyContact, memberNumber: $memberNumber, homeGym: $homeGym, referralCode: $referralCode, weeklyGoal: $weeklyGoal, marketingOptIn: $marketingOptIn, faceIdEnabled: $faceIdEnabled, walletEnabled: $walletEnabled, setupDone: $setupDone)';
}


}

/// @nodoc
abstract mixin class _$MemberProfileCopyWith<$Res> implements $MemberProfileCopyWith<$Res> {
  factory _$MemberProfileCopyWith(_MemberProfile value, $Res Function(_MemberProfile) _then) = __$MemberProfileCopyWithImpl;
@override @useResult
$Res call({
 int id, String fullName, String firstName, String initials, String email, String? mobile, DateTime? dateOfBirth, String? dateOfBirthLabel, String? address, EmergencyContact emergencyContact, String memberNumber, GymRef homeGym, String referralCode, int weeklyGoal, bool marketingOptIn, bool faceIdEnabled, bool walletEnabled, bool setupDone
});


@override $EmergencyContactCopyWith<$Res> get emergencyContact;@override $GymRefCopyWith<$Res> get homeGym;

}
/// @nodoc
class __$MemberProfileCopyWithImpl<$Res>
    implements _$MemberProfileCopyWith<$Res> {
  __$MemberProfileCopyWithImpl(this._self, this._then);

  final _MemberProfile _self;
  final $Res Function(_MemberProfile) _then;

/// Create a copy of MemberProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? firstName = null,Object? initials = null,Object? email = null,Object? mobile = freezed,Object? dateOfBirth = freezed,Object? dateOfBirthLabel = freezed,Object? address = freezed,Object? emergencyContact = null,Object? memberNumber = null,Object? homeGym = null,Object? referralCode = null,Object? weeklyGoal = null,Object? marketingOptIn = null,Object? faceIdEnabled = null,Object? walletEnabled = null,Object? setupDone = null,}) {
  return _then(_MemberProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime?,dateOfBirthLabel: freezed == dateOfBirthLabel ? _self.dateOfBirthLabel : dateOfBirthLabel // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,emergencyContact: null == emergencyContact ? _self.emergencyContact : emergencyContact // ignore: cast_nullable_to_non_nullable
as EmergencyContact,memberNumber: null == memberNumber ? _self.memberNumber : memberNumber // ignore: cast_nullable_to_non_nullable
as String,homeGym: null == homeGym ? _self.homeGym : homeGym // ignore: cast_nullable_to_non_nullable
as GymRef,referralCode: null == referralCode ? _self.referralCode : referralCode // ignore: cast_nullable_to_non_nullable
as String,weeklyGoal: null == weeklyGoal ? _self.weeklyGoal : weeklyGoal // ignore: cast_nullable_to_non_nullable
as int,marketingOptIn: null == marketingOptIn ? _self.marketingOptIn : marketingOptIn // ignore: cast_nullable_to_non_nullable
as bool,faceIdEnabled: null == faceIdEnabled ? _self.faceIdEnabled : faceIdEnabled // ignore: cast_nullable_to_non_nullable
as bool,walletEnabled: null == walletEnabled ? _self.walletEnabled : walletEnabled // ignore: cast_nullable_to_non_nullable
as bool,setupDone: null == setupDone ? _self.setupDone : setupDone // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of MemberProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmergencyContactCopyWith<$Res> get emergencyContact {
  
  return $EmergencyContactCopyWith<$Res>(_self.emergencyContact, (value) {
    return _then(_self.copyWith(emergencyContact: value));
  });
}/// Create a copy of MemberProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GymRefCopyWith<$Res> get homeGym {
  
  return $GymRefCopyWith<$Res>(_self.homeGym, (value) {
    return _then(_self.copyWith(homeGym: value));
  });
}
}


/// @nodoc
mixin _$EmergencyContact {

 String? get name; String? get relation; String? get phone;
/// Create a copy of EmergencyContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmergencyContactCopyWith<EmergencyContact> get copyWith => _$EmergencyContactCopyWithImpl<EmergencyContact>(this as EmergencyContact, _$identity);

  /// Serializes this EmergencyContact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmergencyContact&&(identical(other.name, name) || other.name == name)&&(identical(other.relation, relation) || other.relation == relation)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,relation,phone);

@override
String toString() {
  return 'EmergencyContact(name: $name, relation: $relation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $EmergencyContactCopyWith<$Res>  {
  factory $EmergencyContactCopyWith(EmergencyContact value, $Res Function(EmergencyContact) _then) = _$EmergencyContactCopyWithImpl;
@useResult
$Res call({
 String? name, String? relation, String? phone
});




}
/// @nodoc
class _$EmergencyContactCopyWithImpl<$Res>
    implements $EmergencyContactCopyWith<$Res> {
  _$EmergencyContactCopyWithImpl(this._self, this._then);

  final EmergencyContact _self;
  final $Res Function(EmergencyContact) _then;

/// Create a copy of EmergencyContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? relation = freezed,Object? phone = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,relation: freezed == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _EmergencyContact implements EmergencyContact {
  const _EmergencyContact({this.name, this.relation, this.phone});
  factory _EmergencyContact.fromJson(Map<String, dynamic> json) => _$EmergencyContactFromJson(json);

@override final  String? name;
@override final  String? relation;
@override final  String? phone;

/// Create a copy of EmergencyContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmergencyContactCopyWith<_EmergencyContact> get copyWith => __$EmergencyContactCopyWithImpl<_EmergencyContact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmergencyContactToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmergencyContact&&(identical(other.name, name) || other.name == name)&&(identical(other.relation, relation) || other.relation == relation)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,relation,phone);

@override
String toString() {
  return 'EmergencyContact(name: $name, relation: $relation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$EmergencyContactCopyWith<$Res> implements $EmergencyContactCopyWith<$Res> {
  factory _$EmergencyContactCopyWith(_EmergencyContact value, $Res Function(_EmergencyContact) _then) = __$EmergencyContactCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? relation, String? phone
});




}
/// @nodoc
class __$EmergencyContactCopyWithImpl<$Res>
    implements _$EmergencyContactCopyWith<$Res> {
  __$EmergencyContactCopyWithImpl(this._self, this._then);

  final _EmergencyContact _self;
  final $Res Function(_EmergencyContact) _then;

/// Create a copy of EmergencyContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? relation = freezed,Object? phone = freezed,}) {
  return _then(_EmergencyContact(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,relation: freezed == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GymRef {

 String get id; String get name;
/// Create a copy of GymRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GymRefCopyWith<GymRef> get copyWith => _$GymRefCopyWithImpl<GymRef>(this as GymRef, _$identity);

  /// Serializes this GymRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GymRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'GymRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $GymRefCopyWith<$Res>  {
  factory $GymRefCopyWith(GymRef value, $Res Function(GymRef) _then) = _$GymRefCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$GymRefCopyWithImpl<$Res>
    implements $GymRefCopyWith<$Res> {
  _$GymRefCopyWithImpl(this._self, this._then);

  final GymRef _self;
  final $Res Function(GymRef) _then;

/// Create a copy of GymRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _GymRef implements GymRef {
  const _GymRef({required this.id, required this.name});
  factory _GymRef.fromJson(Map<String, dynamic> json) => _$GymRefFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of GymRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GymRefCopyWith<_GymRef> get copyWith => __$GymRefCopyWithImpl<_GymRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GymRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GymRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'GymRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$GymRefCopyWith<$Res> implements $GymRefCopyWith<$Res> {
  factory _$GymRefCopyWith(_GymRef value, $Res Function(_GymRef) _then) = __$GymRefCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$GymRefCopyWithImpl<$Res>
    implements _$GymRefCopyWith<$Res> {
  __$GymRefCopyWithImpl(this._self, this._then);

  final _GymRef _self;
  final $Res Function(_GymRef) _then;

/// Create a copy of GymRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_GymRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Device {

 int get id; String get name; String get kind; String get platform; String get detail; DateTime get lastActiveAt; bool get stale; bool get current;
/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceCopyWith<Device> get copyWith => _$DeviceCopyWithImpl<Device>(this as Device, _$identity);

  /// Serializes this Device to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Device&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.lastActiveAt, lastActiveAt) || other.lastActiveAt == lastActiveAt)&&(identical(other.stale, stale) || other.stale == stale)&&(identical(other.current, current) || other.current == current));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,kind,platform,detail,lastActiveAt,stale,current);

@override
String toString() {
  return 'Device(id: $id, name: $name, kind: $kind, platform: $platform, detail: $detail, lastActiveAt: $lastActiveAt, stale: $stale, current: $current)';
}


}

/// @nodoc
abstract mixin class $DeviceCopyWith<$Res>  {
  factory $DeviceCopyWith(Device value, $Res Function(Device) _then) = _$DeviceCopyWithImpl;
@useResult
$Res call({
 int id, String name, String kind, String platform, String detail, DateTime lastActiveAt, bool stale, bool current
});




}
/// @nodoc
class _$DeviceCopyWithImpl<$Res>
    implements $DeviceCopyWith<$Res> {
  _$DeviceCopyWithImpl(this._self, this._then);

  final Device _self;
  final $Res Function(Device) _then;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? platform = null,Object? detail = null,Object? lastActiveAt = null,Object? stale = null,Object? current = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,lastActiveAt: null == lastActiveAt ? _self.lastActiveAt : lastActiveAt // ignore: cast_nullable_to_non_nullable
as DateTime,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Device implements Device {
  const _Device({required this.id, required this.name, required this.kind, required this.platform, required this.detail, required this.lastActiveAt, required this.stale, required this.current});
  factory _Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);

@override final  int id;
@override final  String name;
@override final  String kind;
@override final  String platform;
@override final  String detail;
@override final  DateTime lastActiveAt;
@override final  bool stale;
@override final  bool current;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceCopyWith<_Device> get copyWith => __$DeviceCopyWithImpl<_Device>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Device&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.lastActiveAt, lastActiveAt) || other.lastActiveAt == lastActiveAt)&&(identical(other.stale, stale) || other.stale == stale)&&(identical(other.current, current) || other.current == current));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,kind,platform,detail,lastActiveAt,stale,current);

@override
String toString() {
  return 'Device(id: $id, name: $name, kind: $kind, platform: $platform, detail: $detail, lastActiveAt: $lastActiveAt, stale: $stale, current: $current)';
}


}

/// @nodoc
abstract mixin class _$DeviceCopyWith<$Res> implements $DeviceCopyWith<$Res> {
  factory _$DeviceCopyWith(_Device value, $Res Function(_Device) _then) = __$DeviceCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String kind, String platform, String detail, DateTime lastActiveAt, bool stale, bool current
});




}
/// @nodoc
class __$DeviceCopyWithImpl<$Res>
    implements _$DeviceCopyWith<$Res> {
  __$DeviceCopyWithImpl(this._self, this._then);

  final _Device _self;
  final $Res Function(_Device) _then;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? platform = null,Object? detail = null,Object? lastActiveAt = null,Object? stale = null,Object? current = null,}) {
  return _then(_Device(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,lastActiveAt: null == lastActiveAt ? _self.lastActiveAt : lastActiveAt // ignore: cast_nullable_to_non_nullable
as DateTime,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ExportData {

 String get filename; DateTime get generatedAt; Map<String, dynamic> get data;
/// Create a copy of ExportData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportDataCopyWith<ExportData> get copyWith => _$ExportDataCopyWithImpl<ExportData>(this as ExportData, _$identity);

  /// Serializes this ExportData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportData&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,filename,generatedAt,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ExportData(filename: $filename, generatedAt: $generatedAt, data: $data)';
}


}

/// @nodoc
abstract mixin class $ExportDataCopyWith<$Res>  {
  factory $ExportDataCopyWith(ExportData value, $Res Function(ExportData) _then) = _$ExportDataCopyWithImpl;
@useResult
$Res call({
 String filename, DateTime generatedAt, Map<String, dynamic> data
});




}
/// @nodoc
class _$ExportDataCopyWithImpl<$Res>
    implements $ExportDataCopyWith<$Res> {
  _$ExportDataCopyWithImpl(this._self, this._then);

  final ExportData _self;
  final $Res Function(ExportData) _then;

/// Create a copy of ExportData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filename = null,Object? generatedAt = null,Object? data = null,}) {
  return _then(_self.copyWith(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ExportData implements ExportData {
  const _ExportData({required this.filename, required this.generatedAt, required final  Map<String, dynamic> data}): _data = data;
  factory _ExportData.fromJson(Map<String, dynamic> json) => _$ExportDataFromJson(json);

@override final  String filename;
@override final  DateTime generatedAt;
 final  Map<String, dynamic> _data;
@override Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of ExportData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExportDataCopyWith<_ExportData> get copyWith => __$ExportDataCopyWithImpl<_ExportData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExportDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExportData&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,filename,generatedAt,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'ExportData(filename: $filename, generatedAt: $generatedAt, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ExportDataCopyWith<$Res> implements $ExportDataCopyWith<$Res> {
  factory _$ExportDataCopyWith(_ExportData value, $Res Function(_ExportData) _then) = __$ExportDataCopyWithImpl;
@override @useResult
$Res call({
 String filename, DateTime generatedAt, Map<String, dynamic> data
});




}
/// @nodoc
class __$ExportDataCopyWithImpl<$Res>
    implements _$ExportDataCopyWith<$Res> {
  __$ExportDataCopyWithImpl(this._self, this._then);

  final _ExportData _self;
  final $Res Function(_ExportData) _then;

/// Create a copy of ExportData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filename = null,Object? generatedAt = null,Object? data = null,}) {
  return _then(_ExportData(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
