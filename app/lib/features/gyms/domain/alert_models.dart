// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert_models.freezed.dart';
part 'alert_models.g.dart';

/// `QuietAlertOut` from the API.
@freezed
abstract class QuietAlert with _$QuietAlert {
  const factory QuietAlert({
    required int id,
    required String gymId,
    required int threshold,
    required bool active,
    required String message,
  }) = _QuietAlert;

  factory QuietAlert.fromJson(Map<String, dynamic> json) =>
      _$QuietAlertFromJson(json);
}
