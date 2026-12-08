// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pass_models.freezed.dart';
part 'pass_models.g.dart';

/// `PassOut` from the API.
@freezed
abstract class PassData with _$PassData {
  const factory PassData({
    required String token,
    required DateTime issuedAt,
    required DateTime expiresAt,
    required int validForS,
    required String memberName,
    required String memberNumber,
    required String planName,
    required String homeGym,
    required String accessLine,
    required String status,
    required String statusLabel,
    required OfflineSpec offline,
  }) = _PassData;

  factory PassData.fromJson(Map<String, dynamic> json) =>
      _$PassDataFromJson(json);
}

/// `OfflineSpec` from the API.
@freezed
abstract class OfflineSpec with _$OfflineSpec {
  const factory OfflineSpec({
    required String algorithm,
    required int stepS,
    required String format,
    required int deviceId,
  }) = _OfflineSpec;

  factory OfflineSpec.fromJson(Map<String, dynamic> json) =>
      _$OfflineSpecFromJson(json);
}

/// `PinOut` from the API.
@freezed
abstract class PinData with _$PinData {
  const factory PinData({
    required String pin,
    required DateTime expiresAt,
    required int validForS,
    required int stepS,
  }) = _PinData;

  factory PinData.fromJson(Map<String, dynamic> json) =>
      _$PinDataFromJson(json);
}
