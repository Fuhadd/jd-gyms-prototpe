// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'membership_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MembershipInfo {

 PlanRef get plan; Money get price; String get priceLabel; String get status; String get statusLabel; DateTime get startedOn; DateTime? get nextPaymentDate; String? get nextPaymentLabel; String get nextBillDateLabel; DateTime get paidUntil; String get paidUntilLabel; FreezeInfo? get freeze; PendingPlan? get pendingPlan; Cancellation? get cancellation; FailedPayment? get paymentFailed; String get passStatus; String get passLabel; String get email;
/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MembershipInfoCopyWith<MembershipInfo> get copyWith => _$MembershipInfoCopyWithImpl<MembershipInfo>(this as MembershipInfo, _$identity);

  /// Serializes this MembershipInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MembershipInfo&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.price, price) || other.price == price)&&(identical(other.priceLabel, priceLabel) || other.priceLabel == priceLabel)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.startedOn, startedOn) || other.startedOn == startedOn)&&(identical(other.nextPaymentDate, nextPaymentDate) || other.nextPaymentDate == nextPaymentDate)&&(identical(other.nextPaymentLabel, nextPaymentLabel) || other.nextPaymentLabel == nextPaymentLabel)&&(identical(other.nextBillDateLabel, nextBillDateLabel) || other.nextBillDateLabel == nextBillDateLabel)&&(identical(other.paidUntil, paidUntil) || other.paidUntil == paidUntil)&&(identical(other.paidUntilLabel, paidUntilLabel) || other.paidUntilLabel == paidUntilLabel)&&(identical(other.freeze, freeze) || other.freeze == freeze)&&(identical(other.pendingPlan, pendingPlan) || other.pendingPlan == pendingPlan)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation)&&(identical(other.paymentFailed, paymentFailed) || other.paymentFailed == paymentFailed)&&(identical(other.passStatus, passStatus) || other.passStatus == passStatus)&&(identical(other.passLabel, passLabel) || other.passLabel == passLabel)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,plan,price,priceLabel,status,statusLabel,startedOn,nextPaymentDate,nextPaymentLabel,nextBillDateLabel,paidUntil,paidUntilLabel,freeze,pendingPlan,cancellation,paymentFailed,passStatus,passLabel,email);

@override
String toString() {
  return 'MembershipInfo(plan: $plan, price: $price, priceLabel: $priceLabel, status: $status, statusLabel: $statusLabel, startedOn: $startedOn, nextPaymentDate: $nextPaymentDate, nextPaymentLabel: $nextPaymentLabel, nextBillDateLabel: $nextBillDateLabel, paidUntil: $paidUntil, paidUntilLabel: $paidUntilLabel, freeze: $freeze, pendingPlan: $pendingPlan, cancellation: $cancellation, paymentFailed: $paymentFailed, passStatus: $passStatus, passLabel: $passLabel, email: $email)';
}


}

