// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentsData {

 Money? get nextPayment; DateTime? get nextPaymentDate; String? get nextPaymentDateLabel; String? get nextPaymentNote; PaymentMethodInfo get method; List<PaymentRow> get history; FailedPayment? get failed;
/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentsDataCopyWith<PaymentsData> get copyWith => _$PaymentsDataCopyWithImpl<PaymentsData>(this as PaymentsData, _$identity);

  /// Serializes this PaymentsData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentsData&&(identical(other.nextPayment, nextPayment) || other.nextPayment == nextPayment)&&(identical(other.nextPaymentDate, nextPaymentDate) || other.nextPaymentDate == nextPaymentDate)&&(identical(other.nextPaymentDateLabel, nextPaymentDateLabel) || other.nextPaymentDateLabel == nextPaymentDateLabel)&&(identical(other.nextPaymentNote, nextPaymentNote) || other.nextPaymentNote == nextPaymentNote)&&(identical(other.method, method) || other.method == method)&&const DeepCollectionEquality().equals(other.history, history)&&(identical(other.failed, failed) || other.failed == failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nextPayment,nextPaymentDate,nextPaymentDateLabel,nextPaymentNote,method,const DeepCollectionEquality().hash(history),failed);

@override
String toString() {
  return 'PaymentsData(nextPayment: $nextPayment, nextPaymentDate: $nextPaymentDate, nextPaymentDateLabel: $nextPaymentDateLabel, nextPaymentNote: $nextPaymentNote, method: $method, history: $history, failed: $failed)';
}


}

