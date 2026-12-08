// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'membership_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MembershipInfo _$MembershipInfoFromJson(Map<String, dynamic> json) =>
    _MembershipInfo(
      plan: PlanRef.fromJson(json['plan'] as Map<String, dynamic>),
      price: Money.fromJson(json['price'] as Map<String, dynamic>),
      priceLabel: json['price_label'] as String,
      status: json['status'] as String,
      statusLabel: json['status_label'] as String,
      startedOn: DateTime.parse(json['started_on'] as String),
      nextPaymentDate: json['next_payment_date'] == null
          ? null
          : DateTime.parse(json['next_payment_date'] as String),
      nextPaymentLabel: json['next_payment_label'] as String?,
      nextBillDateLabel: json['next_bill_date_label'] as String,
      paidUntil: DateTime.parse(json['paid_until'] as String),
      paidUntilLabel: json['paid_until_label'] as String,
      freeze: json['freeze'] == null
          ? null
          : FreezeInfo.fromJson(json['freeze'] as Map<String, dynamic>),
      pendingPlan: json['pending_plan'] == null
          ? null
          : PendingPlan.fromJson(json['pending_plan'] as Map<String, dynamic>),
      cancellation: json['cancellation'] == null
          ? null
          : Cancellation.fromJson(json['cancellation'] as Map<String, dynamic>),
      paymentFailed: json['payment_failed'] == null
          ? null
          : FailedPayment.fromJson(
              json['payment_failed'] as Map<String, dynamic>,
            ),
      passStatus: json['pass_status'] as String,
      passLabel: json['pass_label'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _$MembershipInfoToJson(_MembershipInfo instance) =>
    <String, dynamic>{
      'plan': instance.plan.toJson(),
      'price': instance.price.toJson(),
      'price_label': instance.priceLabel,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'started_on': instance.startedOn.toIso8601String(),
      'next_payment_date': instance.nextPaymentDate?.toIso8601String(),
      'next_payment_label': instance.nextPaymentLabel,
      'next_bill_date_label': instance.nextBillDateLabel,
      'paid_until': instance.paidUntil.toIso8601String(),
      'paid_until_label': instance.paidUntilLabel,
      'freeze': instance.freeze?.toJson(),
      'pending_plan': instance.pendingPlan?.toJson(),
      'cancellation': instance.cancellation?.toJson(),
      'payment_failed': instance.paymentFailed?.toJson(),
      'pass_status': instance.passStatus,
      'pass_label': instance.passLabel,
      'email': instance.email,
    };

_PlanRef _$PlanRefFromJson(Map<String, dynamic> json) =>
    _PlanRef(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$PlanRefToJson(_PlanRef instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_FreezeInfo _$FreezeInfoFromJson(Map<String, dynamic> json) => _FreezeInfo(
  id: (json['id'] as num?)?.toInt(),
  months: (json['months'] as num).toInt(),
  startsOn: DateTime.parse(json['starts_on'] as String),
  endsOn: DateTime.parse(json['ends_on'] as String),
  startsLabel: json['starts_label'] as String,
  backOnLabel: json['back_on_label'] as String,
  rangeLabel: json['range_label'] as String,
  passWorksUntilLabel: json['pass_works_until_label'] as String,
  whileFrozen: Money.fromJson(json['while_frozen'] as Map<String, dynamic>),
  firstPaymentBackLabel: json['first_payment_back_label'] as String,
  streakPausedLabel: json['streak_paused_label'] as String,
  inProgress: json['in_progress'] as bool,
);

Map<String, dynamic> _$FreezeInfoToJson(_FreezeInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'months': instance.months,
      'starts_on': instance.startsOn.toIso8601String(),
      'ends_on': instance.endsOn.toIso8601String(),
      'starts_label': instance.startsLabel,
      'back_on_label': instance.backOnLabel,
      'range_label': instance.rangeLabel,
      'pass_works_until_label': instance.passWorksUntilLabel,
      'while_frozen': instance.whileFrozen.toJson(),
      'first_payment_back_label': instance.firstPaymentBackLabel,
      'streak_paused_label': instance.streakPausedLabel,
      'in_progress': instance.inProgress,
    };

_PendingPlan _$PendingPlanFromJson(Map<String, dynamic> json) => _PendingPlan(
  plan: PlanRef.fromJson(json['plan'] as Map<String, dynamic>),
  fromDate: DateTime.parse(json['from_date'] as String),
  label: json['label'] as String,
);

Map<String, dynamic> _$PendingPlanToJson(_PendingPlan instance) =>
    <String, dynamic>{
      'plan': instance.plan.toJson(),
      'from_date': instance.fromDate.toIso8601String(),
      'label': instance.label,
    };

_Cancellation _$CancellationFromJson(Map<String, dynamic> json) =>
    _Cancellation(
      endsOn: DateTime.parse(json['ends_on'] as String),
      endsLabel: json['ends_label'] as String,
      moreToPay: Money.fromJson(json['more_to_pay'] as Map<String, dynamic>),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$CancellationToJson(_Cancellation instance) =>
    <String, dynamic>{
      'ends_on': instance.endsOn.toIso8601String(),
      'ends_label': instance.endsLabel,
      'more_to_pay': instance.moreToPay.toJson(),
      'reason': instance.reason,
    };

_FailedPayment _$FailedPaymentFromJson(Map<String, dynamic> json) =>
    _FailedPayment(
      paymentId: (json['payment_id'] as num).toInt(),
      amount: Money.fromJson(json['amount'] as Map<String, dynamic>),
      dateLabel: json['date_label'] as String,
      passWorksUntilLabel: json['pass_works_until_label'] as String,
      passWorksUntilShort: json['pass_works_until_short'] as String,
      methodLabel: json['method_label'] as String,
    );

Map<String, dynamic> _$FailedPaymentToJson(_FailedPayment instance) =>
    <String, dynamic>{
      'payment_id': instance.paymentId,
      'amount': instance.amount.toJson(),
      'date_label': instance.dateLabel,
      'pass_works_until_label': instance.passWorksUntilLabel,
      'pass_works_until_short': instance.passWorksUntilShort,
      'method_label': instance.methodLabel,
    };
