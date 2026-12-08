// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationsData _$NotificationsDataFromJson(Map<String, dynamic> json) =>
    _NotificationsData(
      unreadCount: (json['unread_count'] as num).toInt(),
      groups: (json['groups'] as List<dynamic>)
          .map((e) => NotificationGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NotificationsDataToJson(_NotificationsData instance) =>
    <String, dynamic>{
      'unread_count': instance.unreadCount,
      'groups': instance.groups.map((e) => e.toJson()).toList(),
    };

_NotificationGroup _$NotificationGroupFromJson(Map<String, dynamic> json) =>
    _NotificationGroup(
      label: json['label'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NotificationGroupToJson(_NotificationGroup instance) =>
    <String, dynamic>{
      'label': instance.label,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: (json['id'] as num).toInt(),
      kind: json['kind'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      timeLabel: json['time_label'] as String,
      read: json['read'] as bool,
      route: json['route'] as String,
      badge: json['badge'] as String?,
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'title': instance.title,
      'body': instance.body,
      'created_at': instance.createdAt.toIso8601String(),
      'time_label': instance.timeLabel,
      'read': instance.read,
      'route': instance.route,
      'badge': instance.badge,
    };

_NotificationPrefs _$NotificationPrefsFromJson(Map<String, dynamic> json) =>
    _NotificationPrefs(
      classReminders: json['class_reminders'] as bool,
      quietAlerts: json['quiet_alerts'] as bool,
      waitlistUpdates: json['waitlist_updates'] as bool,
      offers: json['offers'] as bool,
    );

Map<String, dynamic> _$NotificationPrefsToJson(_NotificationPrefs instance) =>
    <String, dynamic>{
      'class_reminders': instance.classReminders,
      'quiet_alerts': instance.quietAlerts,
      'waitlist_updates': instance.waitlistUpdates,
      'offers': instance.offers,
    };
