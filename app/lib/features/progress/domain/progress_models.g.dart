// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProgressSummary _$ProgressSummaryFromJson(Map<String, dynamic> json) =>
    _ProgressSummary(
      streakWeeks: (json['streak_weeks'] as num).toInt(),
      streakMessage: json['streak_message'] as String,
      streakPaused: json['streak_paused'] as bool,
      thisWeek: (json['this_week'] as num).toInt(),
      weeklyGoal: (json['weekly_goal'] as num).toInt(),
      monthName: json['month_name'] as String,
      month: MonthStats.fromJson(json['month'] as Map<String, dynamic>),
      heatMap: (json['heat_map'] as List<dynamic>)
          .map((e) => (e as List<dynamic>).map((e) => e as String).toList())
          .toList(),
      recent: (json['recent'] as List<dynamic>)
          .map((e) => Visit.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProgressSummaryToJson(_ProgressSummary instance) =>
    <String, dynamic>{
      'streak_weeks': instance.streakWeeks,
      'streak_message': instance.streakMessage,
      'streak_paused': instance.streakPaused,
      'this_week': instance.thisWeek,
      'weekly_goal': instance.weeklyGoal,
      'month_name': instance.monthName,
      'month': instance.month.toJson(),
      'heat_map': instance.heatMap,
      'recent': instance.recent.map((e) => e.toJson()).toList(),
    };

_MonthStats _$MonthStatsFromJson(Map<String, dynamic> json) => _MonthStats(
  monthLabel: json['month_label'] as String,
  visits: (json['visits'] as num).toInt(),
  averageLabel: json['average_label'] as String?,
  changePct: (json['change_pct'] as num?)?.toInt(),
  changeLabel: json['change_label'] as String?,
  previousMonthLabel: json['previous_month_label'] as String,
);

Map<String, dynamic> _$MonthStatsToJson(_MonthStats instance) =>
    <String, dynamic>{
      'month_label': instance.monthLabel,
      'visits': instance.visits,
      'average_label': instance.averageLabel,
      'change_pct': instance.changePct,
      'change_label': instance.changeLabel,
      'previous_month_label': instance.previousMonthLabel,
    };

_Visit _$VisitFromJson(Map<String, dynamic> json) => _Visit(
  id: (json['id'] as num).toInt(),
  gymId: json['gym_id'] as String,
  checkedInAt: DateTime.parse(json['checked_in_at'] as String),
  checkedOutAt: json['checked_out_at'] == null
      ? null
      : DateTime.parse(json['checked_out_at'] as String),
  dayLabel: json['day_label'] as String,
  detail: json['detail'] as String,
  durationLabel: json['duration_label'] as String,
);

Map<String, dynamic> _$VisitToJson(_Visit instance) => <String, dynamic>{
  'id': instance.id,
  'gym_id': instance.gymId,
  'checked_in_at': instance.checkedInAt.toIso8601String(),
  'checked_out_at': instance.checkedOutAt?.toIso8601String(),
  'day_label': instance.dayLabel,
  'detail': instance.detail,
  'duration_label': instance.durationLabel,
};
