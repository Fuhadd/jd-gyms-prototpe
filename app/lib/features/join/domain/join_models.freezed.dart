// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Plan {

 String get id; String get name; Money get price; String get priceLabel; String get tagline; List<String> get features; List<String> get excluded; bool get allGyms; bool get joinableInApp;
/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanCopyWith<Plan> get copyWith => _$PlanCopyWithImpl<Plan>(this as Plan, _$identity);

  /// Serializes this Plan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plan&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.priceLabel, priceLabel) || other.priceLabel == priceLabel)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&const DeepCollectionEquality().equals(other.features, features)&&const DeepCollectionEquality().equals(other.excluded, excluded)&&(identical(other.allGyms, allGyms) || other.allGyms == allGyms)&&(identical(other.joinableInApp, joinableInApp) || other.joinableInApp == joinableInApp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,price,priceLabel,tagline,const DeepCollectionEquality().hash(features),const DeepCollectionEquality().hash(excluded),allGyms,joinableInApp);

@override
String toString() {
  return 'Plan(id: $id, name: $name, price: $price, priceLabel: $priceLabel, tagline: $tagline, features: $features, excluded: $excluded, allGyms: $allGyms, joinableInApp: $joinableInApp)';
}


}

/// @nodoc
abstract mixin class $PlanCopyWith<$Res>  {
  factory $PlanCopyWith(Plan value, $Res Function(Plan) _then) = _$PlanCopyWithImpl;
@useResult
$Res call({
 String id, String name, Money price, String priceLabel, String tagline, List<String> features, List<String> excluded, bool allGyms, bool joinableInApp
});


$MoneyCopyWith<$Res> get price;

}
/// @nodoc
class _$PlanCopyWithImpl<$Res>
    implements $PlanCopyWith<$Res> {
  _$PlanCopyWithImpl(this._self, this._then);

  final Plan _self;
  final $Res Function(Plan) _then;

/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? price = null,Object? priceLabel = null,Object? tagline = null,Object? features = null,Object? excluded = null,Object? allGyms = null,Object? joinableInApp = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,priceLabel: null == priceLabel ? _self.priceLabel : priceLabel // ignore: cast_nullable_to_non_nullable
as String,tagline: null == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as List<String>,excluded: null == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as List<String>,allGyms: null == allGyms ? _self.allGyms : allGyms // ignore: cast_nullable_to_non_nullable
as bool,joinableInApp: null == joinableInApp ? _self.joinableInApp : joinableInApp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _Plan implements Plan {
  const _Plan({required this.id, required this.name, required this.price, required this.priceLabel, required this.tagline, required final  List<String> features, final  List<String> excluded = const <String>[], required this.allGyms, required this.joinableInApp}): _features = features,_excluded = excluded;
  factory _Plan.fromJson(Map<String, dynamic> json) => _$PlanFromJson(json);

@override final  String id;
@override final  String name;
@override final  Money price;
@override final  String priceLabel;
@override final  String tagline;
 final  List<String> _features;
@override List<String> get features {
  if (_features is EqualUnmodifiableListView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_features);
}

 final  List<String> _excluded;
@override@JsonKey() List<String> get excluded {
  if (_excluded is EqualUnmodifiableListView) return _excluded;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_excluded);
}

@override final  bool allGyms;
@override final  bool joinableInApp;

/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanCopyWith<_Plan> get copyWith => __$PlanCopyWithImpl<_Plan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Plan&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.priceLabel, priceLabel) || other.priceLabel == priceLabel)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&const DeepCollectionEquality().equals(other._features, _features)&&const DeepCollectionEquality().equals(other._excluded, _excluded)&&(identical(other.allGyms, allGyms) || other.allGyms == allGyms)&&(identical(other.joinableInApp, joinableInApp) || other.joinableInApp == joinableInApp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,price,priceLabel,tagline,const DeepCollectionEquality().hash(_features),const DeepCollectionEquality().hash(_excluded),allGyms,joinableInApp);

