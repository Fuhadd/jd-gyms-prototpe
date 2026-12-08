// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/money.dart';
import '../../../features/membership/domain/membership_models.dart';

part 'payment_models.freezed.dart';
part 'payment_models.g.dart';

/// `PaymentsOut` from the API.
@freezed
abstract class PaymentsData with _$PaymentsData {
  const factory PaymentsData({
    Money? nextPayment,
    DateTime? nextPaymentDate,
    String? nextPaymentDateLabel,
    String? nextPaymentNote,
    required PaymentMethodInfo method,
    required List<PaymentRow> history,
    FailedPayment? failed,
  }) = _PaymentsData;

  factory PaymentsData.fromJson(Map<String, dynamic> json) =>
      _$PaymentsDataFromJson(json);
}

/// `MethodOut` from the API.
@freezed
abstract class PaymentMethodInfo with _$PaymentMethodInfo {
  const factory PaymentMethodInfo({
    required String kind,
    required String label,
    String? brand,
    String? last4,
    String? expiryLabel,
  }) = _PaymentMethodInfo;

  factory PaymentMethodInfo.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodInfoFromJson(json);
}

/// `PaymentRow` from the API.
@freezed
abstract class PaymentRow with _$PaymentRow {
  const factory PaymentRow({
    required int id,
    required DateTime takenOn,
    required String dateLabel,
    required String status,
    required String statusLabel,
    required Money amount,
    required bool moneyBack,
    required String description,
  }) = _PaymentRow;

  factory PaymentRow.fromJson(Map<String, dynamic> json) =>
      _$PaymentRowFromJson(json);
}

/// `RetryResponse` from the API.
@freezed
abstract class RetryResult with _$RetryResult {
  const factory RetryResult({
    required PaymentRow paid,
    required String message,
  }) = _RetryResult;

  factory RetryResult.fromJson(Map<String, dynamic> json) =>
      _$RetryResultFromJson(json);
}
