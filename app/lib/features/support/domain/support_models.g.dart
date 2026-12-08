// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Conversation _$ConversationFromJson(Map<String, dynamic> json) =>
    _Conversation(
      title: json['title'] as String,
      status: json['status'] as String,
      topics: (json['topics'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      messages: (json['messages'] as List<dynamic>)
          .map((e) => SupportMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ConversationToJson(_Conversation instance) =>
    <String, dynamic>{
      'title': instance.title,
      'status': instance.status,
      'topics': instance.topics,
      'messages': instance.messages.map((e) => e.toJson()).toList(),
    };

_SupportMessage _$SupportMessageFromJson(Map<String, dynamic> json) =>
    _SupportMessage(
      id: (json['id'] as num).toInt(),
      sender: json['sender'] as String,
      text: json['text'] as String,
      card: json['card'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      timeLabel: json['time_label'] as String,
    );

Map<String, dynamic> _$SupportMessageToJson(_SupportMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sender': instance.sender,
      'text': instance.text,
      'card': instance.card,
      'created_at': instance.createdAt.toIso8601String(),
      'time_label': instance.timeLabel,
    };

_SendResult _$SendResultFromJson(Map<String, dynamic> json) => _SendResult(
  messages: (json['messages'] as List<dynamic>)
      .map((e) => SupportMessage.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SendResultToJson(_SendResult instance) =>
    <String, dynamic>{
      'messages': instance.messages.map((e) => e.toJson()).toList(),
    };

_Article _$ArticleFromJson(Map<String, dynamic> json) => _Article(
  id: json['id'] as String,
  category: json['category'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  top: json['top'] as bool,
);

Map<String, dynamic> _$ArticleToJson(_Article instance) => <String, dynamic>{
  'id': instance.id,
  'category': instance.category,
  'title': instance.title,
  'body': instance.body,
  'top': instance.top,
};

_Received _$ReceivedFromJson(Map<String, dynamic> json) => _Received(
  id: (json['id'] as num).toInt(),
  message: json['message'] as String,
);

Map<String, dynamic> _$ReceivedToJson(_Received instance) => <String, dynamic>{
  'id': instance.id,
  'message': instance.message,
};

_PrivacyPrefs _$PrivacyPrefsFromJson(Map<String, dynamic> json) =>
    _PrivacyPrefs(
      visitHistory: json['visit_history'] as bool,
      personalisedOffers: json['personalised_offers'] as bool,
      location: json['location'] as bool,
      devicesLabel: json['devices_label'] as String,
    );

Map<String, dynamic> _$PrivacyPrefsToJson(_PrivacyPrefs instance) =>
    <String, dynamic>{
      'visit_history': instance.visitHistory,
      'personalised_offers': instance.personalisedOffers,
      'location': instance.location,
      'devices_label': instance.devicesLabel,
    };
