// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemberProfile _$MemberProfileFromJson(Map<String, dynamic> json) =>
    _MemberProfile(
      id: (json['id'] as num).toInt(),
      fullName: json['full_name'] as String,
      firstName: json['first_name'] as String,
      initials: json['initials'] as String,
      email: json['email'] as String,
      mobile: json['mobile'] as String?,
      dateOfBirth: json['date_of_birth'] == null
          ? null
          : DateTime.parse(json['date_of_birth'] as String),
      dateOfBirthLabel: json['date_of_birth_label'] as String?,
      address: json['address'] as String?,
      emergencyContact: EmergencyContact.fromJson(
        json['emergency_contact'] as Map<String, dynamic>,
      ),
      memberNumber: json['member_number'] as String,
      homeGym: GymRef.fromJson(json['home_gym'] as Map<String, dynamic>),
      referralCode: json['referral_code'] as String,
      weeklyGoal: (json['weekly_goal'] as num).toInt(),
      marketingOptIn: json['marketing_opt_in'] as bool,
      faceIdEnabled: json['face_id_enabled'] as bool,
      walletEnabled: json['wallet_enabled'] as bool,
      setupDone: json['setup_done'] as bool,
    );

Map<String, dynamic> _$MemberProfileToJson(_MemberProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'first_name': instance.firstName,
      'initials': instance.initials,
      'email': instance.email,
      'mobile': instance.mobile,
      'date_of_birth': instance.dateOfBirth?.toIso8601String(),
      'date_of_birth_label': instance.dateOfBirthLabel,
      'address': instance.address,
      'emergency_contact': instance.emergencyContact.toJson(),
      'member_number': instance.memberNumber,
      'home_gym': instance.homeGym.toJson(),
      'referral_code': instance.referralCode,
      'weekly_goal': instance.weeklyGoal,
      'marketing_opt_in': instance.marketingOptIn,
      'face_id_enabled': instance.faceIdEnabled,
      'wallet_enabled': instance.walletEnabled,
      'setup_done': instance.setupDone,
    };

_EmergencyContact _$EmergencyContactFromJson(Map<String, dynamic> json) =>
    _EmergencyContact(
      name: json['name'] as String?,
      relation: json['relation'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$EmergencyContactToJson(_EmergencyContact instance) =>
    <String, dynamic>{
      'name': instance.name,
      'relation': instance.relation,
      'phone': instance.phone,
    };

_GymRef _$GymRefFromJson(Map<String, dynamic> json) =>
    _GymRef(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$GymRefToJson(_GymRef instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_Device _$DeviceFromJson(Map<String, dynamic> json) => _Device(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  kind: json['kind'] as String,
  platform: json['platform'] as String,
  detail: json['detail'] as String,
  lastActiveAt: DateTime.parse(json['last_active_at'] as String),
  stale: json['stale'] as bool,
  current: json['current'] as bool,
);

Map<String, dynamic> _$DeviceToJson(_Device instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'kind': instance.kind,
  'platform': instance.platform,
  'detail': instance.detail,
  'last_active_at': instance.lastActiveAt.toIso8601String(),
  'stale': instance.stale,
  'current': instance.current,
};

_ExportData _$ExportDataFromJson(Map<String, dynamic> json) => _ExportData(
  filename: json['filename'] as String,
  generatedAt: DateTime.parse(json['generated_at'] as String),
  data: json['data'] as Map<String, dynamic>,
);

Map<String, dynamic> _$ExportDataToJson(_ExportData instance) =>
    <String, dynamic>{
      'filename': instance.filename,
      'generated_at': instance.generatedAt.toIso8601String(),
      'data': instance.data,
    };
