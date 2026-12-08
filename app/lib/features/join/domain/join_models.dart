import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/money.dart';

part 'join_models.freezed.dart';
part 'join_models.g.dart';

@freezed
abstract class Plan with _$Plan {
  const factory Plan({
    required String id,
    required String name,
    required Money price,
    required String priceLabel,
    required String tagline,
    required List<String> features,
    @Default(<String>[]) List<String> excluded,
    required bool allGyms,
    required bool joinableInApp,
  }) = _Plan;

  factory Plan.fromJson(Map<String, dynamic> json) => _$PlanFromJson(json);
}

/// What the member has entered so far in the join flow. Kept in memory only.
@freezed
abstract class JoinDraft with _$JoinDraft {
  const factory JoinDraft({
    @Default('wigan') String gymId,
    @Default('Wigan') String gymTown,
    Plan? plan,
    @Default('') String fullName,
    @Default('') String email,
    @Default('') String mobile,
    DateTime? dateOfBirth,
    @Default(true) bool marketingOptIn,

    /// Field errors sent back by the server, shown on About you.
    @Default(<String, String>{}) Map<String, String> fieldErrors,
  }) = _JoinDraft;
}

/// The member's first receipt, shown on JoinDone.
@freezed
abstract class JoinResult with _$JoinResult {
  const factory JoinResult({
    required String memberNumber,
    required String planName,
    required String homeGym,
    required Money paidToday,
    required Money nextPayment,
    required DateTime nextPaymentDate,
    required String nextPaymentLabel,
  }) = _JoinResult;

  factory JoinResult.fromJson(Map<String, dynamic> json) =>
      _$JoinResultFromJson(json);
}

enum PayMethod {
  applePay('apple_pay'),
  googlePay('google_pay'),
  card('card'),
  directDebit('direct_debit');

  const PayMethod(this.wire);
  final String wire;
}
