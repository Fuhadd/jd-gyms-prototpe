import 'package:freezed_annotation/freezed_annotation.dart';

part 'gym_models.freezed.dart';
part 'gym_models.g.dart';

/// How busy a gym or zone is: quiet, busy or very_busy.
enum BusyLevel {
  quiet,
  busy,
  @JsonValue('very_busy')
  veryBusy;

  static BusyLevel parse(String s) => switch (s) {
    'very_busy' => BusyLevel.veryBusy,
    'busy' => BusyLevel.busy,
    _ => BusyLevel.quiet,
  };
}

@freezed
abstract class GymSummary with _$GymSummary {
  const factory GymSummary({
    required String id,
    required String name,
    required String town,
    required String address,
    required double lat,
    required double lon,
    required double distanceMi,
    required String distanceLabel,
    required String opening,
    required int count,
    required int capacity,
    @JsonKey(unknownEnumValue: BusyLevel.quiet) required BusyLevel level,
    required String levelLabel,
    required bool isHome,
  }) = _GymSummary;

  factory GymSummary.fromJson(Map<String, dynamic> json) =>
      _$GymSummaryFromJson(json);
}

@freezed
abstract class GymDetail with _$GymDetail {
  const factory GymDetail({
    required String id,
    required String name,
    required String town,
    required String address,
    required double lat,
    required double lon,
    required double distanceMi,
    required String distanceLabel,
    required String opening,
    required int count,
    required int capacity,
    @JsonKey(unknownEnumValue: BusyLevel.quiet) required BusyLevel level,
    required String levelLabel,
    required bool isHome,
    required String phone,
    required String email,
    required String staffedWeekdays,
    required String staffedWeekend,
    required bool staffedNow,
    required String staffedToday,
    required List<String> facilities,
    String? usuallyBusyFrom,
  }) = _GymDetail;

  factory GymDetail.fromJson(Map<String, dynamic> json) =>
      _$GymDetailFromJson(json);
}

@freezed
abstract class Zone with _$Zone {
  const factory Zone({
    required String name,
    required int count,
    @JsonKey(unknownEnumValue: BusyLevel.quiet) required BusyLevel level,
    required String label,
  }) = _Zone;

  factory Zone.fromJson(Map<String, dynamic> json) => _$ZoneFromJson(json);
}

@freezed
abstract class CurvePoint with _$CurvePoint {
  const factory CurvePoint({required String time, required double fraction}) =
      _CurvePoint;

  factory CurvePoint.fromJson(Map<String, dynamic> json) =>
      _$CurvePointFromJson(json);
}

@freezed
abstract class Typical with _$Typical {
  const factory Typical({
    required String dayLabel,
    required List<CurvePoint> points,
    int? nowIndex,
  }) = _Typical;

  factory Typical.fromJson(Map<String, dynamic> json) =>
      _$TypicalFromJson(json);
}

@freezed
abstract class Hybrid with _$Hybrid {
  const factory Hybrid({required int rigsFree, required int rigsTotal}) =
      _Hybrid;

  factory Hybrid.fromJson(Map<String, dynamic> json) => _$HybridFromJson(json);
}

@freezed
abstract class Occupancy with _$Occupancy {
  const factory Occupancy({
    required String gymId,
    required String town,
    required int count,
    required int capacity,
    required double fraction,
    @JsonKey(unknownEnumValue: BusyLevel.quiet) required BusyLevel level,
    required String levelLabel,
    required DateTime updatedAt,
    required List<Zone> zones,
    required Hybrid hybrid,
    required Typical typical,
    String? quietAfter,
    required int quietThreshold,
    required bool alertActive,
  }) = _Occupancy;

  factory Occupancy.fromJson(Map<String, dynamic> json) =>
      _$OccupancyFromJson(json);
}
