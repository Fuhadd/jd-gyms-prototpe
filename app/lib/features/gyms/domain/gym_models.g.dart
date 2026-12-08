// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gym_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GymSummary _$GymSummaryFromJson(Map<String, dynamic> json) => _GymSummary(
  id: json['id'] as String,
  name: json['name'] as String,
  town: json['town'] as String,
  address: json['address'] as String,
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
  distanceMi: (json['distance_mi'] as num).toDouble(),
  distanceLabel: json['distance_label'] as String,
  opening: json['opening'] as String,
  count: (json['count'] as num).toInt(),
  capacity: (json['capacity'] as num).toInt(),
  level: $enumDecode(
    _$BusyLevelEnumMap,
    json['level'],
    unknownValue: BusyLevel.quiet,
  ),
  levelLabel: json['level_label'] as String,
  isHome: json['is_home'] as bool,
);

Map<String, dynamic> _$GymSummaryToJson(_GymSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'town': instance.town,
      'address': instance.address,
      'lat': instance.lat,
      'lon': instance.lon,
      'distance_mi': instance.distanceMi,
      'distance_label': instance.distanceLabel,
      'opening': instance.opening,
      'count': instance.count,
      'capacity': instance.capacity,
      'level': _$BusyLevelEnumMap[instance.level]!,
      'level_label': instance.levelLabel,
      'is_home': instance.isHome,
    };

const _$BusyLevelEnumMap = {
  BusyLevel.quiet: 'quiet',
  BusyLevel.busy: 'busy',
  BusyLevel.veryBusy: 'very_busy',
};

_GymDetail _$GymDetailFromJson(Map<String, dynamic> json) => _GymDetail(
  id: json['id'] as String,
  name: json['name'] as String,
  town: json['town'] as String,
  address: json['address'] as String,
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
  distanceMi: (json['distance_mi'] as num).toDouble(),
  distanceLabel: json['distance_label'] as String,
  opening: json['opening'] as String,
  count: (json['count'] as num).toInt(),
  capacity: (json['capacity'] as num).toInt(),
  level: $enumDecode(
    _$BusyLevelEnumMap,
    json['level'],
    unknownValue: BusyLevel.quiet,
  ),
  levelLabel: json['level_label'] as String,
  isHome: json['is_home'] as bool,
  phone: json['phone'] as String,
  email: json['email'] as String,
  staffedWeekdays: json['staffed_weekdays'] as String,
  staffedWeekend: json['staffed_weekend'] as String,
  staffedNow: json['staffed_now'] as bool,
  staffedToday: json['staffed_today'] as String,
  facilities: (json['facilities'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  usuallyBusyFrom: json['usually_busy_from'] as String?,
);

Map<String, dynamic> _$GymDetailToJson(_GymDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'town': instance.town,
      'address': instance.address,
      'lat': instance.lat,
      'lon': instance.lon,
      'distance_mi': instance.distanceMi,
      'distance_label': instance.distanceLabel,
      'opening': instance.opening,
      'count': instance.count,
      'capacity': instance.capacity,
      'level': _$BusyLevelEnumMap[instance.level]!,
      'level_label': instance.levelLabel,
      'is_home': instance.isHome,
      'phone': instance.phone,
      'email': instance.email,
      'staffed_weekdays': instance.staffedWeekdays,
      'staffed_weekend': instance.staffedWeekend,
      'staffed_now': instance.staffedNow,
      'staffed_today': instance.staffedToday,
      'facilities': instance.facilities,
      'usually_busy_from': instance.usuallyBusyFrom,
    };

_Zone _$ZoneFromJson(Map<String, dynamic> json) => _Zone(
  name: json['name'] as String,
  count: (json['count'] as num).toInt(),
  level: $enumDecode(
    _$BusyLevelEnumMap,
    json['level'],
    unknownValue: BusyLevel.quiet,
  ),
  label: json['label'] as String,
);

Map<String, dynamic> _$ZoneToJson(_Zone instance) => <String, dynamic>{
  'name': instance.name,
  'count': instance.count,
  'level': _$BusyLevelEnumMap[instance.level]!,
  'label': instance.label,
};

_CurvePoint _$CurvePointFromJson(Map<String, dynamic> json) => _CurvePoint(
  time: json['time'] as String,
  fraction: (json['fraction'] as num).toDouble(),
);

Map<String, dynamic> _$CurvePointToJson(_CurvePoint instance) =>
    <String, dynamic>{'time': instance.time, 'fraction': instance.fraction};

_Typical _$TypicalFromJson(Map<String, dynamic> json) => _Typical(
  dayLabel: json['day_label'] as String,
  points: (json['points'] as List<dynamic>)
      .map((e) => CurvePoint.fromJson(e as Map<String, dynamic>))
      .toList(),
  nowIndex: (json['now_index'] as num?)?.toInt(),
);

Map<String, dynamic> _$TypicalToJson(_Typical instance) => <String, dynamic>{
  'day_label': instance.dayLabel,
  'points': instance.points.map((e) => e.toJson()).toList(),
  'now_index': instance.nowIndex,
};

_Hybrid _$HybridFromJson(Map<String, dynamic> json) => _Hybrid(
  rigsFree: (json['rigs_free'] as num).toInt(),
  rigsTotal: (json['rigs_total'] as num).toInt(),
);

Map<String, dynamic> _$HybridToJson(_Hybrid instance) => <String, dynamic>{
  'rigs_free': instance.rigsFree,
  'rigs_total': instance.rigsTotal,
};

_Occupancy _$OccupancyFromJson(Map<String, dynamic> json) => _Occupancy(
  gymId: json['gym_id'] as String,
  town: json['town'] as String,
  count: (json['count'] as num).toInt(),
  capacity: (json['capacity'] as num).toInt(),
  fraction: (json['fraction'] as num).toDouble(),
  level: $enumDecode(
    _$BusyLevelEnumMap,
    json['level'],
    unknownValue: BusyLevel.quiet,
  ),
  levelLabel: json['level_label'] as String,
  updatedAt: DateTime.parse(json['updated_at'] as String),
  zones: (json['zones'] as List<dynamic>)
      .map((e) => Zone.fromJson(e as Map<String, dynamic>))
      .toList(),
  hybrid: Hybrid.fromJson(json['hybrid'] as Map<String, dynamic>),
  typical: Typical.fromJson(json['typical'] as Map<String, dynamic>),
  quietAfter: json['quiet_after'] as String?,
  quietThreshold: (json['quiet_threshold'] as num).toInt(),
  alertActive: json['alert_active'] as bool,
);

Map<String, dynamic> _$OccupancyToJson(_Occupancy instance) =>
    <String, dynamic>{
      'gym_id': instance.gymId,
      'town': instance.town,
      'count': instance.count,
      'capacity': instance.capacity,
      'fraction': instance.fraction,
      'level': _$BusyLevelEnumMap[instance.level]!,
      'level_label': instance.levelLabel,
      'updated_at': instance.updatedAt.toIso8601String(),
      'zones': instance.zones.map((e) => e.toJson()).toList(),
      'hybrid': instance.hybrid.toJson(),
      'typical': instance.typical.toJson(),
      'quiet_after': instance.quietAfter,
      'quiet_threshold': instance.quietThreshold,
      'alert_active': instance.alertActive,
    };
