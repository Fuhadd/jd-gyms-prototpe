// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Conversation {

 String get title; String get status; List<String> get topics; List<SupportMessage> get messages;
/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationCopyWith<Conversation> get copyWith => _$ConversationCopyWithImpl<Conversation>(this as Conversation, _$identity);

  /// Serializes this Conversation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Conversation&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.topics, topics)&&const DeepCollectionEquality().equals(other.messages, messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,status,const DeepCollectionEquality().hash(topics),const DeepCollectionEquality().hash(messages));

@override
String toString() {
  return 'Conversation(title: $title, status: $status, topics: $topics, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $ConversationCopyWith<$Res>  {
  factory $ConversationCopyWith(Conversation value, $Res Function(Conversation) _then) = _$ConversationCopyWithImpl;
@useResult
$Res call({
 String title, String status, List<String> topics, List<SupportMessage> messages
});




}
/// @nodoc
class _$ConversationCopyWithImpl<$Res>
    implements $ConversationCopyWith<$Res> {
  _$ConversationCopyWithImpl(this._self, this._then);

  final Conversation _self;
  final $Res Function(Conversation) _then;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? status = null,Object? topics = null,Object? messages = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,topics: null == topics ? _self.topics : topics // ignore: cast_nullable_to_non_nullable
as List<String>,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<SupportMessage>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Conversation implements Conversation {
  const _Conversation({required this.title, required this.status, required final  List<String> topics, required final  List<SupportMessage> messages}): _topics = topics,_messages = messages;
  factory _Conversation.fromJson(Map<String, dynamic> json) => _$ConversationFromJson(json);

@override final  String title;
@override final  String status;
 final  List<String> _topics;
@override List<String> get topics {
  if (_topics is EqualUnmodifiableListView) return _topics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topics);
}

 final  List<SupportMessage> _messages;
@override List<SupportMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationCopyWith<_Conversation> get copyWith => __$ConversationCopyWithImpl<_Conversation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConversationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Conversation&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._topics, _topics)&&const DeepCollectionEquality().equals(other._messages, _messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,status,const DeepCollectionEquality().hash(_topics),const DeepCollectionEquality().hash(_messages));

@override
String toString() {
  return 'Conversation(title: $title, status: $status, topics: $topics, messages: $messages)';
}


}

/// @nodoc
abstract mixin class _$ConversationCopyWith<$Res> implements $ConversationCopyWith<$Res> {
  factory _$ConversationCopyWith(_Conversation value, $Res Function(_Conversation) _then) = __$ConversationCopyWithImpl;
@override @useResult
$Res call({
 String title, String status, List<String> topics, List<SupportMessage> messages
});




}
/// @nodoc
class __$ConversationCopyWithImpl<$Res>
    implements _$ConversationCopyWith<$Res> {
  __$ConversationCopyWithImpl(this._self, this._then);

  final _Conversation _self;
  final $Res Function(_Conversation) _then;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? status = null,Object? topics = null,Object? messages = null,}) {
  return _then(_Conversation(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,topics: null == topics ? _self._topics : topics // ignore: cast_nullable_to_non_nullable
as List<String>,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<SupportMessage>,
  ));
}


}


/// @nodoc
mixin _$SupportMessage {

 int get id; String get sender; String get text; Map<String, dynamic>? get card; DateTime get createdAt; String get timeLabel;
/// Create a copy of SupportMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportMessageCopyWith<SupportMessage> get copyWith => _$SupportMessageCopyWithImpl<SupportMessage>(this as SupportMessage, _$identity);

  /// Serializes this SupportMessage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.card, card)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sender,text,const DeepCollectionEquality().hash(card),createdAt,timeLabel);

@override
String toString() {
  return 'SupportMessage(id: $id, sender: $sender, text: $text, card: $card, createdAt: $createdAt, timeLabel: $timeLabel)';
}


}