@override
String toString() {
  return 'Plan(id: $id, name: $name, price: $price, priceLabel: $priceLabel, tagline: $tagline, features: $features, excluded: $excluded, allGyms: $allGyms, joinableInApp: $joinableInApp)';
}


}

/// @nodoc
abstract mixin class _$PlanCopyWith<$Res> implements $PlanCopyWith<$Res> {
  factory _$PlanCopyWith(_Plan value, $Res Function(_Plan) _then) = __$PlanCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, Money price, String priceLabel, String tagline, List<String> features, List<String> excluded, bool allGyms, bool joinableInApp
});


@override $MoneyCopyWith<$Res> get price;

}
/// @nodoc
class __$PlanCopyWithImpl<$Res>
    implements _$PlanCopyWith<$Res> {
  __$PlanCopyWithImpl(this._self, this._then);

  final _Plan _self;
  final $Res Function(_Plan) _then;

/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? price = null,Object? priceLabel = null,Object? tagline = null,Object? features = null,Object? excluded = null,Object? allGyms = null,Object? joinableInApp = null,}) {
  return _then(_Plan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,priceLabel: null == priceLabel ? _self.priceLabel : priceLabel // ignore: cast_nullable_to_non_nullable
as String,tagline: null == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as List<String>,excluded: null == excluded ? _self._excluded : excluded // ignore: cast_nullable_to_non_nullable
as List<String>,allGyms: null == allGyms ? _self.allGyms : allGyms // ignore: cast_nullable_to_non_nullable
as bool,joinableInApp: null == joinableInApp ? _self.joinableInApp : joinableInApp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}

/// @nodoc
mixin _$JoinDraft {

 String get gymId; String get gymTown; Plan? get plan; String get fullName; String get email; String get mobile; DateTime? get dateOfBirth; bool get marketingOptIn;/// Field errors sent back by the server, shown on About you.
 Map<String, String> get fieldErrors;
/// Create a copy of JoinDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinDraftCopyWith<JoinDraft> get copyWith => _$JoinDraftCopyWithImpl<JoinDraft>(this as JoinDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinDraft&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.gymTown, gymTown) || other.gymTown == gymTown)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.marketingOptIn, marketingOptIn) || other.marketingOptIn == marketingOptIn)&&const DeepCollectionEquality().equals(other.fieldErrors, fieldErrors));
}


@override
int get hashCode => Object.hash(runtimeType,gymId,gymTown,plan,fullName,email,mobile,dateOfBirth,marketingOptIn,const DeepCollectionEquality().hash(fieldErrors));

@override
String toString() {
  return 'JoinDraft(gymId: $gymId, gymTown: $gymTown, plan: $plan, fullName: $fullName, email: $email, mobile: $mobile, dateOfBirth: $dateOfBirth, marketingOptIn: $marketingOptIn, fieldErrors: $fieldErrors)';
}


}

