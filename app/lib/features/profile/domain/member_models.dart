// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_models.freezed.dart';
part 'member_models.g.dart';

/// `MemberProfile` from the API.
@freezed
abstract class MemberProfile with _$MemberProfile {
  const factory MemberProfile({
    required int id,
    required String fullName,
    required String firstName,
    required String initials,
    required String email,
    String? mobile,
    DateTime? dateOfBirth,
    String? dateOfBirthLabel,
    String? address,
    required EmergencyContact emergencyContact,
    required String memberNumber,
    required GymRef homeGym,
    required String referralCode,
    required int weeklyGoal,
    required bool marketingOptIn,
    required bool faceIdEnabled,
    required bool walletEnabled,
    required bool setupDone,
  }) = _MemberProfile;

  factory MemberProfile.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileFromJson(json);
}

/// `EmergencyContact` from the API.
@freezed
abstract class EmergencyContact with _$EmergencyContact {
  const factory EmergencyContact({
    String? name,
    String? relation,
    String? phone,
  }) = _EmergencyContact;

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      _$EmergencyContactFromJson(json);
}

/// `GymRef` from the API.
@freezed
abstract class GymRef with _$GymRef {
  const factory GymRef({required String id, required String name}) = _GymRef;

  factory GymRef.fromJson(Map<String, dynamic> json) => _$GymRefFromJson(json);
}

/// `DeviceOut` from the API.
@freezed
abstract class Device with _$Device {
  const factory Device({
    required int id,
    required String name,
    required String kind,
    required String platform,
    required String detail,
    required DateTime lastActiveAt,
    required bool stale,
    required bool current,
  }) = _Device;

  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);
}

/// `ExportResponse` from the API.
@freezed
abstract class ExportData with _$ExportData {
  const factory ExportData({
    required String filename,
    required DateTime generatedAt,
    required Map<String, dynamic> data,
  }) = _ExportData;

  factory ExportData.fromJson(Map<String, dynamic> json) =>
      _$ExportDataFromJson(json);
}