/// @nodoc
abstract mixin class $SupportMessageCopyWith<$Res>  {
  factory $SupportMessageCopyWith(SupportMessage value, $Res Function(SupportMessage) _then) = _$SupportMessageCopyWithImpl;
@useResult
$Res call({
 int id, String sender, String text, Map<String, dynamic>? card, DateTime createdAt, String timeLabel
});




}
/// @nodoc
class _$SupportMessageCopyWithImpl<$Res>
    implements $SupportMessageCopyWith<$Res> {
  _$SupportMessageCopyWithImpl(this._self, this._then);

  final SupportMessage _self;
  final $Res Function(SupportMessage) _then;

/// Create a copy of SupportMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sender = null,Object? text = null,Object? card = freezed,Object? createdAt = null,Object? timeLabel = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,card: freezed == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _SupportMessage implements SupportMessage {
  const _SupportMessage({required this.id, required this.sender, required this.text, final  Map<String, dynamic>? card, required this.createdAt, required this.timeLabel}): _card = card;
  factory _SupportMessage.fromJson(Map<String, dynamic> json) => _$SupportMessageFromJson(json);

@override final  int id;
@override final  String sender;
@override final  String text;
 final  Map<String, dynamic>? _card;
@override Map<String, dynamic>? get card {
  final value = _card;
  if (value == null) return null;
  if (_card is EqualUnmodifiableMapView) return _card;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  DateTime createdAt;
@override final  String timeLabel;

/// Create a copy of SupportMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportMessageCopyWith<_SupportMessage> get copyWith => __$SupportMessageCopyWithImpl<_SupportMessage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportMessageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other._card, _card)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sender,text,const DeepCollectionEquality().hash(_card),createdAt,timeLabel);

@override
String toString() {
  return 'SupportMessage(id: $id, sender: $sender, text: $text, card: $card, createdAt: $createdAt, timeLabel: $timeLabel)';
}


}

/// @nodoc
abstract mixin class _$SupportMessageCopyWith<$Res> implements $SupportMessageCopyWith<$Res> {
  factory _$SupportMessageCopyWith(_SupportMessage value, $Res Function(_SupportMessage) _then) = __$SupportMessageCopyWithImpl;
@override @useResult
$Res call({
 int id, String sender, String text, Map<String, dynamic>? card, DateTime createdAt, String timeLabel
});




}
/// @nodoc
class __$SupportMessageCopyWithImpl<$Res>
    implements _$SupportMessageCopyWith<$Res> {
  __$SupportMessageCopyWithImpl(this._self, this._then);

  final _SupportMessage _self;
  final $Res Function(_SupportMessage) _then;

/// Create a copy of SupportMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sender = null,Object? text = null,Object? card = freezed,Object? createdAt = null,Object? timeLabel = null,}) {
  return _then(_SupportMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,card: freezed == card ? _self._card : card // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SendResult {

 List<SupportMessage> get messages;
/// Create a copy of SendResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendResultCopyWith<SendResult> get copyWith => _$SendResultCopyWithImpl<SendResult>(this as SendResult, _$identity);

  /// Serializes this SendResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendResult&&const DeepCollectionEquality().equals(other.messages, messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(messages));

@override
String toString() {
  return 'SendResult(messages: $messages)';
}


}

/// @nodoc
abstract mixin class $SendResultCopyWith<$Res>  {
  factory $SendResultCopyWith(SendResult value, $Res Function(SendResult) _then) = _$SendResultCopyWithImpl;
@useResult
$Res call({
 List<SupportMessage> messages
});




}
/// @nodoc
class _$SendResultCopyWithImpl<$Res>
    implements $SendResultCopyWith<$Res> {
  _$SendResultCopyWithImpl(this._self, this._then);

  final SendResult _self;
  final $Res Function(SendResult) _then;

/// Create a copy of SendResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,}) {
  return _then(_self.copyWith(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<SupportMessage>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _SendResult implements SendResult {
  const _SendResult({required final  List<SupportMessage> messages}): _messages = messages;
  factory _SendResult.fromJson(Map<String, dynamic> json) => _$SendResultFromJson(json);

 final  List<SupportMessage> _messages;
@override List<SupportMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of SendResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendResultCopyWith<_SendResult> get copyWith => __$SendResultCopyWithImpl<_SendResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SendResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendResult&&const DeepCollectionEquality().equals(other._messages, _messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages));

@override
String toString() {
  return 'SendResult(messages: $messages)';
}


}

/// @nodoc
abstract mixin class _$SendResultCopyWith<$Res> implements $SendResultCopyWith<$Res> {
  factory _$SendResultCopyWith(_SendResult value, $Res Function(_SendResult) _then) = __$SendResultCopyWithImpl;
@override @useResult
$Res call({
 List<SupportMessage> messages
});




}
/// @nodoc
class __$SendResultCopyWithImpl<$Res>
    implements _$SendResultCopyWith<$Res> {
  __$SendResultCopyWithImpl(this._self, this._then);

  final _SendResult _self;
  final $Res Function(_SendResult) _then;

/// Create a copy of SendResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,}) {
  return _then(_SendResult(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<SupportMessage>,
  ));
}


}


/// @nodoc
mixin _$Article {

 String get id; String get category; String get title; String get body; bool get top;
/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleCopyWith<Article> get copyWith => _$ArticleCopyWithImpl<Article>(this as Article, _$identity);

  /// Serializes this Article to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Article&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.top, top) || other.top == top));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,category,title,body,top);

@override
String toString() {
  return 'Article(id: $id, category: $category, title: $title, body: $body, top: $top)';
}


}

/// @nodoc
abstract mixin class $ArticleCopyWith<$Res>  {
  factory $ArticleCopyWith(Article value, $Res Function(Article) _then) = _$ArticleCopyWithImpl;
@useResult
$Res call({
 String id, String category, String title, String body, bool top
});




}
/// @nodoc
class _$ArticleCopyWithImpl<$Res>
    implements $ArticleCopyWith<$Res> {
  _$ArticleCopyWithImpl(this._self, this._then);

  final Article _self;
  final $Res Function(Article) _then;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? title = null,Object? body = null,Object? top = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,top: null == top ? _self.top : top // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Article implements Article {
  const _Article({required this.id, required this.category, required this.title, required this.body, required this.top});
  factory _Article.fromJson(Map<String, dynamic> json) => _$ArticleFromJson(json);

@override final  String id;
@override final  String category;
@override final  String title;
@override final  String body;
@override final  bool top;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleCopyWith<_Article> get copyWith => __$ArticleCopyWithImpl<_Article>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Article&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.top, top) || other.top == top));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,category,title,body,top);

