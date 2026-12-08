// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rewards_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RewardsData {

 Money get balance; String get blurb; Tier get tier; LinkedAccount get link; List<EarnTask> get earnTasks;
/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardsDataCopyWith<RewardsData> get copyWith => _$RewardsDataCopyWithImpl<RewardsData>(this as RewardsData, _$identity);

  /// Serializes this RewardsData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsData&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.blurb, blurb) || other.blurb == blurb)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.link, link) || other.link == link)&&const DeepCollectionEquality().equals(other.earnTasks, earnTasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,balance,blurb,tier,link,const DeepCollectionEquality().hash(earnTasks));

@override
String toString() {
  return 'RewardsData(balance: $balance, blurb: $blurb, tier: $tier, link: $link, earnTasks: $earnTasks)';
}


}

/// @nodoc
abstract mixin class $RewardsDataCopyWith<$Res>  {
  factory $RewardsDataCopyWith(RewardsData value, $Res Function(RewardsData) _then) = _$RewardsDataCopyWithImpl;
@useResult
$Res call({
 Money balance, String blurb, Tier tier, LinkedAccount link, List<EarnTask> earnTasks
});


$MoneyCopyWith<$Res> get balance;$TierCopyWith<$Res> get tier;$LinkedAccountCopyWith<$Res> get link;

}
/// @nodoc
class _$RewardsDataCopyWithImpl<$Res>
    implements $RewardsDataCopyWith<$Res> {
  _$RewardsDataCopyWithImpl(this._self, this._then);

  final RewardsData _self;
  final $Res Function(RewardsData) _then;

/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? balance = null,Object? blurb = null,Object? tier = null,Object? link = null,Object? earnTasks = null,}) {
  return _then(_self.copyWith(
balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as Money,blurb: null == blurb ? _self.blurb : blurb // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as Tier,link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as LinkedAccount,earnTasks: null == earnTasks ? _self.earnTasks : earnTasks // ignore: cast_nullable_to_non_nullable
as List<EarnTask>,
  ));
}
/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get balance {
  
  return $MoneyCopyWith<$Res>(_self.balance, (value) {
    return _then(_self.copyWith(balance: value));
  });
}/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TierCopyWith<$Res> get tier {
  
  return $TierCopyWith<$Res>(_self.tier, (value) {
    return _then(_self.copyWith(tier: value));
  });
}/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkedAccountCopyWith<$Res> get link {
  
  return $LinkedAccountCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _RewardsData implements RewardsData {
  const _RewardsData({required this.balance, required this.blurb, required this.tier, required this.link, required final  List<EarnTask> earnTasks}): _earnTasks = earnTasks;
  factory _RewardsData.fromJson(Map<String, dynamic> json) => _$RewardsDataFromJson(json);

@override final  Money balance;
@override final  String blurb;
@override final  Tier tier;
@override final  LinkedAccount link;
 final  List<EarnTask> _earnTasks;
@override List<EarnTask> get earnTasks {
  if (_earnTasks is EqualUnmodifiableListView) return _earnTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_earnTasks);
}


/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardsDataCopyWith<_RewardsData> get copyWith => __$RewardsDataCopyWithImpl<_RewardsData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardsDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardsData&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.blurb, blurb) || other.blurb == blurb)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.link, link) || other.link == link)&&const DeepCollectionEquality().equals(other._earnTasks, _earnTasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,balance,blurb,tier,link,const DeepCollectionEquality().hash(_earnTasks));

@override
String toString() {
  return 'RewardsData(balance: $balance, blurb: $blurb, tier: $tier, link: $link, earnTasks: $earnTasks)';
}


}

/// @nodoc
abstract mixin class _$RewardsDataCopyWith<$Res> implements $RewardsDataCopyWith<$Res> {
  factory _$RewardsDataCopyWith(_RewardsData value, $Res Function(_RewardsData) _then) = __$RewardsDataCopyWithImpl;
@override @useResult
$Res call({
 Money balance, String blurb, Tier tier, LinkedAccount link, List<EarnTask> earnTasks
});


@override $MoneyCopyWith<$Res> get balance;@override $TierCopyWith<$Res> get tier;@override $LinkedAccountCopyWith<$Res> get link;

}
/// @nodoc
class __$RewardsDataCopyWithImpl<$Res>
    implements _$RewardsDataCopyWith<$Res> {
  __$RewardsDataCopyWithImpl(this._self, this._then);

  final _RewardsData _self;
  final $Res Function(_RewardsData) _then;

/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? balance = null,Object? blurb = null,Object? tier = null,Object? link = null,Object? earnTasks = null,}) {
  return _then(_RewardsData(
balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as Money,blurb: null == blurb ? _self.blurb : blurb // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as Tier,link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as LinkedAccount,earnTasks: null == earnTasks ? _self._earnTasks : earnTasks // ignore: cast_nullable_to_non_nullable
as List<EarnTask>,
  ));
}

/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get balance {
  
  return $MoneyCopyWith<$Res>(_self.balance, (value) {
    return _then(_self.copyWith(balance: value));
  });
}/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TierCopyWith<$Res> get tier {
  
  return $TierCopyWith<$Res>(_self.tier, (value) {
    return _then(_self.copyWith(tier: value));
  });
}/// Create a copy of RewardsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkedAccountCopyWith<$Res> get link {
  
  return $LinkedAccountCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}


