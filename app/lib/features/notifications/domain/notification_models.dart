// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';

/// `NotificationsOut` from the API.
@freezed
abstract class NotificationsData with _$NotificationsData {
  const factory NotificationsData({
    required int unreadCount,
    required List<NotificationGroup> groups,
  }) = _NotificationsData;

  factory NotificationsData.fromJson(Map<String, dynamic> json) =>
      _$NotificationsDataFromJson(json);
}

/// `NotificationGroup` from the API.
@freezed
abstract class NotificationGroup with _$NotificationGroup {
  const factory NotificationGroup({
    required String label,
    required List<AppNotification> items,
  }) = _NotificationGroup;

  factory NotificationGroup.fromJson(Map<String, dynamic> json) =>
      _$NotificationGroupFromJson(json);
}

/// `NotificationOut` from the API.
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required int id,
    required String kind,
    required String title,
    required String body,
    required DateTime createdAt,
    required String timeLabel,
    required bool read,
    required String route,
    String? badge,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}

/// `NotificationPrefsOut` from the API.
@freezed
abstract class NotificationPrefs with _$NotificationPrefs {
  const factory NotificationPrefs({
    required bool classReminders,
    required bool quietAlerts,
    required bool waitlistUpdates,
    required bool offers,
  }) = _NotificationPrefs;

  factory NotificationPrefs.fromJson(Map<String, dynamic> json) =>
      _$NotificationPrefsFromJson(json);
}
