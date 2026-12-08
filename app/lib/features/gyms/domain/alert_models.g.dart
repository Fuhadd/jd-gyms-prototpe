// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuietAlert _$QuietAlertFromJson(Map<String, dynamic> json) => _QuietAlert(
  id: (json['id'] as num).toInt(),
  gymId: json['gym_id'] as String,
  threshold: (json['threshold'] as num).toInt(),
  active: json['active'] as bool,
  message: json['message'] as String,
);

Map<String, dynamic> _$QuietAlertToJson(_QuietAlert instance) =>
    <String, dynamic>{
      'id': instance.id,
      'gym_id': instance.gymId,
      'threshold': instance.threshold,
      'active': instance.active,
      'message': instance.message,
    };