/// @nodoc
abstract mixin class $MembershipInfoCopyWith<$Res>  {
  factory $MembershipInfoCopyWith(MembershipInfo value, $Res Function(MembershipInfo) _then) = _$MembershipInfoCopyWithImpl;
@useResult
$Res call({
 PlanRef plan, Money price, String priceLabel, String status, String statusLabel, DateTime startedOn, DateTime? nextPaymentDate, String? nextPaymentLabel, String nextBillDateLabel, DateTime paidUntil, String paidUntilLabel, FreezeInfo? freeze, PendingPlan? pendingPlan, Cancellation? cancellation, FailedPayment? paymentFailed, String passStatus, String passLabel, String email
});


$PlanRefCopyWith<$Res> get plan;$MoneyCopyWith<$Res> get price;$FreezeInfoCopyWith<$Res>? get freeze;$PendingPlanCopyWith<$Res>? get pendingPlan;$CancellationCopyWith<$Res>? get cancellation;$FailedPaymentCopyWith<$Res>? get paymentFailed;

}
/// @nodoc
class _$MembershipInfoCopyWithImpl<$Res>
    implements $MembershipInfoCopyWith<$Res> {
  _$MembershipInfoCopyWithImpl(this._self, this._then);

  final MembershipInfo _self;
  final $Res Function(MembershipInfo) _then;

/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plan = null,Object? price = null,Object? priceLabel = null,Object? status = null,Object? statusLabel = null,Object? startedOn = null,Object? nextPaymentDate = freezed,Object? nextPaymentLabel = freezed,Object? nextBillDateLabel = null,Object? paidUntil = null,Object? paidUntilLabel = null,Object? freeze = freezed,Object? pendingPlan = freezed,Object? cancellation = freezed,Object? paymentFailed = freezed,Object? passStatus = null,Object? passLabel = null,Object? email = null,}) {
  return _then(_self.copyWith(
plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanRef,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,priceLabel: null == priceLabel ? _self.priceLabel : priceLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,startedOn: null == startedOn ? _self.startedOn : startedOn // ignore: cast_nullable_to_non_nullable
as DateTime,nextPaymentDate: freezed == nextPaymentDate ? _self.nextPaymentDate : nextPaymentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextPaymentLabel: freezed == nextPaymentLabel ? _self.nextPaymentLabel : nextPaymentLabel // ignore: cast_nullable_to_non_nullable
as String?,nextBillDateLabel: null == nextBillDateLabel ? _self.nextBillDateLabel : nextBillDateLabel // ignore: cast_nullable_to_non_nullable
as String,paidUntil: null == paidUntil ? _self.paidUntil : paidUntil // ignore: cast_nullable_to_non_nullable
as DateTime,paidUntilLabel: null == paidUntilLabel ? _self.paidUntilLabel : paidUntilLabel // ignore: cast_nullable_to_non_nullable
as String,freeze: freezed == freeze ? _self.freeze : freeze // ignore: cast_nullable_to_non_nullable
as FreezeInfo?,pendingPlan: freezed == pendingPlan ? _self.pendingPlan : pendingPlan // ignore: cast_nullable_to_non_nullable
as PendingPlan?,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as Cancellation?,paymentFailed: freezed == paymentFailed ? _self.paymentFailed : paymentFailed // ignore: cast_nullable_to_non_nullable
as FailedPayment?,passStatus: null == passStatus ? _self.passStatus : passStatus // ignore: cast_nullable_to_non_nullable
as String,passLabel: null == passLabel ? _self.passLabel : passLabel // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanRefCopyWith<$Res> get plan {
  
  return $PlanRefCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FreezeInfoCopyWith<$Res>? get freeze {
    if (_self.freeze == null) {
    return null;
  }

  return $FreezeInfoCopyWith<$Res>(_self.freeze!, (value) {
    return _then(_self.copyWith(freeze: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingPlanCopyWith<$Res>? get pendingPlan {
    if (_self.pendingPlan == null) {
    return null;
  }

  return $PendingPlanCopyWith<$Res>(_self.pendingPlan!, (value) {
    return _then(_self.copyWith(pendingPlan: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CancellationCopyWith<$Res>? get cancellation {
    if (_self.cancellation == null) {
    return null;
  }

  return $CancellationCopyWith<$Res>(_self.cancellation!, (value) {
    return _then(_self.copyWith(cancellation: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailedPaymentCopyWith<$Res>? get paymentFailed {
    if (_self.paymentFailed == null) {
    return null;
  }

  return $FailedPaymentCopyWith<$Res>(_self.paymentFailed!, (value) {
    return _then(_self.copyWith(paymentFailed: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _MembershipInfo implements MembershipInfo {
  const _MembershipInfo({required this.plan, required this.price, required this.priceLabel, required this.status, required this.statusLabel, required this.startedOn, this.nextPaymentDate, this.nextPaymentLabel, required this.nextBillDateLabel, required this.paidUntil, required this.paidUntilLabel, this.freeze, this.pendingPlan, this.cancellation, this.paymentFailed, required this.passStatus, required this.passLabel, required this.email});
  factory _MembershipInfo.fromJson(Map<String, dynamic> json) => _$MembershipInfoFromJson(json);

@override final  PlanRef plan;
@override final  Money price;
@override final  String priceLabel;
@override final  String status;
@override final  String statusLabel;
@override final  DateTime startedOn;
@override final  DateTime? nextPaymentDate;
@override final  String? nextPaymentLabel;
@override final  String nextBillDateLabel;
@override final  DateTime paidUntil;
@override final  String paidUntilLabel;
@override final  FreezeInfo? freeze;
@override final  PendingPlan? pendingPlan;
@override final  Cancellation? cancellation;
@override final  FailedPayment? paymentFailed;
@override final  String passStatus;
@override final  String passLabel;
@override final  String email;

/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MembershipInfoCopyWith<_MembershipInfo> get copyWith => __$MembershipInfoCopyWithImpl<_MembershipInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MembershipInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MembershipInfo&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.price, price) || other.price == price)&&(identical(other.priceLabel, priceLabel) || other.priceLabel == priceLabel)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.startedOn, startedOn) || other.startedOn == startedOn)&&(identical(other.nextPaymentDate, nextPaymentDate) || other.nextPaymentDate == nextPaymentDate)&&(identical(other.nextPaymentLabel, nextPaymentLabel) || other.nextPaymentLabel == nextPaymentLabel)&&(identical(other.nextBillDateLabel, nextBillDateLabel) || other.nextBillDateLabel == nextBillDateLabel)&&(identical(other.paidUntil, paidUntil) || other.paidUntil == paidUntil)&&(identical(other.paidUntilLabel, paidUntilLabel) || other.paidUntilLabel == paidUntilLabel)&&(identical(other.freeze, freeze) || other.freeze == freeze)&&(identical(other.pendingPlan, pendingPlan) || other.pendingPlan == pendingPlan)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation)&&(identical(other.paymentFailed, paymentFailed) || other.paymentFailed == paymentFailed)&&(identical(other.passStatus, passStatus) || other.passStatus == passStatus)&&(identical(other.passLabel, passLabel) || other.passLabel == passLabel)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,plan,price,priceLabel,status,statusLabel,startedOn,nextPaymentDate,nextPaymentLabel,nextBillDateLabel,paidUntil,paidUntilLabel,freeze,pendingPlan,cancellation,paymentFailed,passStatus,passLabel,email);

@override
String toString() {
  return 'MembershipInfo(plan: $plan, price: $price, priceLabel: $priceLabel, status: $status, statusLabel: $statusLabel, startedOn: $startedOn, nextPaymentDate: $nextPaymentDate, nextPaymentLabel: $nextPaymentLabel, nextBillDateLabel: $nextBillDateLabel, paidUntil: $paidUntil, paidUntilLabel: $paidUntilLabel, freeze: $freeze, pendingPlan: $pendingPlan, cancellation: $cancellation, paymentFailed: $paymentFailed, passStatus: $passStatus, passLabel: $passLabel, email: $email)';
}


}

/// @nodoc
abstract mixin class _$MembershipInfoCopyWith<$Res> implements $MembershipInfoCopyWith<$Res> {
  factory _$MembershipInfoCopyWith(_MembershipInfo value, $Res Function(_MembershipInfo) _then) = __$MembershipInfoCopyWithImpl;
@override @useResult
$Res call({
 PlanRef plan, Money price, String priceLabel, String status, String statusLabel, DateTime startedOn, DateTime? nextPaymentDate, String? nextPaymentLabel, String nextBillDateLabel, DateTime paidUntil, String paidUntilLabel, FreezeInfo? freeze, PendingPlan? pendingPlan, Cancellation? cancellation, FailedPayment? paymentFailed, String passStatus, String passLabel, String email
});


@override $PlanRefCopyWith<$Res> get plan;@override $MoneyCopyWith<$Res> get price;@override $FreezeInfoCopyWith<$Res>? get freeze;@override $PendingPlanCopyWith<$Res>? get pendingPlan;@override $CancellationCopyWith<$Res>? get cancellation;@override $FailedPaymentCopyWith<$Res>? get paymentFailed;

}
/// @nodoc
class __$MembershipInfoCopyWithImpl<$Res>
    implements _$MembershipInfoCopyWith<$Res> {
  __$MembershipInfoCopyWithImpl(this._self, this._then);

  final _MembershipInfo _self;
  final $Res Function(_MembershipInfo) _then;

/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plan = null,Object? price = null,Object? priceLabel = null,Object? status = null,Object? statusLabel = null,Object? startedOn = null,Object? nextPaymentDate = freezed,Object? nextPaymentLabel = freezed,Object? nextBillDateLabel = null,Object? paidUntil = null,Object? paidUntilLabel = null,Object? freeze = freezed,Object? pendingPlan = freezed,Object? cancellation = freezed,Object? paymentFailed = freezed,Object? passStatus = null,Object? passLabel = null,Object? email = null,}) {
  return _then(_MembershipInfo(
plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanRef,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,priceLabel: null == priceLabel ? _self.priceLabel : priceLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,startedOn: null == startedOn ? _self.startedOn : startedOn // ignore: cast_nullable_to_non_nullable
as DateTime,nextPaymentDate: freezed == nextPaymentDate ? _self.nextPaymentDate : nextPaymentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextPaymentLabel: freezed == nextPaymentLabel ? _self.nextPaymentLabel : nextPaymentLabel // ignore: cast_nullable_to_non_nullable
as String?,nextBillDateLabel: null == nextBillDateLabel ? _self.nextBillDateLabel : nextBillDateLabel // ignore: cast_nullable_to_non_nullable
as String,paidUntil: null == paidUntil ? _self.paidUntil : paidUntil // ignore: cast_nullable_to_non_nullable
as DateTime,paidUntilLabel: null == paidUntilLabel ? _self.paidUntilLabel : paidUntilLabel // ignore: cast_nullable_to_non_nullable
as String,freeze: freezed == freeze ? _self.freeze : freeze // ignore: cast_nullable_to_non_nullable
as FreezeInfo?,pendingPlan: freezed == pendingPlan ? _self.pendingPlan : pendingPlan // ignore: cast_nullable_to_non_nullable
as PendingPlan?,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as Cancellation?,paymentFailed: freezed == paymentFailed ? _self.paymentFailed : paymentFailed // ignore: cast_nullable_to_non_nullable
as FailedPayment?,passStatus: null == passStatus ? _self.passStatus : passStatus // ignore: cast_nullable_to_non_nullable
as String,passLabel: null == passLabel ? _self.passLabel : passLabel // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanRefCopyWith<$Res> get plan {
  
  return $PlanRefCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FreezeInfoCopyWith<$Res>? get freeze {
    if (_self.freeze == null) {
    return null;
  }

  return $FreezeInfoCopyWith<$Res>(_self.freeze!, (value) {
    return _then(_self.copyWith(freeze: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingPlanCopyWith<$Res>? get pendingPlan {
    if (_self.pendingPlan == null) {
    return null;
  }

  return $PendingPlanCopyWith<$Res>(_self.pendingPlan!, (value) {
    return _then(_self.copyWith(pendingPlan: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CancellationCopyWith<$Res>? get cancellation {
    if (_self.cancellation == null) {
    return null;
  }

  return $CancellationCopyWith<$Res>(_self.cancellation!, (value) {
    return _then(_self.copyWith(cancellation: value));
  });
}/// Create a copy of MembershipInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailedPaymentCopyWith<$Res>? get paymentFailed {
    if (_self.paymentFailed == null) {
    return null;
  }

  return $FailedPaymentCopyWith<$Res>(_self.paymentFailed!, (value) {
    return _then(_self.copyWith(paymentFailed: value));
  });
}
}


/// @nodoc
mixin _$PlanRef {

 String get id; String get name;
/// Create a copy of PlanRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanRefCopyWith<PlanRef> get copyWith => _$PlanRefCopyWithImpl<PlanRef>(this as PlanRef, _$identity);

  /// Serializes this PlanRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'PlanRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $PlanRefCopyWith<$Res>  {
  factory $PlanRefCopyWith(PlanRef value, $Res Function(PlanRef) _then) = _$PlanRefCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$PlanRefCopyWithImpl<$Res>
    implements $PlanRefCopyWith<$Res> {
  _$PlanRefCopyWithImpl(this._self, this._then);

  final PlanRef _self;
  final $Res Function(PlanRef) _then;

/// Create a copy of PlanRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PlanRef implements PlanRef {
  const _PlanRef({required this.id, required this.name});
  factory _PlanRef.fromJson(Map<String, dynamic> json) => _$PlanRefFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of PlanRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanRefCopyWith<_PlanRef> get copyWith => __$PlanRefCopyWithImpl<_PlanRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'PlanRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$PlanRefCopyWith<$Res> implements $PlanRefCopyWith<$Res> {
  factory _$PlanRefCopyWith(_PlanRef value, $Res Function(_PlanRef) _then) = __$PlanRefCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$PlanRefCopyWithImpl<$Res>
    implements _$PlanRefCopyWith<$Res> {
  __$PlanRefCopyWithImpl(this._self, this._then);

  final _PlanRef _self;
  final $Res Function(_PlanRef) _then;

/// Create a copy of PlanRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_PlanRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FreezeInfo {

 int? get id; int get months; DateTime get startsOn; DateTime get endsOn; String get startsLabel; String get backOnLabel; String get rangeLabel; String get passWorksUntilLabel; Money get whileFrozen; String get firstPaymentBackLabel; String get streakPausedLabel; bool get inProgress;
/// Create a copy of FreezeInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreezeInfoCopyWith<FreezeInfo> get copyWith => _$FreezeInfoCopyWithImpl<FreezeInfo>(this as FreezeInfo, _$identity);

  /// Serializes this FreezeInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreezeInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.months, months) || other.months == months)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.startsLabel, startsLabel) || other.startsLabel == startsLabel)&&(identical(other.backOnLabel, backOnLabel) || other.backOnLabel == backOnLabel)&&(identical(other.rangeLabel, rangeLabel) || other.rangeLabel == rangeLabel)&&(identical(other.passWorksUntilLabel, passWorksUntilLabel) || other.passWorksUntilLabel == passWorksUntilLabel)&&(identical(other.whileFrozen, whileFrozen) || other.whileFrozen == whileFrozen)&&(identical(other.firstPaymentBackLabel, firstPaymentBackLabel) || other.firstPaymentBackLabel == firstPaymentBackLabel)&&(identical(other.streakPausedLabel, streakPausedLabel) || other.streakPausedLabel == streakPausedLabel)&&(identical(other.inProgress, inProgress) || other.inProgress == inProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,months,startsOn,endsOn,startsLabel,backOnLabel,rangeLabel,passWorksUntilLabel,whileFrozen,firstPaymentBackLabel,streakPausedLabel,inProgress);

@override
String toString() {
  return 'FreezeInfo(id: $id, months: $months, startsOn: $startsOn, endsOn: $endsOn, startsLabel: $startsLabel, backOnLabel: $backOnLabel, rangeLabel: $rangeLabel, passWorksUntilLabel: $passWorksUntilLabel, whileFrozen: $whileFrozen, firstPaymentBackLabel: $firstPaymentBackLabel, streakPausedLabel: $streakPausedLabel, inProgress: $inProgress)';
}


}

/// @nodoc
abstract mixin class $FreezeInfoCopyWith<$Res>  {
  factory $FreezeInfoCopyWith(FreezeInfo value, $Res Function(FreezeInfo) _then) = _$FreezeInfoCopyWithImpl;
@useResult
$Res call({
 int? id, int months, DateTime startsOn, DateTime endsOn, String startsLabel, String backOnLabel, String rangeLabel, String passWorksUntilLabel, Money whileFrozen, String firstPaymentBackLabel, String streakPausedLabel, bool inProgress
});


$MoneyCopyWith<$Res> get whileFrozen;

}
/// @nodoc
class _$FreezeInfoCopyWithImpl<$Res>
    implements $FreezeInfoCopyWith<$Res> {
  _$FreezeInfoCopyWithImpl(this._self, this._then);

  final FreezeInfo _self;
  final $Res Function(FreezeInfo) _then;

/// Create a copy of FreezeInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? months = null,Object? startsOn = null,Object? endsOn = null,Object? startsLabel = null,Object? backOnLabel = null,Object? rangeLabel = null,Object? passWorksUntilLabel = null,Object? whileFrozen = null,Object? firstPaymentBackLabel = null,Object? streakPausedLabel = null,Object? inProgress = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,months: null == months ? _self.months : months // ignore: cast_nullable_to_non_nullable
as int,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,endsOn: null == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime,startsLabel: null == startsLabel ? _self.startsLabel : startsLabel // ignore: cast_nullable_to_non_nullable
as String,backOnLabel: null == backOnLabel ? _self.backOnLabel : backOnLabel // ignore: cast_nullable_to_non_nullable
as String,rangeLabel: null == rangeLabel ? _self.rangeLabel : rangeLabel // ignore: cast_nullable_to_non_nullable
as String,passWorksUntilLabel: null == passWorksUntilLabel ? _self.passWorksUntilLabel : passWorksUntilLabel // ignore: cast_nullable_to_non_nullable
as String,whileFrozen: null == whileFrozen ? _self.whileFrozen : whileFrozen // ignore: cast_nullable_to_non_nullable
as Money,firstPaymentBackLabel: null == firstPaymentBackLabel ? _self.firstPaymentBackLabel : firstPaymentBackLabel // ignore: cast_nullable_to_non_nullable
as String,streakPausedLabel: null == streakPausedLabel ? _self.streakPausedLabel : streakPausedLabel // ignore: cast_nullable_to_non_nullable
as String,inProgress: null == inProgress ? _self.inProgress : inProgress // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of FreezeInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get whileFrozen {
  
  return $MoneyCopyWith<$Res>(_self.whileFrozen, (value) {
    return _then(_self.copyWith(whileFrozen: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _FreezeInfo implements FreezeInfo {
  const _FreezeInfo({this.id, required this.months, required this.startsOn, required this.endsOn, required this.startsLabel, required this.backOnLabel, required this.rangeLabel, required this.passWorksUntilLabel, required this.whileFrozen, required this.firstPaymentBackLabel, required this.streakPausedLabel, required this.inProgress});
  factory _FreezeInfo.fromJson(Map<String, dynamic> json) => _$FreezeInfoFromJson(json);

@override final  int? id;
@override final  int months;
@override final  DateTime startsOn;
@override final  DateTime endsOn;
@override final  String startsLabel;
@override final  String backOnLabel;
@override final  String rangeLabel;
@override final  String passWorksUntilLabel;
@override final  Money whileFrozen;
@override final  String firstPaymentBackLabel;
@override final  String streakPausedLabel;
@override final  bool inProgress;

/// Create a copy of FreezeInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FreezeInfoCopyWith<_FreezeInfo> get copyWith => __$FreezeInfoCopyWithImpl<_FreezeInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FreezeInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FreezeInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.months, months) || other.months == months)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.startsLabel, startsLabel) || other.startsLabel == startsLabel)&&(identical(other.backOnLabel, backOnLabel) || other.backOnLabel == backOnLabel)&&(identical(other.rangeLabel, rangeLabel) || other.rangeLabel == rangeLabel)&&(identical(other.passWorksUntilLabel, passWorksUntilLabel) || other.passWorksUntilLabel == passWorksUntilLabel)&&(identical(other.whileFrozen, whileFrozen) || other.whileFrozen == whileFrozen)&&(identical(other.firstPaymentBackLabel, firstPaymentBackLabel) || other.firstPaymentBackLabel == firstPaymentBackLabel)&&(identical(other.streakPausedLabel, streakPausedLabel) || other.streakPausedLabel == streakPausedLabel)&&(identical(other.inProgress, inProgress) || other.inProgress == inProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,months,startsOn,endsOn,startsLabel,backOnLabel,rangeLabel,passWorksUntilLabel,whileFrozen,firstPaymentBackLabel,streakPausedLabel,inProgress);

@override
String toString() {
  return 'FreezeInfo(id: $id, months: $months, startsOn: $startsOn, endsOn: $endsOn, startsLabel: $startsLabel, backOnLabel: $backOnLabel, rangeLabel: $rangeLabel, passWorksUntilLabel: $passWorksUntilLabel, whileFrozen: $whileFrozen, firstPaymentBackLabel: $firstPaymentBackLabel, streakPausedLabel: $streakPausedLabel, inProgress: $inProgress)';
}


}

/// @nodoc
abstract mixin class _$FreezeInfoCopyWith<$Res> implements $FreezeInfoCopyWith<$Res> {
  factory _$FreezeInfoCopyWith(_FreezeInfo value, $Res Function(_FreezeInfo) _then) = __$FreezeInfoCopyWithImpl;
@override @useResult
$Res call({
 int? id, int months, DateTime startsOn, DateTime endsOn, String startsLabel, String backOnLabel, String rangeLabel, String passWorksUntilLabel, Money whileFrozen, String firstPaymentBackLabel, String streakPausedLabel, bool inProgress
});


@override $MoneyCopyWith<$Res> get whileFrozen;

}
/// @nodoc
class __$FreezeInfoCopyWithImpl<$Res>
    implements _$FreezeInfoCopyWith<$Res> {
  __$FreezeInfoCopyWithImpl(this._self, this._then);

  final _FreezeInfo _self;
  final $Res Function(_FreezeInfo) _then;

/// Create a copy of FreezeInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? months = null,Object? startsOn = null,Object? endsOn = null,Object? startsLabel = null,Object? backOnLabel = null,Object? rangeLabel = null,Object? passWorksUntilLabel = null,Object? whileFrozen = null,Object? firstPaymentBackLabel = null,Object? streakPausedLabel = null,Object? inProgress = null,}) {
  return _then(_FreezeInfo(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,months: null == months ? _self.months : months // ignore: cast_nullable_to_non_nullable
as int,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,endsOn: null == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime,startsLabel: null == startsLabel ? _self.startsLabel : startsLabel // ignore: cast_nullable_to_non_nullable
as String,backOnLabel: null == backOnLabel ? _self.backOnLabel : backOnLabel // ignore: cast_nullable_to_non_nullable
as String,rangeLabel: null == rangeLabel ? _self.rangeLabel : rangeLabel // ignore: cast_nullable_to_non_nullable
as String,passWorksUntilLabel: null == passWorksUntilLabel ? _self.passWorksUntilLabel : passWorksUntilLabel // ignore: cast_nullable_to_non_nullable
as String,whileFrozen: null == whileFrozen ? _self.whileFrozen : whileFrozen // ignore: cast_nullable_to_non_nullable
as Money,firstPaymentBackLabel: null == firstPaymentBackLabel ? _self.firstPaymentBackLabel : firstPaymentBackLabel // ignore: cast_nullable_to_non_nullable
as String,streakPausedLabel: null == streakPausedLabel ? _self.streakPausedLabel : streakPausedLabel // ignore: cast_nullable_to_non_nullable
as String,inProgress: null == inProgress ? _self.inProgress : inProgress // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FreezeInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get whileFrozen {
  
  return $MoneyCopyWith<$Res>(_self.whileFrozen, (value) {
    return _then(_self.copyWith(whileFrozen: value));
  });
}
}


/// @nodoc
mixin _$PendingPlan {

 PlanRef get plan; DateTime get fromDate; String get label;
/// Create a copy of PendingPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingPlanCopyWith<PendingPlan> get copyWith => _$PendingPlanCopyWithImpl<PendingPlan>(this as PendingPlan, _$identity);

  /// Serializes this PendingPlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingPlan&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,plan,fromDate,label);

@override
String toString() {
  return 'PendingPlan(plan: $plan, fromDate: $fromDate, label: $label)';
}


}

/// @nodoc
abstract mixin class $PendingPlanCopyWith<$Res>  {
  factory $PendingPlanCopyWith(PendingPlan value, $Res Function(PendingPlan) _then) = _$PendingPlanCopyWithImpl;
@useResult
$Res call({
 PlanRef plan, DateTime fromDate, String label
});


$PlanRefCopyWith<$Res> get plan;

}
/// @nodoc
class _$PendingPlanCopyWithImpl<$Res>
    implements $PendingPlanCopyWith<$Res> {
  _$PendingPlanCopyWithImpl(this._self, this._then);

  final PendingPlan _self;
  final $Res Function(PendingPlan) _then;

/// Create a copy of PendingPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plan = null,Object? fromDate = null,Object? label = null,}) {
  return _then(_self.copyWith(
plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanRef,fromDate: null == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as DateTime,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of PendingPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanRefCopyWith<$Res> get plan {
  
  return $PlanRefCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _PendingPlan implements PendingPlan {
  const _PendingPlan({required this.plan, required this.fromDate, required this.label});
  factory _PendingPlan.fromJson(Map<String, dynamic> json) => _$PendingPlanFromJson(json);

@override final  PlanRef plan;
@override final  DateTime fromDate;
@override final  String label;

/// Create a copy of PendingPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingPlanCopyWith<_PendingPlan> get copyWith => __$PendingPlanCopyWithImpl<_PendingPlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingPlanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingPlan&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,plan,fromDate,label);

@override
String toString() {
  return 'PendingPlan(plan: $plan, fromDate: $fromDate, label: $label)';
}


}

/// @nodoc
abstract mixin class _$PendingPlanCopyWith<$Res> implements $PendingPlanCopyWith<$Res> {
  factory _$PendingPlanCopyWith(_PendingPlan value, $Res Function(_PendingPlan) _then) = __$PendingPlanCopyWithImpl;
@override @useResult
$Res call({
 PlanRef plan, DateTime fromDate, String label
});


@override $PlanRefCopyWith<$Res> get plan;

}
/// @nodoc
class __$PendingPlanCopyWithImpl<$Res>
    implements _$PendingPlanCopyWith<$Res> {
  __$PendingPlanCopyWithImpl(this._self, this._then);

  final _PendingPlan _self;
  final $Res Function(_PendingPlan) _then;

/// Create a copy of PendingPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plan = null,Object? fromDate = null,Object? label = null,}) {
  return _then(_PendingPlan(
plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanRef,fromDate: null == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as DateTime,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of PendingPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanRefCopyWith<$Res> get plan {
  
  return $PlanRefCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// @nodoc
mixin _$Cancellation {

 DateTime get endsOn; String get endsLabel; Money get moreToPay; String? get reason;
/// Create a copy of Cancellation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancellationCopyWith<Cancellation> get copyWith => _$CancellationCopyWithImpl<Cancellation>(this as Cancellation, _$identity);

  /// Serializes this Cancellation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cancellation&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.endsLabel, endsLabel) || other.endsLabel == endsLabel)&&(identical(other.moreToPay, moreToPay) || other.moreToPay == moreToPay)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,endsOn,endsLabel,moreToPay,reason);

@override
String toString() {
  return 'Cancellation(endsOn: $endsOn, endsLabel: $endsLabel, moreToPay: $moreToPay, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $CancellationCopyWith<$Res>  {
  factory $CancellationCopyWith(Cancellation value, $Res Function(Cancellation) _then) = _$CancellationCopyWithImpl;
@useResult
$Res call({
 DateTime endsOn, String endsLabel, Money moreToPay, String? reason
});


$MoneyCopyWith<$Res> get moreToPay;

}
/// @nodoc
class _$CancellationCopyWithImpl<$Res>
    implements $CancellationCopyWith<$Res> {
  _$CancellationCopyWithImpl(this._self, this._then);

  final Cancellation _self;
  final $Res Function(Cancellation) _then;

/// Create a copy of Cancellation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? endsOn = null,Object? endsLabel = null,Object? moreToPay = null,Object? reason = freezed,}) {
  return _then(_self.copyWith(
endsOn: null == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime,endsLabel: null == endsLabel ? _self.endsLabel : endsLabel // ignore: cast_nullable_to_non_nullable
as String,moreToPay: null == moreToPay ? _self.moreToPay : moreToPay // ignore: cast_nullable_to_non_nullable
as Money,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Cancellation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get moreToPay {
  
  return $MoneyCopyWith<$Res>(_self.moreToPay, (value) {
    return _then(_self.copyWith(moreToPay: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _Cancellation implements Cancellation {
  const _Cancellation({required this.endsOn, required this.endsLabel, required this.moreToPay, this.reason});
  factory _Cancellation.fromJson(Map<String, dynamic> json) => _$CancellationFromJson(json);

@override final  DateTime endsOn;
@override final  String endsLabel;
@override final  Money moreToPay;
@override final  String? reason;

/// Create a copy of Cancellation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancellationCopyWith<_Cancellation> get copyWith => __$CancellationCopyWithImpl<_Cancellation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CancellationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cancellation&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.endsLabel, endsLabel) || other.endsLabel == endsLabel)&&(identical(other.moreToPay, moreToPay) || other.moreToPay == moreToPay)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,endsOn,endsLabel,moreToPay,reason);

@override
String toString() {
  return 'Cancellation(endsOn: $endsOn, endsLabel: $endsLabel, moreToPay: $moreToPay, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$CancellationCopyWith<$Res> implements $CancellationCopyWith<$Res> {
  factory _$CancellationCopyWith(_Cancellation value, $Res Function(_Cancellation) _then) = __$CancellationCopyWithImpl;
@override @useResult
$Res call({
 DateTime endsOn, String endsLabel, Money moreToPay, String? reason
});


@override $MoneyCopyWith<$Res> get moreToPay;

}
/// @nodoc
class __$CancellationCopyWithImpl<$Res>
    implements _$CancellationCopyWith<$Res> {
  __$CancellationCopyWithImpl(this._self, this._then);

  final _Cancellation _self;
  final $Res Function(_Cancellation) _then;

/// Create a copy of Cancellation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? endsOn = null,Object? endsLabel = null,Object? moreToPay = null,Object? reason = freezed,}) {
  return _then(_Cancellation(
endsOn: null == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime,endsLabel: null == endsLabel ? _self.endsLabel : endsLabel // ignore: cast_nullable_to_non_nullable
as String,moreToPay: null == moreToPay ? _self.moreToPay : moreToPay // ignore: cast_nullable_to_non_nullable
as Money,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Cancellation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get moreToPay {
  
  return $MoneyCopyWith<$Res>(_self.moreToPay, (value) {
    return _then(_self.copyWith(moreToPay: value));
  });
}
}


/// @nodoc
mixin _$FailedPayment {

 int get paymentId; Money get amount; String get dateLabel; String get passWorksUntilLabel; String get passWorksUntilShort; String get methodLabel;
/// Create a copy of FailedPayment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FailedPaymentCopyWith<FailedPayment> get copyWith => _$FailedPaymentCopyWithImpl<FailedPayment>(this as FailedPayment, _$identity);

  /// Serializes this FailedPayment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FailedPayment&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.passWorksUntilLabel, passWorksUntilLabel) || other.passWorksUntilLabel == passWorksUntilLabel)&&(identical(other.passWorksUntilShort, passWorksUntilShort) || other.passWorksUntilShort == passWorksUntilShort)&&(identical(other.methodLabel, methodLabel) || other.methodLabel == methodLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paymentId,amount,dateLabel,passWorksUntilLabel,passWorksUntilShort,methodLabel);

@override
String toString() {
  return 'FailedPayment(paymentId: $paymentId, amount: $amount, dateLabel: $dateLabel, passWorksUntilLabel: $passWorksUntilLabel, passWorksUntilShort: $passWorksUntilShort, methodLabel: $methodLabel)';
}


}

/// @nodoc
abstract mixin class $FailedPaymentCopyWith<$Res>  {
  factory $FailedPaymentCopyWith(FailedPayment value, $Res Function(FailedPayment) _then) = _$FailedPaymentCopyWithImpl;
@useResult
$Res call({
 int paymentId, Money amount, String dateLabel, String passWorksUntilLabel, String passWorksUntilShort, String methodLabel
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$FailedPaymentCopyWithImpl<$Res>
    implements $FailedPaymentCopyWith<$Res> {
  _$FailedPaymentCopyWithImpl(this._self, this._then);

  final FailedPayment _self;
  final $Res Function(FailedPayment) _then;

/// Create a copy of FailedPayment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentId = null,Object? amount = null,Object? dateLabel = null,Object? passWorksUntilLabel = null,Object? passWorksUntilShort = null,Object? methodLabel = null,}) {
  return _then(_self.copyWith(
paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,passWorksUntilLabel: null == passWorksUntilLabel ? _self.passWorksUntilLabel : passWorksUntilLabel // ignore: cast_nullable_to_non_nullable
as String,passWorksUntilShort: null == passWorksUntilShort ? _self.passWorksUntilShort : passWorksUntilShort // ignore: cast_nullable_to_non_nullable
as String,methodLabel: null == methodLabel ? _self.methodLabel : methodLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of FailedPayment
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

class _FailedPayment implements FailedPayment {
  const _FailedPayment({required this.paymentId, required this.amount, required this.dateLabel, required this.passWorksUntilLabel, required this.passWorksUntilShort, required this.methodLabel});
  factory _FailedPayment.fromJson(Map<String, dynamic> json) => _$FailedPaymentFromJson(json);

@override final  int paymentId;
@override final  Money amount;
@override final  String dateLabel;
@override final  String passWorksUntilLabel;
@override final  String passWorksUntilShort;
@override final  String methodLabel;

/// Create a copy of FailedPayment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailedPaymentCopyWith<_FailedPayment> get copyWith => __$FailedPaymentCopyWithImpl<_FailedPayment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FailedPaymentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FailedPayment&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.passWorksUntilLabel, passWorksUntilLabel) || other.passWorksUntilLabel == passWorksUntilLabel)&&(identical(other.passWorksUntilShort, passWorksUntilShort) || other.passWorksUntilShort == passWorksUntilShort)&&(identical(other.methodLabel, methodLabel) || other.methodLabel == methodLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paymentId,amount,dateLabel,passWorksUntilLabel,passWorksUntilShort,methodLabel);

@override
String toString() {
  return 'FailedPayment(paymentId: $paymentId, amount: $amount, dateLabel: $dateLabel, passWorksUntilLabel: $passWorksUntilLabel, passWorksUntilShort: $passWorksUntilShort, methodLabel: $methodLabel)';
}


}

/// @nodoc
abstract mixin class _$FailedPaymentCopyWith<$Res> implements $FailedPaymentCopyWith<$Res> {
  factory _$FailedPaymentCopyWith(_FailedPayment value, $Res Function(_FailedPayment) _then) = __$FailedPaymentCopyWithImpl;
@override @useResult
$Res call({
 int paymentId, Money amount, String dateLabel, String passWorksUntilLabel, String passWorksUntilShort, String methodLabel
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$FailedPaymentCopyWithImpl<$Res>
    implements _$FailedPaymentCopyWith<$Res> {
  __$FailedPaymentCopyWithImpl(this._self, this._then);

  final _FailedPayment _self;
  final $Res Function(_FailedPayment) _then;

/// Create a copy of FailedPayment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentId = null,Object? amount = null,Object? dateLabel = null,Object? passWorksUntilLabel = null,Object? passWorksUntilShort = null,Object? methodLabel = null,}) {
  return _then(_FailedPayment(
paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,passWorksUntilLabel: null == passWorksUntilLabel ? _self.passWorksUntilLabel : passWorksUntilLabel // ignore: cast_nullable_to_non_nullable
as String,passWorksUntilShort: null == passWorksUntilShort ? _self.passWorksUntilShort : passWorksUntilShort // ignore: cast_nullable_to_non_nullable
as String,methodLabel: null == methodLabel ? _self.methodLabel : methodLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of FailedPayment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}

// dart format on
