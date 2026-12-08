// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/money.dart';

part 'membership_models.freezed.dart';
part 'membership_models.g.dart';

/// `MembershipOut` from the API.
@freezed
abstract class MembershipInfo with _$MembershipInfo {
  const factory MembershipInfo({
    required PlanRef plan,
    required Money price,
    required String priceLabel,
    required String status,
    required String statusLabel,
    required DateTime startedOn,
    DateTime? nextPaymentDate,
    String? nextPaymentLabel,
    required String nextBillDateLabel,
    required DateTime paidUntil,
    required String paidUntilLabel,
    FreezeInfo? freeze,
    PendingPlan? pendingPlan,
    Cancellation? cancellation,
    FailedPayment? paymentFailed,
    required String passStatus,
    required String passLabel,
    required String email,
  }) = _MembershipInfo;

  factory MembershipInfo.fromJson(Map<String, dynamic> json) =>
      _$MembershipInfoFromJson(json);
}

/// `PlanRef` from the API.
@freezed
abstract class PlanRef with _$PlanRef {
  const factory PlanRef({required String id, required String name}) = _PlanRef;

  factory PlanRef.fromJson(Map<String, dynamic> json) =>
      _$PlanRefFromJson(json);
}

/// `FreezeOut` from the API.
@freezed
abstract class FreezeInfo with _$FreezeInfo {
  const factory FreezeInfo({
    int? id,
    required int months,
    required DateTime startsOn,
    required DateTime endsOn,
    required String startsLabel,
    required String backOnLabel,
    required String rangeLabel,
    required String passWorksUntilLabel,
    required Money whileFrozen,
    required String firstPaymentBackLabel,
    required String streakPausedLabel,
    required bool inProgress,
  }) = _FreezeInfo;

  factory FreezeInfo.fromJson(Map<String, dynamic> json) =>
      _$FreezeInfoFromJson(json);
}

/// `PendingPlan` from the API.
@freezed
abstract class PendingPlan with _$PendingPlan {
  const factory PendingPlan({
    required PlanRef plan,
    required DateTime fromDate,
    required String label,
  }) = _PendingPlan;

  factory PendingPlan.fromJson(Map<String, dynamic> json) =>
      _$PendingPlanFromJson(json);
}

/// `Cancellation` from the API.
@freezed
abstract class Cancellation with _$Cancellation {
  const factory Cancellation({
    required DateTime endsOn,
    required String endsLabel,
    required Money moreToPay,
    String? reason,
  }) = _Cancellation;

  factory Cancellation.fromJson(Map<String, dynamic> json) =>
      _$CancellationFromJson(json);
}

/// `FailedPayment` from the API.
@freezed
abstract class FailedPayment with _$FailedPayment {
  const factory FailedPayment({
    required int paymentId,
    required Money amount,
    required String dateLabel,
    required String passWorksUntilLabel,
    required String passWorksUntilShort,
    required String methodLabel,
  }) = _FailedPayment;

  factory FailedPayment.fromJson(Map<String, dynamic> json) =>
      _$FailedPaymentFromJson(json);
}
