// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pass_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PassData _$PassDataFromJson(Map<String, dynamic> json) => _PassData(
  token: json['token'] as String,
  issuedAt: DateTime.parse(json['issued_at'] as String),
  expiresAt: DateTime.parse(json['expires_at'] as String),
  validForS: (json['valid_for_s'] as num).toInt(),
  memberName: json['member_name'] as String,
  memberNumber: json['member_number'] as String,
  planName: json['plan_name'] as String,
  homeGym: json['home_gym'] as String,
  accessLine: json['access_line'] as String,
  status: json['status'] as String,
  statusLabel: json['status_label'] as String,
  offline: OfflineSpec.fromJson(json['offline'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PassDataToJson(_PassData instance) => <String, dynamic>{
  'token': instance.token,
  'issued_at': instance.issuedAt.toIso8601String(),
  'expires_at': instance.expiresAt.toIso8601String(),
  'valid_for_s': instance.validForS,
  'member_name': instance.memberName,
  'member_number': instance.memberNumber,
  'plan_name': instance.planName,
  'home_gym': instance.homeGym,
  'access_line': instance.accessLine,
  'status': instance.status,
  'status_label': instance.statusLabel,
  'offline': instance.offline.toJson(),
};

_OfflineSpec _$OfflineSpecFromJson(Map<String, dynamic> json) => _OfflineSpec(
  algorithm: json['algorithm'] as String,
  stepS: (json['step_s'] as num).toInt(),
  format: json['format'] as String,
  deviceId: (json['device_id'] as num).toInt(),
);

Map<String, dynamic> _$OfflineSpecToJson(_OfflineSpec instance) =>
    <String, dynamic>{
      'algorithm': instance.algorithm,
      'step_s': instance.stepS,
      'format': instance.format,
      'device_id': instance.deviceId,
    };

_PinData _$PinDataFromJson(Map<String, dynamic> json) => _PinData(
  pin: json['pin'] as String,
  expiresAt: DateTime.parse(json['expires_at'] as String),
  validForS: (json['valid_for_s'] as num).toInt(),
  stepS: (json['step_s'] as num).toInt(),
);

Map<String, dynamic> _$PinDataToJson(_PinData instance) => <String, dynamic>{
  'pin': instance.pin,
  'expires_at': instance.expiresAt.toIso8601String(),
  'valid_for_s': instance.validForS,
  'step_s': instance.stepS,
};
