// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rewards_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RewardsData _$RewardsDataFromJson(Map<String, dynamic> json) => _RewardsData(
  balance: Money.fromJson(json['balance'] as Map<String, dynamic>),
  blurb: json['blurb'] as String,
  tier: Tier.fromJson(json['tier'] as Map<String, dynamic>),
  link: LinkedAccount.fromJson(json['link'] as Map<String, dynamic>),
  earnTasks: (json['earn_tasks'] as List<dynamic>)
      .map((e) => EarnTask.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RewardsDataToJson(_RewardsData instance) =>
    <String, dynamic>{
      'balance': instance.balance.toJson(),
      'blurb': instance.blurb,
      'tier': instance.tier.toJson(),
      'link': instance.link.toJson(),
      'earn_tasks': instance.earnTasks.map((e) => e.toJson()).toList(),
    };

_Tier _$TierFromJson(Map<String, dynamic> json) => _Tier(
  name: json['name'] as String,
  colour: json['colour'] as String,
  year: (json['year'] as num).toInt(),
  progress: (json['progress'] as num).toDouble(),
  progressLabel: json['progress_label'] as String,
);

Map<String, dynamic> _$TierToJson(_Tier instance) => <String, dynamic>{
  'name': instance.name,
  'colour': instance.colour,
  'year': instance.year,
  'progress': instance.progress,
  'progress_label': instance.progressLabel,
};

_LinkedAccount _$LinkedAccountFromJson(Map<String, dynamic> json) =>
    _LinkedAccount(
      linked: json['linked'] as bool,
      email: json['email'] as String?,
      detail: json['detail'] as String?,
    );

Map<String, dynamic> _$LinkedAccountToJson(_LinkedAccount instance) =>
    <String, dynamic>{
      'linked': instance.linked,
      'email': instance.email,
      'detail': instance.detail,
    };

_EarnTask _$EarnTaskFromJson(Map<String, dynamic> json) => _EarnTask(
  id: json['id'] as String,
  title: json['title'] as String,
  progress: (json['progress'] as num?)?.toDouble(),
  subtitle: json['subtitle'] as String?,
  reward: Money.fromJson(json['reward'] as Map<String, dynamic>),
  route: json['route'] as String?,
);

Map<String, dynamic> _$EarnTaskToJson(_EarnTask instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'progress': instance.progress,
  'subtitle': instance.subtitle,
  'reward': instance.reward.toJson(),
  'route': instance.route,
};

_CashTx _$CashTxFromJson(Map<String, dynamic> json) => _CashTx(
  id: (json['id'] as num).toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
  dateLabel: json['date_label'] as String,
  description: json['description'] as String,
  amount: Money.fromJson(json['amount'] as Map<String, dynamic>),
  source: json['source'] as String,
);

Map<String, dynamic> _$CashTxToJson(_CashTx instance) => <String, dynamic>{
  'id': instance.id,
  'created_at': instance.createdAt.toIso8601String(),
  'date_label': instance.dateLabel,
  'description': instance.description,
  'amount': instance.amount.toJson(),
  'source': instance.source,
};

_LinkStatus _$LinkStatusFromJson(Map<String, dynamic> json) => _LinkStatus(
  tier: Tier.fromJson(json['tier'] as Map<String, dynamic>),
  link: LinkedAccount.fromJson(json['link'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LinkStatusToJson(_LinkStatus instance) =>
    <String, dynamic>{
      'tier': instance.tier.toJson(),
      'link': instance.link.toJson(),
    };

_OfferSummary _$OfferSummaryFromJson(Map<String, dynamic> json) =>
    _OfferSummary(
      id: json['id'] as String,
      headline: json['headline'] as String,
      title: json['title'] as String,
      kind: json['kind'] as String,
      featured: json['featured'] as bool,
    );

Map<String, dynamic> _$OfferSummaryToJson(_OfferSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'headline': instance.headline,
      'title': instance.title,
      'kind': instance.kind,
      'featured': instance.featured,
    };

_OfferDetail _$OfferDetailFromJson(Map<String, dynamic> json) => _OfferDetail(
  id: json['id'] as String,
  headline: json['headline'] as String,
  title: json['title'] as String,
  kind: json['kind'] as String,
  featured: json['featured'] as bool,
  subtitle: json['subtitle'] as String,
  sourceLine: json['source_line'] as String,
  code: json['code'] as String?,
  terms: (json['terms'] as List<dynamic>).map((e) => e as String).toList(),
  endsOn: json['ends_on'] == null
      ? null
      : DateTime.parse(json['ends_on'] as String),
  endsLabel: json['ends_label'] as String?,
  shopUrl: json['shop_url'] as String?,
);

Map<String, dynamic> _$OfferDetailToJson(_OfferDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'headline': instance.headline,
      'title': instance.title,
      'kind': instance.kind,
      'featured': instance.featured,
      'subtitle': instance.subtitle,
      'source_line': instance.sourceLine,
      'code': instance.code,
      'terms': instance.terms,
      'ends_on': instance.endsOn?.toIso8601String(),
      'ends_label': instance.endsLabel,
      'shop_url': instance.shopUrl,
    };

_Referrals _$ReferralsFromJson(Map<String, dynamic> json) => _Referrals(
  code: json['code'] as String,
  headline: json['headline'] as String,
  blurb: json['blurb'] as String,
  shareText: json['share_text'] as String,
  shareUrl: json['share_url'] as String,
  earned: Money.fromJson(json['earned'] as Map<String, dynamic>),
  friends: (json['friends'] as List<dynamic>)
      .map((e) => Friend.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ReferralsToJson(_Referrals instance) =>
    <String, dynamic>{
      'code': instance.code,
      'headline': instance.headline,
      'blurb': instance.blurb,
      'share_text': instance.shareText,
      'share_url': instance.shareUrl,
      'earned': instance.earned.toJson(),
      'friends': instance.friends.map((e) => e.toJson()).toList(),
    };

_Friend _$FriendFromJson(Map<String, dynamic> json) => _Friend(
  name: json['name'] as String,
  initials: json['initials'] as String,
  status: json['status'] as String,
  detail: json['detail'] as String,
  reward: Money.fromJson(json['reward'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FriendToJson(_Friend instance) => <String, dynamic>{
  'name': instance.name,
  'initials': instance.initials,
  'status': instance.status,
  'detail': instance.detail,
  'reward': instance.reward.toJson(),
};

_ShareInfo _$ShareInfoFromJson(Map<String, dynamic> json) => _ShareInfo(
  shareText: json['share_text'] as String,
  shareUrl: json['share_url'] as String,
);

Map<String, dynamic> _$ShareInfoToJson(_ShareInfo instance) =>
    <String, dynamic>{
      'share_text': instance.shareText,
      'share_url': instance.shareUrl,
    };