/// @nodoc
mixin _$Tier {

 String get name; String get colour; int get year; double get progress; String get progressLabel;
/// Create a copy of Tier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TierCopyWith<Tier> get copyWith => _$TierCopyWithImpl<Tier>(this as Tier, _$identity);

  /// Serializes this Tier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tier&&(identical(other.name, name) || other.name == name)&&(identical(other.colour, colour) || other.colour == colour)&&(identical(other.year, year) || other.year == year)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.progressLabel, progressLabel) || other.progressLabel == progressLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,colour,year,progress,progressLabel);

@override
String toString() {
  return 'Tier(name: $name, colour: $colour, year: $year, progress: $progress, progressLabel: $progressLabel)';
}


}

/// @nodoc
abstract mixin class $TierCopyWith<$Res>  {
  factory $TierCopyWith(Tier value, $Res Function(Tier) _then) = _$TierCopyWithImpl;
@useResult
$Res call({
 String name, String colour, int year, double progress, String progressLabel
});




}
/// @nodoc
class _$TierCopyWithImpl<$Res>
    implements $TierCopyWith<$Res> {
  _$TierCopyWithImpl(this._self, this._then);

  final Tier _self;
  final $Res Function(Tier) _then;

/// Create a copy of Tier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? colour = null,Object? year = null,Object? progress = null,Object? progressLabel = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colour: null == colour ? _self.colour : colour // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,progressLabel: null == progressLabel ? _self.progressLabel : progressLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Tier implements Tier {
  const _Tier({required this.name, required this.colour, required this.year, required this.progress, required this.progressLabel});
  factory _Tier.fromJson(Map<String, dynamic> json) => _$TierFromJson(json);

@override final  String name;
@override final  String colour;
@override final  int year;
@override final  double progress;
@override final  String progressLabel;

/// Create a copy of Tier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TierCopyWith<_Tier> get copyWith => __$TierCopyWithImpl<_Tier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TierToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tier&&(identical(other.name, name) || other.name == name)&&(identical(other.colour, colour) || other.colour == colour)&&(identical(other.year, year) || other.year == year)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.progressLabel, progressLabel) || other.progressLabel == progressLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,colour,year,progress,progressLabel);

@override
String toString() {
  return 'Tier(name: $name, colour: $colour, year: $year, progress: $progress, progressLabel: $progressLabel)';
}


}

