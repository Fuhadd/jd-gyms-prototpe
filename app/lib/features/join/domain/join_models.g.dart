// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Plan _$PlanFromJson(Map<String, dynamic> json) => _Plan(
  id: json['id'] as String,
  name: json['name'] as String,
  price: Money.fromJson(json['price'] as Map<String, dynamic>),
  priceLabel: json['price_label'] as String,
  tagline: json['tagline'] as String,
  features: (json['features'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  excluded:
      (json['excluded'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  allGyms: json['all_gyms'] as bool,
  joinableInApp: json['joinable_in_app'] as bool,
);

Map<String, dynamic> _$PlanToJson(_Plan instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price.toJson(),
  'price_label': instance.priceLabel,
  'tagline': instance.tagline,
  'features': instance.features,
  'excluded': instance.excluded,
  'all_gyms': instance.allGyms,
  'joinable_in_app': instance.joinableInApp,
};

_JoinResult _$JoinResultFromJson(Map<String, dynamic> json) => _JoinResult(
  memberNumber: json['member_number'] as String,
  planName: json['plan_name'] as String,
  homeGym: json['home_gym'] as String,
  paidToday: Money.fromJson(json['paid_today'] as Map<String, dynamic>),
  nextPayment: Money.fromJson(json['next_payment'] as Map<String, dynamic>),
  nextPaymentDate: DateTime.parse(json['next_payment_date'] as String),
  nextPaymentLabel: json['next_payment_label'] as String,
);

Map<String, dynamic> _$JoinResultToJson(_JoinResult instance) =>
    <String, dynamic>{
      'member_number': instance.memberNumber,
      'plan_name': instance.planName,
      'home_gym': instance.homeGym,
      'paid_today': instance.paidToday.toJson(),
      'next_payment': instance.nextPayment.toJson(),
      'next_payment_date': instance.nextPaymentDate.toIso8601String(),
      'next_payment_label': instance.nextPaymentLabel,
    };
