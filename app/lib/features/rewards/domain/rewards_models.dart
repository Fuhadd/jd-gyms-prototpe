// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/money.dart';

part 'rewards_models.freezed.dart';
part 'rewards_models.g.dart';

/// `RewardsOut` from the API.
@freezed
abstract class RewardsData with _$RewardsData {
  const factory RewardsData({
    required Money balance,
    required String blurb,
    required Tier tier,
    required LinkedAccount link,
    required List<EarnTask> earnTasks,
  }) = _RewardsData;

  factory RewardsData.fromJson(Map<String, dynamic> json) =>
      _$RewardsDataFromJson(json);
}

/// `Tier` from the API.
@freezed
abstract class Tier with _$Tier {
  const factory Tier({
    required String name,
    required String colour,
    required int year,
    required double progress,
    required String progressLabel,
  }) = _Tier;

  factory Tier.fromJson(Map<String, dynamic> json) => _$TierFromJson(json);
}

/// `LinkedAccount` from the API.
@freezed
abstract class LinkedAccount with _$LinkedAccount {
  const factory LinkedAccount({
    required bool linked,
    String? email,
    String? detail,
  }) = _LinkedAccount;

  factory LinkedAccount.fromJson(Map<String, dynamic> json) =>
      _$LinkedAccountFromJson(json);
}

/// `EarnTask` from the API.
@freezed
abstract class EarnTask with _$EarnTask {
  const factory EarnTask({
    required String id,
    required String title,
    double? progress,
    String? subtitle,
    required Money reward,
    String? route,
  }) = _EarnTask;

  factory EarnTask.fromJson(Map<String, dynamic> json) =>
      _$EarnTaskFromJson(json);
}

/// `CashTx` from the API.
@freezed
abstract class CashTx with _$CashTx {
  const factory CashTx({
    required int id,
    required DateTime createdAt,
    required String dateLabel,
    required String description,
    required Money amount,
    required String source,
  }) = _CashTx;

  factory CashTx.fromJson(Map<String, dynamic> json) => _$CashTxFromJson(json);
}

/// `LinkStatusOut` from the API.
@freezed
abstract class LinkStatus with _$LinkStatus {
  const factory LinkStatus({required Tier tier, required LinkedAccount link}) =
      _LinkStatus;

  factory LinkStatus.fromJson(Map<String, dynamic> json) =>
      _$LinkStatusFromJson(json);
}

/// `OfferSummary` from the API.
@freezed
abstract class OfferSummary with _$OfferSummary {
  const factory OfferSummary({
    required String id,
    required String headline,
    required String title,
    required String kind,
    required bool featured,
  }) = _OfferSummary;

  factory OfferSummary.fromJson(Map<String, dynamic> json) =>
      _$OfferSummaryFromJson(json);
}

/// `OfferDetail` from the API.
@freezed
abstract class OfferDetail with _$OfferDetail {
  const factory OfferDetail({
    required String id,
    required String headline,
    required String title,
    required String kind,
    required bool featured,
    required String subtitle,
    required String sourceLine,
    String? code,
    required List<String> terms,
    DateTime? endsOn,
    String? endsLabel,
    String? shopUrl,
  }) = _OfferDetail;

  factory OfferDetail.fromJson(Map<String, dynamic> json) =>
      _$OfferDetailFromJson(json);
}

/// `ReferralsOut` from the API.
@freezed
abstract class Referrals with _$Referrals {
  const factory Referrals({
    required String code,
    required String headline,
    required String blurb,
    required String shareText,
    required String shareUrl,
    required Money earned,
    required List<Friend> friends,
  }) = _Referrals;

  factory Referrals.fromJson(Map<String, dynamic> json) =>
      _$ReferralsFromJson(json);
}

/// `Friend` from the API.
@freezed
abstract class Friend with _$Friend {
  const factory Friend({
    required String name,
    required String initials,
    required String status,
    required String detail,
    required Money reward,
  }) = _Friend;

  factory Friend.fromJson(Map<String, dynamic> json) => _$FriendFromJson(json);
}

/// `ShareOut` from the API.
@freezed
abstract class ShareInfo with _$ShareInfo {
  const factory ShareInfo({
    required String shareText,
    required String shareUrl,
  }) = _ShareInfo;

  factory ShareInfo.fromJson(Map<String, dynamic> json) =>
      _$ShareInfoFromJson(json);
}