/// @nodoc
abstract mixin class $JoinDraftCopyWith<$Res>  {
  factory $JoinDraftCopyWith(JoinDraft value, $Res Function(JoinDraft) _then) = _$JoinDraftCopyWithImpl;
@useResult
$Res call({
 String gymId, String gymTown, Plan? plan, String fullName, String email, String mobile, DateTime? dateOfBirth, bool marketingOptIn, Map<String, String> fieldErrors
});


$PlanCopyWith<$Res>? get plan;

}
/// @nodoc
class _$JoinDraftCopyWithImpl<$Res>
    implements $JoinDraftCopyWith<$Res> {
  _$JoinDraftCopyWithImpl(this._self, this._then);

  final JoinDraft _self;
  final $Res Function(JoinDraft) _then;

/// Create a copy of JoinDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gymId = null,Object? gymTown = null,Object? plan = freezed,Object? fullName = null,Object? email = null,Object? mobile = null,Object? dateOfBirth = freezed,Object? marketingOptIn = null,Object? fieldErrors = null,}) {
  return _then(_self.copyWith(
gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,gymTown: null == gymTown ? _self.gymTown : gymTown // ignore: cast_nullable_to_non_nullable
as String,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as Plan?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,mobile: null == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime?,marketingOptIn: null == marketingOptIn ? _self.marketingOptIn : marketingOptIn // ignore: cast_nullable_to_non_nullable
as bool,fieldErrors: null == fieldErrors ? _self.fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}
/// Create a copy of JoinDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $PlanCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}



/// @nodoc


class _JoinDraft implements JoinDraft {
  const _JoinDraft({this.gymId = 'wigan', this.gymTown = 'Wigan', this.plan, this.fullName = '', this.email = '', this.mobile = '', this.dateOfBirth, this.marketingOptIn = true, final  Map<String, String> fieldErrors = const <String, String>{}}): _fieldErrors = fieldErrors;
  

@override@JsonKey() final  String gymId;
@override@JsonKey() final  String gymTown;
@override final  Plan? plan;
@override@JsonKey() final  String fullName;
@override@JsonKey() final  String email;
@override@JsonKey() final  String mobile;
@override final  DateTime? dateOfBirth;
@override@JsonKey() final  bool marketingOptIn;
/// Field errors sent back by the server, shown on About you.
 final  Map<String, String> _fieldErrors;
/// Field errors sent back by the server, shown on About you.
@override@JsonKey() Map<String, String> get fieldErrors {
  if (_fieldErrors is EqualUnmodifiableMapView) return _fieldErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fieldErrors);
}


/// Create a copy of JoinDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinDraftCopyWith<_JoinDraft> get copyWith => __$JoinDraftCopyWithImpl<_JoinDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinDraft&&(identical(other.gymId, gymId) || other.gymId == gymId)&&(identical(other.gymTown, gymTown) || other.gymTown == gymTown)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.marketingOptIn, marketingOptIn) || other.marketingOptIn == marketingOptIn)&&const DeepCollectionEquality().equals(other._fieldErrors, _fieldErrors));
}


@override
int get hashCode => Object.hash(runtimeType,gymId,gymTown,plan,fullName,email,mobile,dateOfBirth,marketingOptIn,const DeepCollectionEquality().hash(_fieldErrors));

@override
String toString() {
  return 'JoinDraft(gymId: $gymId, gymTown: $gymTown, plan: $plan, fullName: $fullName, email: $email, mobile: $mobile, dateOfBirth: $dateOfBirth, marketingOptIn: $marketingOptIn, fieldErrors: $fieldErrors)';
}


}