/// @nodoc
abstract mixin class _$TierCopyWith<$Res> implements $TierCopyWith<$Res> {
  factory _$TierCopyWith(_Tier value, $Res Function(_Tier) _then) = __$TierCopyWithImpl;
@override @useResult
$Res call({
 String name, String colour, int year, double progress, String progressLabel
});




}
/// @nodoc
class __$TierCopyWithImpl<$Res>
    implements _$TierCopyWith<$Res> {
  __$TierCopyWithImpl(this._self, this._then);

  final _Tier _self;
  final $Res Function(_Tier) _then;

/// Create a copy of Tier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? colour = null,Object? year = null,Object? progress = null,Object? progressLabel = null,}) {
  return _then(_Tier(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colour: null == colour ? _self.colour : colour // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,progressLabel: null == progressLabel ? _self.progressLabel : progressLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LinkedAccount {

 bool get linked; String? get email; String? get detail;
/// Create a copy of LinkedAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkedAccountCopyWith<LinkedAccount> get copyWith => _$LinkedAccountCopyWithImpl<LinkedAccount>(this as LinkedAccount, _$identity);

  /// Serializes this LinkedAccount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkedAccount&&(identical(other.linked, linked) || other.linked == linked)&&(identical(other.email, email) || other.email == email)&&(identical(other.detail, detail) || other.detail == detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,linked,email,detail);

@override
String toString() {
  return 'LinkedAccount(linked: $linked, email: $email, detail: $detail)';
}


}

/// @nodoc
abstract mixin class $LinkedAccountCopyWith<$Res>  {
  factory $LinkedAccountCopyWith(LinkedAccount value, $Res Function(LinkedAccount) _then) = _$LinkedAccountCopyWithImpl;
@useResult
$Res call({
 bool linked, String? email, String? detail
});




}
/// @nodoc
class _$LinkedAccountCopyWithImpl<$Res>
    implements $LinkedAccountCopyWith<$Res> {
  _$LinkedAccountCopyWithImpl(this._self, this._then);

  final LinkedAccount _self;
  final $Res Function(LinkedAccount) _then;

/// Create a copy of LinkedAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? linked = null,Object? email = freezed,Object? detail = freezed,}) {
  return _then(_self.copyWith(
linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as bool,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _LinkedAccount implements LinkedAccount {
  const _LinkedAccount({required this.linked, this.email, this.detail});
  factory _LinkedAccount.fromJson(Map<String, dynamic> json) => _$LinkedAccountFromJson(json);

@override final  bool linked;
@override final  String? email;
@override final  String? detail;

/// Create a copy of LinkedAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkedAccountCopyWith<_LinkedAccount> get copyWith => __$LinkedAccountCopyWithImpl<_LinkedAccount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LinkedAccountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkedAccount&&(identical(other.linked, linked) || other.linked == linked)&&(identical(other.email, email) || other.email == email)&&(identical(other.detail, detail) || other.detail == detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,linked,email,detail);

@override
String toString() {
  return 'LinkedAccount(linked: $linked, email: $email, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$LinkedAccountCopyWith<$Res> implements $LinkedAccountCopyWith<$Res> {
  factory _$LinkedAccountCopyWith(_LinkedAccount value, $Res Function(_LinkedAccount) _then) = __$LinkedAccountCopyWithImpl;
@override @useResult
$Res call({
 bool linked, String? email, String? detail
});




}
/// @nodoc
class __$LinkedAccountCopyWithImpl<$Res>
    implements _$LinkedAccountCopyWith<$Res> {
  __$LinkedAccountCopyWithImpl(this._self, this._then);

  final _LinkedAccount _self;
  final $Res Function(_LinkedAccount) _then;

/// Create a copy of LinkedAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? linked = null,Object? email = freezed,Object? detail = freezed,}) {
  return _then(_LinkedAccount(
linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as bool,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EarnTask {

 String get id; String get title; double? get progress; String? get subtitle; Money get reward; String? get route;
/// Create a copy of EarnTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EarnTaskCopyWith<EarnTask> get copyWith => _$EarnTaskCopyWithImpl<EarnTask>(this as EarnTask, _$identity);

  /// Serializes this EarnTask to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EarnTask&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.reward, reward) || other.reward == reward)&&(identical(other.route, route) || other.route == route));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,progress,subtitle,reward,route);

@override
String toString() {
  return 'EarnTask(id: $id, title: $title, progress: $progress, subtitle: $subtitle, reward: $reward, route: $route)';
}


}

/// @nodoc
abstract mixin class $EarnTaskCopyWith<$Res>  {
  factory $EarnTaskCopyWith(EarnTask value, $Res Function(EarnTask) _then) = _$EarnTaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, double? progress, String? subtitle, Money reward, String? route
});


$MoneyCopyWith<$Res> get reward;

}
/// @nodoc
class _$EarnTaskCopyWithImpl<$Res>
    implements $EarnTaskCopyWith<$Res> {
  _$EarnTaskCopyWithImpl(this._self, this._then);

  final EarnTask _self;
  final $Res Function(EarnTask) _then;

/// Create a copy of EarnTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? progress = freezed,Object? subtitle = freezed,Object? reward = null,Object? route = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,reward: null == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as Money,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of EarnTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get reward {
  
  return $MoneyCopyWith<$Res>(_self.reward, (value) {
    return _then(_self.copyWith(reward: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _EarnTask implements EarnTask {
  const _EarnTask({required this.id, required this.title, this.progress, this.subtitle, required this.reward, this.route});
  factory _EarnTask.fromJson(Map<String, dynamic> json) => _$EarnTaskFromJson(json);

@override final  String id;
@override final  String title;
@override final  double? progress;
@override final  String? subtitle;
@override final  Money reward;
@override final  String? route;

/// Create a copy of EarnTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EarnTaskCopyWith<_EarnTask> get copyWith => __$EarnTaskCopyWithImpl<_EarnTask>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EarnTaskToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EarnTask&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.reward, reward) || other.reward == reward)&&(identical(other.route, route) || other.route == route));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,progress,subtitle,reward,route);

@override
String toString() {
  return 'EarnTask(id: $id, title: $title, progress: $progress, subtitle: $subtitle, reward: $reward, route: $route)';
}


}

/// @nodoc
abstract mixin class _$EarnTaskCopyWith<$Res> implements $EarnTaskCopyWith<$Res> {
  factory _$EarnTaskCopyWith(_EarnTask value, $Res Function(_EarnTask) _then) = __$EarnTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, double? progress, String? subtitle, Money reward, String? route
});


@override $MoneyCopyWith<$Res> get reward;

}
/// @nodoc
class __$EarnTaskCopyWithImpl<$Res>
    implements _$EarnTaskCopyWith<$Res> {
  __$EarnTaskCopyWithImpl(this._self, this._then);

  final _EarnTask _self;
  final $Res Function(_EarnTask) _then;

/// Create a copy of EarnTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? progress = freezed,Object? subtitle = freezed,Object? reward = null,Object? route = freezed,}) {
  return _then(_EarnTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,reward: null == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as Money,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of EarnTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get reward {
  
  return $MoneyCopyWith<$Res>(_self.reward, (value) {
    return _then(_self.copyWith(reward: value));
  });
}
}


/// @nodoc
mixin _$CashTx {

 int get id; DateTime get createdAt; String get dateLabel; String get description; Money get amount; String get source;
/// Create a copy of CashTx
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CashTxCopyWith<CashTx> get copyWith => _$CashTxCopyWithImpl<CashTx>(this as CashTx, _$identity);

  /// Serializes this CashTx to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CashTx&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,dateLabel,description,amount,source);

@override
String toString() {
  return 'CashTx(id: $id, createdAt: $createdAt, dateLabel: $dateLabel, description: $description, amount: $amount, source: $source)';
}


}

/// @nodoc
abstract mixin class $CashTxCopyWith<$Res>  {
  factory $CashTxCopyWith(CashTx value, $Res Function(CashTx) _then) = _$CashTxCopyWithImpl;
@useResult
$Res call({
 int id, DateTime createdAt, String dateLabel, String description, Money amount, String source
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$CashTxCopyWithImpl<$Res>
    implements $CashTxCopyWith<$Res> {
  _$CashTxCopyWithImpl(this._self, this._then);

  final CashTx _self;
  final $Res Function(CashTx) _then;

/// Create a copy of CashTx
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? dateLabel = null,Object? description = null,Object? amount = null,Object? source = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of CashTx
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _CashTx implements CashTx {
  const _CashTx({required this.id, required this.createdAt, required this.dateLabel, required this.description, required this.amount, required this.source});
  factory _CashTx.fromJson(Map<String, dynamic> json) => _$CashTxFromJson(json);

@override final  int id;
@override final  DateTime createdAt;
@override final  String dateLabel;
@override final  String description;
@override final  Money amount;
@override final  String source;

/// Create a copy of CashTx
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CashTxCopyWith<_CashTx> get copyWith => __$CashTxCopyWithImpl<_CashTx>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CashTxToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CashTx&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,dateLabel,description,amount,source);

@override
String toString() {
  return 'CashTx(id: $id, createdAt: $createdAt, dateLabel: $dateLabel, description: $description, amount: $amount, source: $source)';
}


}

/// @nodoc
abstract mixin class _$CashTxCopyWith<$Res> implements $CashTxCopyWith<$Res> {
  factory _$CashTxCopyWith(_CashTx value, $Res Function(_CashTx) _then) = __$CashTxCopyWithImpl;
@override @useResult
$Res call({
 int id, DateTime createdAt, String dateLabel, String description, Money amount, String source
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$CashTxCopyWithImpl<$Res>
    implements _$CashTxCopyWith<$Res> {
  __$CashTxCopyWithImpl(this._self, this._then);

  final _CashTx _self;
  final $Res Function(_CashTx) _then;

/// Create a copy of CashTx
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? dateLabel = null,Object? description = null,Object? amount = null,Object? source = null,}) {
  return _then(_CashTx(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CashTx
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// @nodoc
mixin _$LinkStatus {

 Tier get tier; LinkedAccount get link;
/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkStatusCopyWith<LinkStatus> get copyWith => _$LinkStatusCopyWithImpl<LinkStatus>(this as LinkStatus, _$identity);

  /// Serializes this LinkStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkStatus&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tier,link);

@override
String toString() {
  return 'LinkStatus(tier: $tier, link: $link)';
}


}

/// @nodoc
abstract mixin class $LinkStatusCopyWith<$Res>  {
  factory $LinkStatusCopyWith(LinkStatus value, $Res Function(LinkStatus) _then) = _$LinkStatusCopyWithImpl;
@useResult
$Res call({
 Tier tier, LinkedAccount link
});


$TierCopyWith<$Res> get tier;$LinkedAccountCopyWith<$Res> get link;

}
/// @nodoc
class _$LinkStatusCopyWithImpl<$Res>
    implements $LinkStatusCopyWith<$Res> {
  _$LinkStatusCopyWithImpl(this._self, this._then);

  final LinkStatus _self;
  final $Res Function(LinkStatus) _then;

/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tier = null,Object? link = null,}) {
  return _then(_self.copyWith(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as Tier,link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as LinkedAccount,
  ));
}
/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TierCopyWith<$Res> get tier {
  
  return $TierCopyWith<$Res>(_self.tier, (value) {
    return _then(_self.copyWith(tier: value));
  });
}/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkedAccountCopyWith<$Res> get link {
  
  return $LinkedAccountCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _LinkStatus implements LinkStatus {
  const _LinkStatus({required this.tier, required this.link});
  factory _LinkStatus.fromJson(Map<String, dynamic> json) => _$LinkStatusFromJson(json);

@override final  Tier tier;
@override final  LinkedAccount link;

/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkStatusCopyWith<_LinkStatus> get copyWith => __$LinkStatusCopyWithImpl<_LinkStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LinkStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkStatus&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tier,link);

@override
String toString() {
  return 'LinkStatus(tier: $tier, link: $link)';
}


}

/// @nodoc
abstract mixin class _$LinkStatusCopyWith<$Res> implements $LinkStatusCopyWith<$Res> {
  factory _$LinkStatusCopyWith(_LinkStatus value, $Res Function(_LinkStatus) _then) = __$LinkStatusCopyWithImpl;
@override @useResult
$Res call({
 Tier tier, LinkedAccount link
});


@override $TierCopyWith<$Res> get tier;@override $LinkedAccountCopyWith<$Res> get link;

}
/// @nodoc
class __$LinkStatusCopyWithImpl<$Res>
    implements _$LinkStatusCopyWith<$Res> {
  __$LinkStatusCopyWithImpl(this._self, this._then);

  final _LinkStatus _self;
  final $Res Function(_LinkStatus) _then;

/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tier = null,Object? link = null,}) {
  return _then(_LinkStatus(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as Tier,link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as LinkedAccount,
  ));
}

/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TierCopyWith<$Res> get tier {
  
  return $TierCopyWith<$Res>(_self.tier, (value) {
    return _then(_self.copyWith(tier: value));
  });
}/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkedAccountCopyWith<$Res> get link {
  
  return $LinkedAccountCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}


/// @nodoc
mixin _$OfferSummary {

 String get id; String get headline; String get title; String get kind; bool get featured;
/// Create a copy of OfferSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferSummaryCopyWith<OfferSummary> get copyWith => _$OfferSummaryCopyWithImpl<OfferSummary>(this as OfferSummary, _$identity);

  /// Serializes this OfferSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.title, title) || other.title == title)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.featured, featured) || other.featured == featured));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,headline,title,kind,featured);

@override
String toString() {
  return 'OfferSummary(id: $id, headline: $headline, title: $title, kind: $kind, featured: $featured)';
}


}

/// @nodoc
abstract mixin class $OfferSummaryCopyWith<$Res>  {
  factory $OfferSummaryCopyWith(OfferSummary value, $Res Function(OfferSummary) _then) = _$OfferSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String headline, String title, String kind, bool featured
});




}
/// @nodoc
class _$OfferSummaryCopyWithImpl<$Res>
    implements $OfferSummaryCopyWith<$Res> {
  _$OfferSummaryCopyWithImpl(this._self, this._then);

  final OfferSummary _self;
  final $Res Function(OfferSummary) _then;

/// Create a copy of OfferSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? headline = null,Object? title = null,Object? kind = null,Object? featured = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _OfferSummary implements OfferSummary {
  const _OfferSummary({required this.id, required this.headline, required this.title, required this.kind, required this.featured});
  factory _OfferSummary.fromJson(Map<String, dynamic> json) => _$OfferSummaryFromJson(json);

@override final  String id;
@override final  String headline;
@override final  String title;
@override final  String kind;
@override final  bool featured;

/// Create a copy of OfferSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferSummaryCopyWith<_OfferSummary> get copyWith => __$OfferSummaryCopyWithImpl<_OfferSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.title, title) || other.title == title)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.featured, featured) || other.featured == featured));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,headline,title,kind,featured);

@override
String toString() {
  return 'OfferSummary(id: $id, headline: $headline, title: $title, kind: $kind, featured: $featured)';
}


}

/// @nodoc
abstract mixin class _$OfferSummaryCopyWith<$Res> implements $OfferSummaryCopyWith<$Res> {
  factory _$OfferSummaryCopyWith(_OfferSummary value, $Res Function(_OfferSummary) _then) = __$OfferSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String headline, String title, String kind, bool featured
});




}
/// @nodoc
class __$OfferSummaryCopyWithImpl<$Res>
    implements _$OfferSummaryCopyWith<$Res> {
  __$OfferSummaryCopyWithImpl(this._self, this._then);

  final _OfferSummary _self;
  final $Res Function(_OfferSummary) _then;

/// Create a copy of OfferSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? headline = null,Object? title = null,Object? kind = null,Object? featured = null,}) {
  return _then(_OfferSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$OfferDetail {

 String get id; String get headline; String get title; String get kind; bool get featured; String get subtitle; String get sourceLine; String? get code; List<String> get terms; DateTime? get endsOn; String? get endsLabel; String? get shopUrl;
/// Create a copy of OfferDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferDetailCopyWith<OfferDetail> get copyWith => _$OfferDetailCopyWithImpl<OfferDetail>(this as OfferDetail, _$identity);

  /// Serializes this OfferDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.title, title) || other.title == title)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.featured, featured) || other.featured == featured)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.sourceLine, sourceLine) || other.sourceLine == sourceLine)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.terms, terms)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.endsLabel, endsLabel) || other.endsLabel == endsLabel)&&(identical(other.shopUrl, shopUrl) || other.shopUrl == shopUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,headline,title,kind,featured,subtitle,sourceLine,code,const DeepCollectionEquality().hash(terms),endsOn,endsLabel,shopUrl);

@override
String toString() {
  return 'OfferDetail(id: $id, headline: $headline, title: $title, kind: $kind, featured: $featured, subtitle: $subtitle, sourceLine: $sourceLine, code: $code, terms: $terms, endsOn: $endsOn, endsLabel: $endsLabel, shopUrl: $shopUrl)';
}


}

/// @nodoc
abstract mixin class $OfferDetailCopyWith<$Res>  {
  factory $OfferDetailCopyWith(OfferDetail value, $Res Function(OfferDetail) _then) = _$OfferDetailCopyWithImpl;
@useResult
$Res call({
 String id, String headline, String title, String kind, bool featured, String subtitle, String sourceLine, String? code, List<String> terms, DateTime? endsOn, String? endsLabel, String? shopUrl
});




}
/// @nodoc
class _$OfferDetailCopyWithImpl<$Res>
    implements $OfferDetailCopyWith<$Res> {
  _$OfferDetailCopyWithImpl(this._self, this._then);

  final OfferDetail _self;
  final $Res Function(OfferDetail) _then;

/// Create a copy of OfferDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? headline = null,Object? title = null,Object? kind = null,Object? featured = null,Object? subtitle = null,Object? sourceLine = null,Object? code = freezed,Object? terms = null,Object? endsOn = freezed,Object? endsLabel = freezed,Object? shopUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,sourceLine: null == sourceLine ? _self.sourceLine : sourceLine // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as List<String>,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime?,endsLabel: freezed == endsLabel ? _self.endsLabel : endsLabel // ignore: cast_nullable_to_non_nullable
as String?,shopUrl: freezed == shopUrl ? _self.shopUrl : shopUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _OfferDetail implements OfferDetail {
  const _OfferDetail({required this.id, required this.headline, required this.title, required this.kind, required this.featured, required this.subtitle, required this.sourceLine, this.code, required final  List<String> terms, this.endsOn, this.endsLabel, this.shopUrl}): _terms = terms;
  factory _OfferDetail.fromJson(Map<String, dynamic> json) => _$OfferDetailFromJson(json);

@override final  String id;
@override final  String headline;
@override final  String title;
@override final  String kind;
@override final  bool featured;
@override final  String subtitle;
@override final  String sourceLine;
@override final  String? code;
 final  List<String> _terms;
@override List<String> get terms {
  if (_terms is EqualUnmodifiableListView) return _terms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_terms);
}

@override final  DateTime? endsOn;
@override final  String? endsLabel;
@override final  String? shopUrl;

/// Create a copy of OfferDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferDetailCopyWith<_OfferDetail> get copyWith => __$OfferDetailCopyWithImpl<_OfferDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.title, title) || other.title == title)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.featured, featured) || other.featured == featured)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.sourceLine, sourceLine) || other.sourceLine == sourceLine)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other._terms, _terms)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.endsLabel, endsLabel) || other.endsLabel == endsLabel)&&(identical(other.shopUrl, shopUrl) || other.shopUrl == shopUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,headline,title,kind,featured,subtitle,sourceLine,code,const DeepCollectionEquality().hash(_terms),endsOn,endsLabel,shopUrl);

@override
String toString() {
  return 'OfferDetail(id: $id, headline: $headline, title: $title, kind: $kind, featured: $featured, subtitle: $subtitle, sourceLine: $sourceLine, code: $code, terms: $terms, endsOn: $endsOn, endsLabel: $endsLabel, shopUrl: $shopUrl)';
}


}

/// @nodoc
abstract mixin class _$OfferDetailCopyWith<$Res> implements $OfferDetailCopyWith<$Res> {
  factory _$OfferDetailCopyWith(_OfferDetail value, $Res Function(_OfferDetail) _then) = __$OfferDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String headline, String title, String kind, bool featured, String subtitle, String sourceLine, String? code, List<String> terms, DateTime? endsOn, String? endsLabel, String? shopUrl
});




}
/// @nodoc
class __$OfferDetailCopyWithImpl<$Res>
    implements _$OfferDetailCopyWith<$Res> {
  __$OfferDetailCopyWithImpl(this._self, this._then);

  final _OfferDetail _self;
  final $Res Function(_OfferDetail) _then;

/// Create a copy of OfferDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? headline = null,Object? title = null,Object? kind = null,Object? featured = null,Object? subtitle = null,Object? sourceLine = null,Object? code = freezed,Object? terms = null,Object? endsOn = freezed,Object? endsLabel = freezed,Object? shopUrl = freezed,}) {
  return _then(_OfferDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,sourceLine: null == sourceLine ? _self.sourceLine : sourceLine // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,terms: null == terms ? _self._terms : terms // ignore: cast_nullable_to_non_nullable
as List<String>,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime?,endsLabel: freezed == endsLabel ? _self.endsLabel : endsLabel // ignore: cast_nullable_to_non_nullable
as String?,shopUrl: freezed == shopUrl ? _self.shopUrl : shopUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Referrals {

 String get code; String get headline; String get blurb; String get shareText; String get shareUrl; Money get earned; List<Friend> get friends;
/// Create a copy of Referrals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReferralsCopyWith<Referrals> get copyWith => _$ReferralsCopyWithImpl<Referrals>(this as Referrals, _$identity);

  /// Serializes this Referrals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Referrals&&(identical(other.code, code) || other.code == code)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.blurb, blurb) || other.blurb == blurb)&&(identical(other.shareText, shareText) || other.shareText == shareText)&&(identical(other.shareUrl, shareUrl) || other.shareUrl == shareUrl)&&(identical(other.earned, earned) || other.earned == earned)&&const DeepCollectionEquality().equals(other.friends, friends));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,headline,blurb,shareText,shareUrl,earned,const DeepCollectionEquality().hash(friends));

@override
String toString() {
  return 'Referrals(code: $code, headline: $headline, blurb: $blurb, shareText: $shareText, shareUrl: $shareUrl, earned: $earned, friends: $friends)';
}


}

/// @nodoc
abstract mixin class $ReferralsCopyWith<$Res>  {
  factory $ReferralsCopyWith(Referrals value, $Res Function(Referrals) _then) = _$ReferralsCopyWithImpl;
@useResult
$Res call({
 String code, String headline, String blurb, String shareText, String shareUrl, Money earned, List<Friend> friends
});


$MoneyCopyWith<$Res> get earned;

}
/// @nodoc
class _$ReferralsCopyWithImpl<$Res>
    implements $ReferralsCopyWith<$Res> {
  _$ReferralsCopyWithImpl(this._self, this._then);

  final Referrals _self;
  final $Res Function(Referrals) _then;

/// Create a copy of Referrals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? headline = null,Object? blurb = null,Object? shareText = null,Object? shareUrl = null,Object? earned = null,Object? friends = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,blurb: null == blurb ? _self.blurb : blurb // ignore: cast_nullable_to_non_nullable
as String,shareText: null == shareText ? _self.shareText : shareText // ignore: cast_nullable_to_non_nullable
as String,shareUrl: null == shareUrl ? _self.shareUrl : shareUrl // ignore: cast_nullable_to_non_nullable
as String,earned: null == earned ? _self.earned : earned // ignore: cast_nullable_to_non_nullable
as Money,friends: null == friends ? _self.friends : friends // ignore: cast_nullable_to_non_nullable
as List<Friend>,
  ));
}
/// Create a copy of Referrals
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get earned {
  
  return $MoneyCopyWith<$Res>(_self.earned, (value) {
    return _then(_self.copyWith(earned: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _Referrals implements Referrals {
  const _Referrals({required this.code, required this.headline, required this.blurb, required this.shareText, required this.shareUrl, required this.earned, required final  List<Friend> friends}): _friends = friends;
  factory _Referrals.fromJson(Map<String, dynamic> json) => _$ReferralsFromJson(json);

@override final  String code;
@override final  String headline;
@override final  String blurb;
@override final  String shareText;
@override final  String shareUrl;
@override final  Money earned;
 final  List<Friend> _friends;
@override List<Friend> get friends {
  if (_friends is EqualUnmodifiableListView) return _friends;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_friends);
}


/// Create a copy of Referrals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReferralsCopyWith<_Referrals> get copyWith => __$ReferralsCopyWithImpl<_Referrals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReferralsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Referrals&&(identical(other.code, code) || other.code == code)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.blurb, blurb) || other.blurb == blurb)&&(identical(other.shareText, shareText) || other.shareText == shareText)&&(identical(other.shareUrl, shareUrl) || other.shareUrl == shareUrl)&&(identical(other.earned, earned) || other.earned == earned)&&const DeepCollectionEquality().equals(other._friends, _friends));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,headline,blurb,shareText,shareUrl,earned,const DeepCollectionEquality().hash(_friends));

@override
String toString() {
  return 'Referrals(code: $code, headline: $headline, blurb: $blurb, shareText: $shareText, shareUrl: $shareUrl, earned: $earned, friends: $friends)';
}


}

/// @nodoc
abstract mixin class _$ReferralsCopyWith<$Res> implements $ReferralsCopyWith<$Res> {
  factory _$ReferralsCopyWith(_Referrals value, $Res Function(_Referrals) _then) = __$ReferralsCopyWithImpl;
@override @useResult
$Res call({
 String code, String headline, String blurb, String shareText, String shareUrl, Money earned, List<Friend> friends
});


@override $MoneyCopyWith<$Res> get earned;

}
/// @nodoc
class __$ReferralsCopyWithImpl<$Res>
    implements _$ReferralsCopyWith<$Res> {
  __$ReferralsCopyWithImpl(this._self, this._then);

  final _Referrals _self;
  final $Res Function(_Referrals) _then;

/// Create a copy of Referrals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? headline = null,Object? blurb = null,Object? shareText = null,Object? shareUrl = null,Object? earned = null,Object? friends = null,}) {
  return _then(_Referrals(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,blurb: null == blurb ? _self.blurb : blurb // ignore: cast_nullable_to_non_nullable
as String,shareText: null == shareText ? _self.shareText : shareText // ignore: cast_nullable_to_non_nullable
as String,shareUrl: null == shareUrl ? _self.shareUrl : shareUrl // ignore: cast_nullable_to_non_nullable
as String,earned: null == earned ? _self.earned : earned // ignore: cast_nullable_to_non_nullable
as Money,friends: null == friends ? _self._friends : friends // ignore: cast_nullable_to_non_nullable
as List<Friend>,
  ));
}

/// Create a copy of Referrals
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get earned {
  
  return $MoneyCopyWith<$Res>(_self.earned, (value) {
    return _then(_self.copyWith(earned: value));
  });
}
}


/// @nodoc
mixin _$Friend {

 String get name; String get initials; String get status; String get detail; Money get reward;
/// Create a copy of Friend
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendCopyWith<Friend> get copyWith => _$FriendCopyWithImpl<Friend>(this as Friend, _$identity);

  /// Serializes this Friend to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Friend&&(identical(other.name, name) || other.name == name)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.status, status) || other.status == status)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.reward, reward) || other.reward == reward));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,initials,status,detail,reward);

@override
String toString() {
  return 'Friend(name: $name, initials: $initials, status: $status, detail: $detail, reward: $reward)';
}


}

/// @nodoc
abstract mixin class $FriendCopyWith<$Res>  {
  factory $FriendCopyWith(Friend value, $Res Function(Friend) _then) = _$FriendCopyWithImpl;
@useResult
$Res call({
 String name, String initials, String status, String detail, Money reward
});


$MoneyCopyWith<$Res> get reward;

}
/// @nodoc
class _$FriendCopyWithImpl<$Res>
    implements $FriendCopyWith<$Res> {
  _$FriendCopyWithImpl(this._self, this._then);

  final Friend _self;
  final $Res Function(Friend) _then;

/// Create a copy of Friend
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? initials = null,Object? status = null,Object? detail = null,Object? reward = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,reward: null == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of Friend
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get reward {
  
  return $MoneyCopyWith<$Res>(_self.reward, (value) {
    return _then(_self.copyWith(reward: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _Friend implements Friend {
  const _Friend({required this.name, required this.initials, required this.status, required this.detail, required this.reward});
  factory _Friend.fromJson(Map<String, dynamic> json) => _$FriendFromJson(json);

@override final  String name;
@override final  String initials;
@override final  String status;
@override final  String detail;
@override final  Money reward;

/// Create a copy of Friend
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FriendCopyWith<_Friend> get copyWith => __$FriendCopyWithImpl<_Friend>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FriendToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Friend&&(identical(other.name, name) || other.name == name)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.status, status) || other.status == status)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.reward, reward) || other.reward == reward));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,initials,status,detail,reward);

@override
String toString() {
  return 'Friend(name: $name, initials: $initials, status: $status, detail: $detail, reward: $reward)';
}


}

/// @nodoc
abstract mixin class _$FriendCopyWith<$Res> implements $FriendCopyWith<$Res> {
  factory _$FriendCopyWith(_Friend value, $Res Function(_Friend) _then) = __$FriendCopyWithImpl;
@override @useResult
$Res call({
 String name, String initials, String status, String detail, Money reward
});


@override $MoneyCopyWith<$Res> get reward;

}
/// @nodoc
class __$FriendCopyWithImpl<$Res>
    implements _$FriendCopyWith<$Res> {
  __$FriendCopyWithImpl(this._self, this._then);

  final _Friend _self;
  final $Res Function(_Friend) _then;

/// Create a copy of Friend
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? initials = null,Object? status = null,Object? detail = null,Object? reward = null,}) {
  return _then(_Friend(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,reward: null == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of Friend
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get reward {
  
  return $MoneyCopyWith<$Res>(_self.reward, (value) {
    return _then(_self.copyWith(reward: value));
  });
}
}


/// @nodoc
mixin _$ShareInfo {

 String get shareText; String get shareUrl;
/// Create a copy of ShareInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareInfoCopyWith<ShareInfo> get copyWith => _$ShareInfoCopyWithImpl<ShareInfo>(this as ShareInfo, _$identity);

  /// Serializes this ShareInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareInfo&&(identical(other.shareText, shareText) || other.shareText == shareText)&&(identical(other.shareUrl, shareUrl) || other.shareUrl == shareUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shareText,shareUrl);

@override
String toString() {
  return 'ShareInfo(shareText: $shareText, shareUrl: $shareUrl)';
}


}

/// @nodoc
abstract mixin class $ShareInfoCopyWith<$Res>  {
  factory $ShareInfoCopyWith(ShareInfo value, $Res Function(ShareInfo) _then) = _$ShareInfoCopyWithImpl;
@useResult
$Res call({
 String shareText, String shareUrl
});




}
/// @nodoc
class _$ShareInfoCopyWithImpl<$Res>
    implements $ShareInfoCopyWith<$Res> {
  _$ShareInfoCopyWithImpl(this._self, this._then);

  final ShareInfo _self;
  final $Res Function(ShareInfo) _then;

/// Create a copy of ShareInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shareText = null,Object? shareUrl = null,}) {
  return _then(_self.copyWith(
shareText: null == shareText ? _self.shareText : shareText // ignore: cast_nullable_to_non_nullable
as String,shareUrl: null == shareUrl ? _self.shareUrl : shareUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ShareInfo implements ShareInfo {
  const _ShareInfo({required this.shareText, required this.shareUrl});
  factory _ShareInfo.fromJson(Map<String, dynamic> json) => _$ShareInfoFromJson(json);

@override final  String shareText;
@override final  String shareUrl;

/// Create a copy of ShareInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShareInfoCopyWith<_ShareInfo> get copyWith => __$ShareInfoCopyWithImpl<_ShareInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShareInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareInfo&&(identical(other.shareText, shareText) || other.shareText == shareText)&&(identical(other.shareUrl, shareUrl) || other.shareUrl == shareUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shareText,shareUrl);

@override
String toString() {
  return 'ShareInfo(shareText: $shareText, shareUrl: $shareUrl)';
}


}

/// @nodoc
abstract mixin class _$ShareInfoCopyWith<$Res> implements $ShareInfoCopyWith<$Res> {
  factory _$ShareInfoCopyWith(_ShareInfo value, $Res Function(_ShareInfo) _then) = __$ShareInfoCopyWithImpl;
@override @useResult
$Res call({
 String shareText, String shareUrl
});




}
/// @nodoc
class __$ShareInfoCopyWithImpl<$Res>
    implements _$ShareInfoCopyWith<$Res> {
  __$ShareInfoCopyWithImpl(this._self, this._then);

  final _ShareInfo _self;
  final $Res Function(_ShareInfo) _then;

/// Create a copy of ShareInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shareText = null,Object? shareUrl = null,}) {
  return _then(_ShareInfo(
shareText: null == shareText ? _self.shareText : shareText // ignore: cast_nullable_to_non_nullable
as String,shareUrl: null == shareUrl ? _self.shareUrl : shareUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
