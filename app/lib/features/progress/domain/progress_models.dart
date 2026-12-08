// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress_models.freezed.dart';
part 'progress_models.g.dart';

/// `ProgressSummary` from the API.
@freezed
abstract class ProgressSummary with _$ProgressSummary {
  const factory ProgressSummary({
    required int streakWeeks,
    required String streakMessage,
    required bool streakPaused,
    required int thisWeek,
    required int weeklyGoal,
    required String monthName,
    required MonthStats month,
    required List<List<String>> heatMap,
    required List<Visit> recent,
  }) = _ProgressSummary;

  factory ProgressSummary.fromJson(Map<String, dynamic> json) =>
      _$ProgressSummaryFromJson(json);
}

/// `MonthStats` from the API.
@freezed
abstract class MonthStats with _$MonthStats {
  const factory MonthStats({
    required String monthLabel,
    required int visits,
    String? averageLabel,
    int? changePct,
    String? changeLabel,
    required String previousMonthLabel,
  }) = _MonthStats;

  factory MonthStats.fromJson(Map<String, dynamic> json) =>
      _$MonthStatsFromJson(json);
}

/// `VisitOut` from the API.
@freezed
abstract class Visit with _$Visit {
  const factory Visit({
    required int id,
    required String gymId,
    required DateTime checkedInAt,
    DateTime? checkedOutAt,
    required String dayLabel,
    required String detail,
    required String durationLabel,
  }) = _Visit;

  factory Visit.fromJson(Map<String, dynamic> json) => _$VisitFromJson(json);
}