/// @nodoc
abstract mixin class $PaymentsDataCopyWith<$Res>  {
  factory $PaymentsDataCopyWith(PaymentsData value, $Res Function(PaymentsData) _then) = _$PaymentsDataCopyWithImpl;
@useResult
$Res call({
 Money? nextPayment, DateTime? nextPaymentDate, String? nextPaymentDateLabel, String? nextPaymentNote, PaymentMethodInfo method, List<PaymentRow> history, FailedPayment? failed
});


$MoneyCopyWith<$Res>? get nextPayment;$PaymentMethodInfoCopyWith<$Res> get method;$FailedPaymentCopyWith<$Res>? get failed;

}
/// @nodoc
class _$PaymentsDataCopyWithImpl<$Res>
    implements $PaymentsDataCopyWith<$Res> {
  _$PaymentsDataCopyWithImpl(this._self, this._then);

  final PaymentsData _self;
  final $Res Function(PaymentsData) _then;

/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nextPayment = freezed,Object? nextPaymentDate = freezed,Object? nextPaymentDateLabel = freezed,Object? nextPaymentNote = freezed,Object? method = null,Object? history = null,Object? failed = freezed,}) {
  return _then(_self.copyWith(
nextPayment: freezed == nextPayment ? _self.nextPayment : nextPayment // ignore: cast_nullable_to_non_nullable
as Money?,nextPaymentDate: freezed == nextPaymentDate ? _self.nextPaymentDate : nextPaymentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextPaymentDateLabel: freezed == nextPaymentDateLabel ? _self.nextPaymentDateLabel : nextPaymentDateLabel // ignore: cast_nullable_to_non_nullable
as String?,nextPaymentNote: freezed == nextPaymentNote ? _self.nextPaymentNote : nextPaymentNote // ignore: cast_nullable_to_non_nullable
as String?,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PaymentMethodInfo,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<PaymentRow>,failed: freezed == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as FailedPayment?,
  ));
}
/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get nextPayment {
    if (_self.nextPayment == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.nextPayment!, (value) {
    return _then(_self.copyWith(nextPayment: value));
  });
}/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentMethodInfoCopyWith<$Res> get method {
  
  return $PaymentMethodInfoCopyWith<$Res>(_self.method, (value) {
    return _then(_self.copyWith(method: value));
  });
}/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailedPaymentCopyWith<$Res>? get failed {
    if (_self.failed == null) {
    return null;
  }

  return $FailedPaymentCopyWith<$Res>(_self.failed!, (value) {
    return _then(_self.copyWith(failed: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _PaymentsData implements PaymentsData {
  const _PaymentsData({this.nextPayment, this.nextPaymentDate, this.nextPaymentDateLabel, this.nextPaymentNote, required this.method, required final  List<PaymentRow> history, this.failed}): _history = history;
  factory _PaymentsData.fromJson(Map<String, dynamic> json) => _$PaymentsDataFromJson(json);

@override final  Money? nextPayment;
@override final  DateTime? nextPaymentDate;
@override final  String? nextPaymentDateLabel;
@override final  String? nextPaymentNote;
@override final  PaymentMethodInfo method;
 final  List<PaymentRow> _history;
@override List<PaymentRow> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override final  FailedPayment? failed;

/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentsDataCopyWith<_PaymentsData> get copyWith => __$PaymentsDataCopyWithImpl<_PaymentsData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentsDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentsData&&(identical(other.nextPayment, nextPayment) || other.nextPayment == nextPayment)&&(identical(other.nextPaymentDate, nextPaymentDate) || other.nextPaymentDate == nextPaymentDate)&&(identical(other.nextPaymentDateLabel, nextPaymentDateLabel) || other.nextPaymentDateLabel == nextPaymentDateLabel)&&(identical(other.nextPaymentNote, nextPaymentNote) || other.nextPaymentNote == nextPaymentNote)&&(identical(other.method, method) || other.method == method)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.failed, failed) || other.failed == failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nextPayment,nextPaymentDate,nextPaymentDateLabel,nextPaymentNote,method,const DeepCollectionEquality().hash(_history),failed);

@override
String toString() {
  return 'PaymentsData(nextPayment: $nextPayment, nextPaymentDate: $nextPaymentDate, nextPaymentDateLabel: $nextPaymentDateLabel, nextPaymentNote: $nextPaymentNote, method: $method, history: $history, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$PaymentsDataCopyWith<$Res> implements $PaymentsDataCopyWith<$Res> {
  factory _$PaymentsDataCopyWith(_PaymentsData value, $Res Function(_PaymentsData) _then) = __$PaymentsDataCopyWithImpl;
@override @useResult
$Res call({
 Money? nextPayment, DateTime? nextPaymentDate, String? nextPaymentDateLabel, String? nextPaymentNote, PaymentMethodInfo method, List<PaymentRow> history, FailedPayment? failed
});


@override $MoneyCopyWith<$Res>? get nextPayment;@override $PaymentMethodInfoCopyWith<$Res> get method;@override $FailedPaymentCopyWith<$Res>? get failed;

}
/// @nodoc
class __$PaymentsDataCopyWithImpl<$Res>
    implements _$PaymentsDataCopyWith<$Res> {
  __$PaymentsDataCopyWithImpl(this._self, this._then);

  final _PaymentsData _self;
  final $Res Function(_PaymentsData) _then;

/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nextPayment = freezed,Object? nextPaymentDate = freezed,Object? nextPaymentDateLabel = freezed,Object? nextPaymentNote = freezed,Object? method = null,Object? history = null,Object? failed = freezed,}) {
  return _then(_PaymentsData(
nextPayment: freezed == nextPayment ? _self.nextPayment : nextPayment // ignore: cast_nullable_to_non_nullable
as Money?,nextPaymentDate: freezed == nextPaymentDate ? _self.nextPaymentDate : nextPaymentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextPaymentDateLabel: freezed == nextPaymentDateLabel ? _self.nextPaymentDateLabel : nextPaymentDateLabel // ignore: cast_nullable_to_non_nullable
as String?,nextPaymentNote: freezed == nextPaymentNote ? _self.nextPaymentNote : nextPaymentNote // ignore: cast_nullable_to_non_nullable
as String?,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PaymentMethodInfo,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<PaymentRow>,failed: freezed == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as FailedPayment?,
  ));
}

/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get nextPayment {
    if (_self.nextPayment == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.nextPayment!, (value) {
    return _then(_self.copyWith(nextPayment: value));
  });
}/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentMethodInfoCopyWith<$Res> get method {
  
  return $PaymentMethodInfoCopyWith<$Res>(_self.method, (value) {
    return _then(_self.copyWith(method: value));
  });
}/// Create a copy of PaymentsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailedPaymentCopyWith<$Res>? get failed {
    if (_self.failed == null) {
    return null;
  }

  return $FailedPaymentCopyWith<$Res>(_self.failed!, (value) {
    return _then(_self.copyWith(failed: value));
  });
}
}


/// @nodoc
mixin _$PaymentMethodInfo {

 String get kind; String get label; String? get brand; String? get last4; String? get expiryLabel;
/// Create a copy of PaymentMethodInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentMethodInfoCopyWith<PaymentMethodInfo> get copyWith => _$PaymentMethodInfoCopyWithImpl<PaymentMethodInfo>(this as PaymentMethodInfo, _$identity);

  /// Serializes this PaymentMethodInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentMethodInfo&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.label, label) || other.label == label)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.last4, last4) || other.last4 == last4)&&(identical(other.expiryLabel, expiryLabel) || other.expiryLabel == expiryLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,label,brand,last4,expiryLabel);

@override
String toString() {
  return 'PaymentMethodInfo(kind: $kind, label: $label, brand: $brand, last4: $last4, expiryLabel: $expiryLabel)';
}


}

/// @nodoc
abstract mixin class $PaymentMethodInfoCopyWith<$Res>  {
  factory $PaymentMethodInfoCopyWith(PaymentMethodInfo value, $Res Function(PaymentMethodInfo) _then) = _$PaymentMethodInfoCopyWithImpl;
@useResult
$Res call({
 String kind, String label, String? brand, String? last4, String? expiryLabel
});




}
/// @nodoc
class _$PaymentMethodInfoCopyWithImpl<$Res>
    implements $PaymentMethodInfoCopyWith<$Res> {
  _$PaymentMethodInfoCopyWithImpl(this._self, this._then);

  final PaymentMethodInfo _self;
  final $Res Function(PaymentMethodInfo) _then;

/// Create a copy of PaymentMethodInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? label = null,Object? brand = freezed,Object? last4 = freezed,Object? expiryLabel = freezed,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,last4: freezed == last4 ? _self.last4 : last4 // ignore: cast_nullable_to_non_nullable
as String?,expiryLabel: freezed == expiryLabel ? _self.expiryLabel : expiryLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PaymentMethodInfo implements PaymentMethodInfo {
  const _PaymentMethodInfo({required this.kind, required this.label, this.brand, this.last4, this.expiryLabel});
  factory _PaymentMethodInfo.fromJson(Map<String, dynamic> json) => _$PaymentMethodInfoFromJson(json);

@override final  String kind;
@override final  String label;
@override final  String? brand;
@override final  String? last4;
@override final  String? expiryLabel;

/// Create a copy of PaymentMethodInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentMethodInfoCopyWith<_PaymentMethodInfo> get copyWith => __$PaymentMethodInfoCopyWithImpl<_PaymentMethodInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentMethodInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentMethodInfo&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.label, label) || other.label == label)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.last4, last4) || other.last4 == last4)&&(identical(other.expiryLabel, expiryLabel) || other.expiryLabel == expiryLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,label,brand,last4,expiryLabel);

@override
String toString() {
  return 'PaymentMethodInfo(kind: $kind, label: $label, brand: $brand, last4: $last4, expiryLabel: $expiryLabel)';
}


}

/// @nodoc
abstract mixin class _$PaymentMethodInfoCopyWith<$Res> implements $PaymentMethodInfoCopyWith<$Res> {
  factory _$PaymentMethodInfoCopyWith(_PaymentMethodInfo value, $Res Function(_PaymentMethodInfo) _then) = __$PaymentMethodInfoCopyWithImpl;
@override @useResult
$Res call({
 String kind, String label, String? brand, String? last4, String? expiryLabel
});




}
/// @nodoc
class __$PaymentMethodInfoCopyWithImpl<$Res>
    implements _$PaymentMethodInfoCopyWith<$Res> {
  __$PaymentMethodInfoCopyWithImpl(this._self, this._then);

  final _PaymentMethodInfo _self;
  final $Res Function(_PaymentMethodInfo) _then;

/// Create a copy of PaymentMethodInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? label = null,Object? brand = freezed,Object? last4 = freezed,Object? expiryLabel = freezed,}) {
  return _then(_PaymentMethodInfo(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,last4: freezed == last4 ? _self.last4 : last4 // ignore: cast_nullable_to_non_nullable
as String?,expiryLabel: freezed == expiryLabel ? _self.expiryLabel : expiryLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PaymentRow {

 int get id; DateTime get takenOn; String get dateLabel; String get status; String get statusLabel; Money get amount; bool get moneyBack; String get description;
/// Create a copy of PaymentRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentRowCopyWith<PaymentRow> get copyWith => _$PaymentRowCopyWithImpl<PaymentRow>(this as PaymentRow, _$identity);

  /// Serializes this PaymentRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentRow&&(identical(other.id, id) || other.id == id)&&(identical(other.takenOn, takenOn) || other.takenOn == takenOn)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.moneyBack, moneyBack) || other.moneyBack == moneyBack)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,takenOn,dateLabel,status,statusLabel,amount,moneyBack,description);

@override
String toString() {
  return 'PaymentRow(id: $id, takenOn: $takenOn, dateLabel: $dateLabel, status: $status, statusLabel: $statusLabel, amount: $amount, moneyBack: $moneyBack, description: $description)';
}


}

/// @nodoc
abstract mixin class $PaymentRowCopyWith<$Res>  {
  factory $PaymentRowCopyWith(PaymentRow value, $Res Function(PaymentRow) _then) = _$PaymentRowCopyWithImpl;
@useResult
$Res call({
 int id, DateTime takenOn, String dateLabel, String status, String statusLabel, Money amount, bool moneyBack, String description
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$PaymentRowCopyWithImpl<$Res>
    implements $PaymentRowCopyWith<$Res> {
  _$PaymentRowCopyWithImpl(this._self, this._then);

  final PaymentRow _self;
  final $Res Function(PaymentRow) _then;

/// Create a copy of PaymentRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? takenOn = null,Object? dateLabel = null,Object? status = null,Object? statusLabel = null,Object? amount = null,Object? moneyBack = null,Object? description = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,takenOn: null == takenOn ? _self.takenOn : takenOn // ignore: cast_nullable_to_non_nullable
as DateTime,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,moneyBack: null == moneyBack ? _self.moneyBack : moneyBack // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of PaymentRow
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

class _PaymentRow implements PaymentRow {
  const _PaymentRow({required this.id, required this.takenOn, required this.dateLabel, required this.status, required this.statusLabel, required this.amount, required this.moneyBack, required this.description});
  factory _PaymentRow.fromJson(Map<String, dynamic> json) => _$PaymentRowFromJson(json);

@override final  int id;
@override final  DateTime takenOn;
@override final  String dateLabel;
@override final  String status;
@override final  String statusLabel;
@override final  Money amount;
@override final  bool moneyBack;
@override final  String description;

/// Create a copy of PaymentRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentRowCopyWith<_PaymentRow> get copyWith => __$PaymentRowCopyWithImpl<_PaymentRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentRow&&(identical(other.id, id) || other.id == id)&&(identical(other.takenOn, takenOn) || other.takenOn == takenOn)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.moneyBack, moneyBack) || other.moneyBack == moneyBack)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,takenOn,dateLabel,status,statusLabel,amount,moneyBack,description);

@override
String toString() {
  return 'PaymentRow(id: $id, takenOn: $takenOn, dateLabel: $dateLabel, status: $status, statusLabel: $statusLabel, amount: $amount, moneyBack: $moneyBack, description: $description)';
}


}

/// @nodoc
abstract mixin class _$PaymentRowCopyWith<$Res> implements $PaymentRowCopyWith<$Res> {
  factory _$PaymentRowCopyWith(_PaymentRow value, $Res Function(_PaymentRow) _then) = __$PaymentRowCopyWithImpl;
@override @useResult
$Res call({
 int id, DateTime takenOn, String dateLabel, String status, String statusLabel, Money amount, bool moneyBack, String description
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$PaymentRowCopyWithImpl<$Res>
    implements _$PaymentRowCopyWith<$Res> {
  __$PaymentRowCopyWithImpl(this._self, this._then);

  final _PaymentRow _self;
  final $Res Function(_PaymentRow) _then;

/// Create a copy of PaymentRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? takenOn = null,Object? dateLabel = null,Object? status = null,Object? statusLabel = null,Object? amount = null,Object? moneyBack = null,Object? description = null,}) {
  return _then(_PaymentRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,takenOn: null == takenOn ? _self.takenOn : takenOn // ignore: cast_nullable_to_non_nullable
as DateTime,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,moneyBack: null == moneyBack ? _self.moneyBack : moneyBack // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of PaymentRow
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
mixin _$RetryResult {

 PaymentRow get paid; String get message;
/// Create a copy of RetryResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RetryResultCopyWith<RetryResult> get copyWith => _$RetryResultCopyWithImpl<RetryResult>(this as RetryResult, _$identity);

  /// Serializes this RetryResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RetryResult&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paid,message);

@override
String toString() {
  return 'RetryResult(paid: $paid, message: $message)';
}


}

/// @nodoc
abstract mixin class $RetryResultCopyWith<$Res>  {
  factory $RetryResultCopyWith(RetryResult value, $Res Function(RetryResult) _then) = _$RetryResultCopyWithImpl;
@useResult
$Res call({
 PaymentRow paid, String message
});


$PaymentRowCopyWith<$Res> get paid;

}
/// @nodoc
class _$RetryResultCopyWithImpl<$Res>
    implements $RetryResultCopyWith<$Res> {
  _$RetryResultCopyWithImpl(this._self, this._then);

  final RetryResult _self;
  final $Res Function(RetryResult) _then;

/// Create a copy of RetryResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paid = null,Object? message = null,}) {
  return _then(_self.copyWith(
paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as PaymentRow,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of RetryResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentRowCopyWith<$Res> get paid {
  
  return $PaymentRowCopyWith<$Res>(_self.paid, (value) {
    return _then(_self.copyWith(paid: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _RetryResult implements RetryResult {
  const _RetryResult({required this.paid, required this.message});
  factory _RetryResult.fromJson(Map<String, dynamic> json) => _$RetryResultFromJson(json);

@override final  PaymentRow paid;
@override final  String message;

/// Create a copy of RetryResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RetryResultCopyWith<_RetryResult> get copyWith => __$RetryResultCopyWithImpl<_RetryResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RetryResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetryResult&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paid,message);

@override
String toString() {
  return 'RetryResult(paid: $paid, message: $message)';
}


}

/// @nodoc
abstract mixin class _$RetryResultCopyWith<$Res> implements $RetryResultCopyWith<$Res> {
  factory _$RetryResultCopyWith(_RetryResult value, $Res Function(_RetryResult) _then) = __$RetryResultCopyWithImpl;
@override @useResult
$Res call({
 PaymentRow paid, String message
});


@override $PaymentRowCopyWith<$Res> get paid;

}
/// @nodoc
class __$RetryResultCopyWithImpl<$Res>
    implements _$RetryResultCopyWith<$Res> {
  __$RetryResultCopyWithImpl(this._self, this._then);

  final _RetryResult _self;
  final $Res Function(_RetryResult) _then;

/// Create a copy of RetryResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paid = null,Object? message = null,}) {
  return _then(_RetryResult(
paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as PaymentRow,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of RetryResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentRowCopyWith<$Res> get paid {
  
  return $PaymentRowCopyWith<$Res>(_self.paid, (value) {
    return _then(_self.copyWith(paid: value));
  });
}
}

// dart format on