/// @nodoc
abstract mixin class _$JoinDraftCopyWith<$Res> implements $JoinDraftCopyWith<$Res> {
  factory _$JoinDraftCopyWith(_JoinDraft value, $Res Function(_JoinDraft) _then) = __$JoinDraftCopyWithImpl;
@override @useResult
$Res call({
 String gymId, String gymTown, Plan? plan, String fullName, String email, String mobile, DateTime? dateOfBirth, bool marketingOptIn, Map<String, String> fieldErrors
});


@override $PlanCopyWith<$Res>? get plan;

}
/// @nodoc
class __$JoinDraftCopyWithImpl<$Res>
    implements _$JoinDraftCopyWith<$Res> {
  __$JoinDraftCopyWithImpl(this._self, this._then);

  final _JoinDraft _self;
  final $Res Function(_JoinDraft) _then;

/// Create a copy of JoinDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gymId = null,Object? gymTown = null,Object? plan = freezed,Object? fullName = null,Object? email = null,Object? mobile = null,Object? dateOfBirth = freezed,Object? marketingOptIn = null,Object? fieldErrors = null,}) {
  return _then(_JoinDraft(
gymId: null == gymId ? _self.gymId : gymId // ignore: cast_nullable_to_non_nullable
as String,gymTown: null == gymTown ? _self.gymTown : gymTown // ignore: cast_nullable_to_non_nullable
as String,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as Plan?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,mobile: null == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime?,marketingOptIn: null == marketingOptIn ? _self.marketingOptIn : marketingOptIn // ignore: cast_nullable_to_non_nullable
as bool,fieldErrors: null == fieldErrors ? _self._fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

/// Create a copy of JoinDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $PlanCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// @nodoc
mixin _$JoinResult {

 String get memberNumber; String get planName; String get homeGym; Money get paidToday; Money get nextPayment; DateTime get nextPaymentDate; String get nextPaymentLabel;
/// Create a copy of JoinResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinResultCopyWith<JoinResult> get copyWith => _$JoinResultCopyWithImpl<JoinResult>(this as JoinResult, _$identity);

  /// Serializes this JoinResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinResult&&(identical(other.memberNumber, memberNumber) || other.memberNumber == memberNumber)&&(identical(other.planName, planName) || other.planName == planName)&&(identical(other.homeGym, homeGym) || other.homeGym == homeGym)&&(identical(other.paidToday, paidToday) || other.paidToday == paidToday)&&(identical(other.nextPayment, nextPayment) || other.nextPayment == nextPayment)&&(identical(other.nextPaymentDate, nextPaymentDate) || other.nextPaymentDate == nextPaymentDate)&&(identical(other.nextPaymentLabel, nextPaymentLabel) || other.nextPaymentLabel == nextPaymentLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberNumber,planName,homeGym,paidToday,nextPayment,nextPaymentDate,nextPaymentLabel);

@override
String toString() {
  return 'JoinResult(memberNumber: $memberNumber, planName: $planName, homeGym: $homeGym, paidToday: $paidToday, nextPayment: $nextPayment, nextPaymentDate: $nextPaymentDate, nextPaymentLabel: $nextPaymentLabel)';
}


}

/// @nodoc
abstract mixin class $JoinResultCopyWith<$Res>  {
  factory $JoinResultCopyWith(JoinResult value, $Res Function(JoinResult) _then) = _$JoinResultCopyWithImpl;
@useResult
$Res call({
 String memberNumber, String planName, String homeGym, Money paidToday, Money nextPayment, DateTime nextPaymentDate, String nextPaymentLabel
});


$MoneyCopyWith<$Res> get paidToday;$MoneyCopyWith<$Res> get nextPayment;

}
/// @nodoc
class _$JoinResultCopyWithImpl<$Res>
    implements $JoinResultCopyWith<$Res> {
  _$JoinResultCopyWithImpl(this._self, this._then);

  final JoinResult _self;
  final $Res Function(JoinResult) _then;

/// Create a copy of JoinResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberNumber = null,Object? planName = null,Object? homeGym = null,Object? paidToday = null,Object? nextPayment = null,Object? nextPaymentDate = null,Object? nextPaymentLabel = null,}) {
  return _then(_self.copyWith(
memberNumber: null == memberNumber ? _self.memberNumber : memberNumber // ignore: cast_nullable_to_non_nullable
as String,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,homeGym: null == homeGym ? _self.homeGym : homeGym // ignore: cast_nullable_to_non_nullable
as String,paidToday: null == paidToday ? _self.paidToday : paidToday // ignore: cast_nullable_to_non_nullable
as Money,nextPayment: null == nextPayment ? _self.nextPayment : nextPayment // ignore: cast_nullable_to_non_nullable
as Money,nextPaymentDate: null == nextPaymentDate ? _self.nextPaymentDate : nextPaymentDate // ignore: cast_nullable_to_non_nullable
as DateTime,nextPaymentLabel: null == nextPaymentLabel ? _self.nextPaymentLabel : nextPaymentLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of JoinResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get paidToday {
  
  return $MoneyCopyWith<$Res>(_self.paidToday, (value) {
    return _then(_self.copyWith(paidToday: value));
  });
}/// Create a copy of JoinResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get nextPayment {
  
  return $MoneyCopyWith<$Res>(_self.nextPayment, (value) {
    return _then(_self.copyWith(nextPayment: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _JoinResult implements JoinResult {
  const _JoinResult({required this.memberNumber, required this.planName, required this.homeGym, required this.paidToday, required this.nextPayment, required this.nextPaymentDate, required this.nextPaymentLabel});
  factory _JoinResult.fromJson(Map<String, dynamic> json) => _$JoinResultFromJson(json);

@override final  String memberNumber;
@override final  String planName;
@override final  String homeGym;
@override final  Money paidToday;
@override final  Money nextPayment;
@override final  DateTime nextPaymentDate;
@override final  String nextPaymentLabel;

/// Create a copy of JoinResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinResultCopyWith<_JoinResult> get copyWith => __$JoinResultCopyWithImpl<_JoinResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinResult&&(identical(other.memberNumber, memberNumber) || other.memberNumber == memberNumber)&&(identical(other.planName, planName) || other.planName == planName)&&(identical(other.homeGym, homeGym) || other.homeGym == homeGym)&&(identical(other.paidToday, paidToday) || other.paidToday == paidToday)&&(identical(other.nextPayment, nextPayment) || other.nextPayment == nextPayment)&&(identical(other.nextPaymentDate, nextPaymentDate) || other.nextPaymentDate == nextPaymentDate)&&(identical(other.nextPaymentLabel, nextPaymentLabel) || other.nextPaymentLabel == nextPaymentLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberNumber,planName,homeGym,paidToday,nextPayment,nextPaymentDate,nextPaymentLabel);

@override
String toString() {
  return 'JoinResult(memberNumber: $memberNumber, planName: $planName, homeGym: $homeGym, paidToday: $paidToday, nextPayment: $nextPayment, nextPaymentDate: $nextPaymentDate, nextPaymentLabel: $nextPaymentLabel)';
}


}

/// @nodoc
abstract mixin class _$JoinResultCopyWith<$Res> implements $JoinResultCopyWith<$Res> {
  factory _$JoinResultCopyWith(_JoinResult value, $Res Function(_JoinResult) _then) = __$JoinResultCopyWithImpl;
@override @useResult
$Res call({
 String memberNumber, String planName, String homeGym, Money paidToday, Money nextPayment, DateTime nextPaymentDate, String nextPaymentLabel
});


@override $MoneyCopyWith<$Res> get paidToday;@override $MoneyCopyWith<$Res> get nextPayment;

}
/// @nodoc
class __$JoinResultCopyWithImpl<$Res>
    implements _$JoinResultCopyWith<$Res> {
  __$JoinResultCopyWithImpl(this._self, this._then);

  final _JoinResult _self;
  final $Res Function(_JoinResult) _then;

/// Create a copy of JoinResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberNumber = null,Object? planName = null,Object? homeGym = null,Object? paidToday = null,Object? nextPayment = null,Object? nextPaymentDate = null,Object? nextPaymentLabel = null,}) {
  return _then(_JoinResult(
memberNumber: null == memberNumber ? _self.memberNumber : memberNumber // ignore: cast_nullable_to_non_nullable
as String,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,homeGym: null == homeGym ? _self.homeGym : homeGym // ignore: cast_nullable_to_non_nullable
as String,paidToday: null == paidToday ? _self.paidToday : paidToday // ignore: cast_nullable_to_non_nullable
as Money,nextPayment: null == nextPayment ? _self.nextPayment : nextPayment // ignore: cast_nullable_to_non_nullable
as Money,nextPaymentDate: null == nextPaymentDate ? _self.nextPaymentDate : nextPaymentDate // ignore: cast_nullable_to_non_nullable
as DateTime,nextPaymentLabel: null == nextPaymentLabel ? _self.nextPaymentLabel : nextPaymentLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of JoinResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get paidToday {
  
  return $MoneyCopyWith<$Res>(_self.paidToday, (value) {
    return _then(_self.copyWith(paidToday: value));
  });
}/// Create a copy of JoinResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get nextPayment {
  
  return $MoneyCopyWith<$Res>(_self.nextPayment, (value) {
    return _then(_self.copyWith(nextPayment: value));
  });
}
}

// dart format on
