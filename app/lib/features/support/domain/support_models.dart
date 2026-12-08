// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_models.freezed.dart';
part 'support_models.g.dart';

/// `ConversationOut` from the API.
@freezed
abstract class Conversation with _$Conversation {
  const factory Conversation({
    required String title,
    required String status,
    required List<String> topics,
    required List<SupportMessage> messages,
  }) = _Conversation;

  factory Conversation.fromJson(Map<String, dynamic> json) =>
      _$ConversationFromJson(json);
}

/// `MessageOut` from the API.
@freezed
abstract class SupportMessage with _$SupportMessage {
  const factory SupportMessage({
    required int id,
    required String sender,
    required String text,
    Map<String, dynamic>? card,
    required DateTime createdAt,
    required String timeLabel,
  }) = _SupportMessage;

  factory SupportMessage.fromJson(Map<String, dynamic> json) =>
      _$SupportMessageFromJson(json);
}

/// `SendResult` from the API.
@freezed
abstract class SendResult with _$SendResult {
  const factory SendResult({required List<SupportMessage> messages}) =
      _SendResult;

  factory SendResult.fromJson(Map<String, dynamic> json) =>
      _$SendResultFromJson(json);
}

/// `Article` from the API.
@freezed
abstract class Article with _$Article {
  const factory Article({
    required String id,
    required String category,
    required String title,
    required String body,
    required bool top,
  }) = _Article;

  factory Article.fromJson(Map<String, dynamic> json) =>
      _$ArticleFromJson(json);
}

/// `Received` from the API.
@freezed
abstract class Received with _$Received {
  const factory Received({required int id, required String message}) =
      _Received;

  factory Received.fromJson(Map<String, dynamic> json) =>
      _$ReceivedFromJson(json);
}

/// `PrivacyPrefsOut` from the API.
@freezed
abstract class PrivacyPrefs with _$PrivacyPrefs {
  const factory PrivacyPrefs({
    required bool visitHistory,
    required bool personalisedOffers,
    required bool location,
    required String devicesLabel,
  }) = _PrivacyPrefs;

  factory PrivacyPrefs.fromJson(Map<String, dynamic> json) =>
      _$PrivacyPrefsFromJson(json);
}