@override
String toString() {
  return 'Article(id: $id, category: $category, title: $title, body: $body, top: $top)';
}


}

/// @nodoc
abstract mixin class _$ArticleCopyWith<$Res> implements $ArticleCopyWith<$Res> {
  factory _$ArticleCopyWith(_Article value, $Res Function(_Article) _then) = __$ArticleCopyWithImpl;
@override @useResult
$Res call({
 String id, String category, String title, String body, bool top
});




}
/// @nodoc
class __$ArticleCopyWithImpl<$Res>
    implements _$ArticleCopyWith<$Res> {
  __$ArticleCopyWithImpl(this._self, this._then);

  final _Article _self;
  final $Res Function(_Article) _then;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? title = null,Object? body = null,Object? top = null,}) {
  return _then(_Article(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,top: null == top ? _self.top : top // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Received {

 int get id; String get message;
/// Create a copy of Received
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceivedCopyWith<Received> get copyWith => _$ReceivedCopyWithImpl<Received>(this as Received, _$identity);

  /// Serializes this Received to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Received&&(identical(other.id, id) || other.id == id)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,message);

@override
String toString() {
  return 'Received(id: $id, message: $message)';
}


}

/// @nodoc
abstract mixin class $ReceivedCopyWith<$Res>  {
  factory $ReceivedCopyWith(Received value, $Res Function(Received) _then) = _$ReceivedCopyWithImpl;
@useResult
$Res call({
 int id, String message
});




}
/// @nodoc
class _$ReceivedCopyWithImpl<$Res>
    implements $ReceivedCopyWith<$Res> {
  _$ReceivedCopyWithImpl(this._self, this._then);

  final Received _self;
  final $Res Function(Received) _then;

/// Create a copy of Received
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? message = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Received implements Received {
  const _Received({required this.id, required this.message});
  factory _Received.fromJson(Map<String, dynamic> json) => _$ReceivedFromJson(json);

@override final  int id;
@override final  String message;

/// Create a copy of Received
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceivedCopyWith<_Received> get copyWith => __$ReceivedCopyWithImpl<_Received>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReceivedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Received&&(identical(other.id, id) || other.id == id)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,message);

@override
String toString() {
  return 'Received(id: $id, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ReceivedCopyWith<$Res> implements $ReceivedCopyWith<$Res> {
  factory _$ReceivedCopyWith(_Received value, $Res Function(_Received) _then) = __$ReceivedCopyWithImpl;
@override @useResult
$Res call({
 int id, String message
});




}
/// @nodoc
class __$ReceivedCopyWithImpl<$Res>
    implements _$ReceivedCopyWith<$Res> {
  __$ReceivedCopyWithImpl(this._self, this._then);

  final _Received _self;
  final $Res Function(_Received) _then;

/// Create a copy of Received
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? message = null,}) {
  return _then(_Received(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PrivacyPrefs {

 bool get visitHistory; bool get personalisedOffers; bool get location; String get devicesLabel;
/// Create a copy of PrivacyPrefs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrivacyPrefsCopyWith<PrivacyPrefs> get copyWith => _$PrivacyPrefsCopyWithImpl<PrivacyPrefs>(this as PrivacyPrefs, _$identity);

  /// Serializes this PrivacyPrefs to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrivacyPrefs&&(identical(other.visitHistory, visitHistory) || other.visitHistory == visitHistory)&&(identical(other.personalisedOffers, personalisedOffers) || other.personalisedOffers == personalisedOffers)&&(identical(other.location, location) || other.location == location)&&(identical(other.devicesLabel, devicesLabel) || other.devicesLabel == devicesLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,visitHistory,personalisedOffers,location,devicesLabel);

@override
String toString() {
  return 'PrivacyPrefs(visitHistory: $visitHistory, personalisedOffers: $personalisedOffers, location: $location, devicesLabel: $devicesLabel)';
}


}

/// @nodoc
abstract mixin class $PrivacyPrefsCopyWith<$Res>  {
  factory $PrivacyPrefsCopyWith(PrivacyPrefs value, $Res Function(PrivacyPrefs) _then) = _$PrivacyPrefsCopyWithImpl;
@useResult
$Res call({
 bool visitHistory, bool personalisedOffers, bool location, String devicesLabel
});




}
/// @nodoc
class _$PrivacyPrefsCopyWithImpl<$Res>
    implements $PrivacyPrefsCopyWith<$Res> {
  _$PrivacyPrefsCopyWithImpl(this._self, this._then);

  final PrivacyPrefs _self;
  final $Res Function(PrivacyPrefs) _then;

/// Create a copy of PrivacyPrefs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? visitHistory = null,Object? personalisedOffers = null,Object? location = null,Object? devicesLabel = null,}) {
  return _then(_self.copyWith(
visitHistory: null == visitHistory ? _self.visitHistory : visitHistory // ignore: cast_nullable_to_non_nullable
as bool,personalisedOffers: null == personalisedOffers ? _self.personalisedOffers : personalisedOffers // ignore: cast_nullable_to_non_nullable
as bool,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as bool,devicesLabel: null == devicesLabel ? _self.devicesLabel : devicesLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PrivacyPrefs implements PrivacyPrefs {
  const _PrivacyPrefs({required this.visitHistory, required this.personalisedOffers, required this.location, required this.devicesLabel});
  factory _PrivacyPrefs.fromJson(Map<String, dynamic> json) => _$PrivacyPrefsFromJson(json);

@override final  bool visitHistory;
@override final  bool personalisedOffers;
@override final  bool location;
@override final  String devicesLabel;

/// Create a copy of PrivacyPrefs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrivacyPrefsCopyWith<_PrivacyPrefs> get copyWith => __$PrivacyPrefsCopyWithImpl<_PrivacyPrefs>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrivacyPrefsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrivacyPrefs&&(identical(other.visitHistory, visitHistory) || other.visitHistory == visitHistory)&&(identical(other.personalisedOffers, personalisedOffers) || other.personalisedOffers == personalisedOffers)&&(identical(other.location, location) || other.location == location)&&(identical(other.devicesLabel, devicesLabel) || other.devicesLabel == devicesLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,visitHistory,personalisedOffers,location,devicesLabel);

@override
String toString() {
  return 'PrivacyPrefs(visitHistory: $visitHistory, personalisedOffers: $personalisedOffers, location: $location, devicesLabel: $devicesLabel)';
}


}

/// @nodoc
abstract mixin class _$PrivacyPrefsCopyWith<$Res> implements $PrivacyPrefsCopyWith<$Res> {
  factory _$PrivacyPrefsCopyWith(_PrivacyPrefs value, $Res Function(_PrivacyPrefs) _then) = __$PrivacyPrefsCopyWithImpl;
@override @useResult
$Res call({
 bool visitHistory, bool personalisedOffers, bool location, String devicesLabel
});




}
/// @nodoc
class __$PrivacyPrefsCopyWithImpl<$Res>
    implements _$PrivacyPrefsCopyWith<$Res> {
  __$PrivacyPrefsCopyWithImpl(this._self, this._then);

  final _PrivacyPrefs _self;
  final $Res Function(_PrivacyPrefs) _then;

/// Create a copy of PrivacyPrefs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? visitHistory = null,Object? personalisedOffers = null,Object? location = null,Object? devicesLabel = null,}) {
  return _then(_PrivacyPrefs(
visitHistory: null == visitHistory ? _self.visitHistory : visitHistory // ignore: cast_nullable_to_non_nullable
as bool,personalisedOffers: null == personalisedOffers ? _self.personalisedOffers : personalisedOffers // ignore: cast_nullable_to_non_nullable
as bool,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as bool,devicesLabel: null == devicesLabel ? _self.devicesLabel : devicesLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
