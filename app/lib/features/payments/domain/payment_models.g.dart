// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentsData _$PaymentsDataFromJson(Map<String, dynamic> json) =>
    _PaymentsData(
      nextPayment: json['next_payment'] == null
          ? null
          : Money.fromJson(json['next_payment'] as Map<String, dynamic>),
      nextPaymentDate: json['next_payment_date'] == null
          ? null
          : DateTime.parse(json['next_payment_date'] as String),
      nextPaymentDateLabel: json['next_payment_date_label'] as String?,
      nextPaymentNote: json['next_payment_note'] as String?,
      method: PaymentMethodInfo.fromJson(
        json['method'] as Map<String, dynamic>,
      ),
      history: (json['history'] as List<dynamic>)
          .map((e) => PaymentRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      failed: json['failed'] == null
          ? null
          : FailedPayment.fromJson(json['failed'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PaymentsDataToJson(_PaymentsData instance) =>
    <String, dynamic>{
      'next_payment': instance.nextPayment?.toJson(),
      'next_payment_date': instance.nextPaymentDate?.toIso8601String(),
      'next_payment_date_label': instance.nextPaymentDateLabel,
      'next_payment_note': instance.nextPaymentNote,
      'method': instance.method.toJson(),
      'history': instance.history.map((e) => e.toJson()).toList(),
      'failed': instance.failed?.toJson(),
    };

_PaymentMethodInfo _$PaymentMethodInfoFromJson(Map<String, dynamic> json) =>
    _PaymentMethodInfo(
      kind: json['kind'] as String,
      label: json['label'] as String,
      brand: json['brand'] as String?,
      last4: json['last4'] as String?,
      expiryLabel: json['expiry_label'] as String?,
    );

Map<String, dynamic> _$PaymentMethodInfoToJson(_PaymentMethodInfo instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'label': instance.label,
      'brand': instance.brand,
      'last4': instance.last4,
      'expiry_label': instance.expiryLabel,
    };

_PaymentRow _$PaymentRowFromJson(Map<String, dynamic> json) => _PaymentRow(
  id: (json['id'] as num).toInt(),
  takenOn: DateTime.parse(json['taken_on'] as String),
  dateLabel: json['date_label'] as String,
  status: json['status'] as String,
  statusLabel: json['status_label'] as String,
  amount: Money.fromJson(json['amount'] as Map<String, dynamic>),
  moneyBack: json['money_back'] as bool,
  description: json['description'] as String,
);

Map<String, dynamic> _$PaymentRowToJson(_PaymentRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'taken_on': instance.takenOn.toIso8601String(),
      'date_label': instance.dateLabel,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'amount': instance.amount.toJson(),
      'money_back': instance.moneyBack,
      'description': instance.description,
    };

_RetryResult _$RetryResultFromJson(Map<String, dynamic> json) => _RetryResult(
  paid: PaymentRow.fromJson(json['paid'] as Map<String, dynamic>),
  message: json['message'] as String,
);

Map<String, dynamic> _$RetryResultToJson(_RetryResult instance) =>
    <String, dynamic>{
      'paid': instance.paid.toJson(),
      'message': instance.message,
    };
