import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import '../util/clock.dart';

/// Notifications shown by the device itself: class reminders, waitlist offers and
/// quiet-gym alerts. Each carries an app route as its payload, opened when tapped.
abstract class LocalNotifications {
  /// Routes from tapped notifications.
  Stream<String> get taps;

  /// The route of the notification that launched the app, if any.
  Future<String?> launchRoute();
  Future<bool> requestPermission();
  Future<void> show(int id, String title, String body, {required String route});
  Future<void> schedule(
    int id,
    String title,
    String body, {
    required DateTime at,
    required String route,
  });
  Future<void> cancel(int id);
}

class DeviceNotifications implements LocalNotifications {
  final _plugin = FlutterLocalNotificationsPlugin();
  final _taps = StreamController<String>.broadcast();
  bool _ready = false;

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'jd_gyms_concept',
      'Classes and gym alerts',
      channelDescription:
          'Class reminders, waitlist offers and quiet-gym alerts',
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(),
  );

  Future<void> _init() async {
    if (_ready || kIsWeb) return;
    _ready = true;
    tzdata.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (r) {
        final p = r.payload;
        if (p != null && p.startsWith('/')) _taps.add(p);
      },
    );
  }

  @override
  Stream<String> get taps => _taps.stream;

  @override
  Future<String?> launchRoute() async {
    try {
      await _init();
      final d = await _plugin.getNotificationAppLaunchDetails();
      if (d?.didNotificationLaunchApp ?? false) {
        return d!.notificationResponse?.payload;
      }
    } on Exception {
      // No launch details on this platform.
    }
    return null;
  }

  @override
  Future<bool> requestPermission() async {
    try {
      await _init();
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      if (ios != null) {
        return await ios.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      return await android?.requestNotificationsPermission() ?? false;
    } on Exception {
      return false;
    }
  }

  @override
  Future<void> show(
    int id,
    String title,
    String body, {
    required String route,
  }) async {
    try {
      await _init();
      await _plugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: _details,
        payload: route,
      );
    } on Exception {
      // Notifications are a convenience; the in-app centre still has the message.
    }
  }

  @override
  Future<void> schedule(
    int id,
    String title,
    String body, {
    required DateTime at,
    required String route,
  }) async {
    if (!at.isAfter(clockNow())) return;
    try {
      await _init();
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: tz.TZDateTime.from(at.toUtc(), tz.UTC),
        notificationDetails: _details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: route,
      );
    } on Exception {
      // As above.
    }
  }

  @override
  Future<void> cancel(int id) async {
    try {
      await _init();
      await _plugin.cancel(id: id);
    } on Exception {
      // Nothing scheduled.
    }
  }
}

/// Records what would have been shown. Used in tests.
class FakeNotifications implements LocalNotifications {
  final shown = <(int, String, String)>[];
  final scheduled = <int, (String, DateTime, String)>{};
  final cancelled = <int>[];
  final _taps = StreamController<String>.broadcast();
  bool permissionAsked = false;

  void tap(String route) => _taps.add(route);

  @override
  Stream<String> get taps => _taps.stream;
  @override
  Future<String?> launchRoute() async => null;
  @override
  Future<bool> requestPermission() async => permissionAsked = true;
  @override
  Future<void> show(
    int id,
    String title,
    String body, {
    required String route,
  }) async => shown.add((id, title, route));
  @override
  Future<void> schedule(
    int id,
    String title,
    String body, {
    required DateTime at,
    required String route,
  }) async => scheduled[id] = (title, at, route);
  @override
  Future<void> cancel(int id) async {
    cancelled.add(id);
    scheduled.remove(id);
  }
}

final localNotificationsProvider = Provider<LocalNotifications>(
  (ref) => DeviceNotifications(),
);
