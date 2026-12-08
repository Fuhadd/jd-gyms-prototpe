import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/notifications/local_notifications.dart';
import '../../../core/providers.dart';
import '../../classes/data/bookings_repository.dart';
import '../../classes/data/classes_repository.dart';
import '../../notifications/domain/notification_models.dart';
import '../../payments/data/payments_repository.dart';
import '../../profile/domain/member_models.dart';
import '../../support/domain/support_models.dart';

final notificationPrefsProvider =
    FutureProvider.autoDispose<Loaded<NotificationPrefs>>(
      (ref) => cachedGet(
        ref,
        '/notification-preferences',
        (j) => NotificationPrefs.fromJson(j as Map<String, dynamic>),
      ),
    );

final privacyPrefsProvider = FutureProvider.autoDispose<Loaded<PrivacyPrefs>>(
  (ref) => cachedGet(
    ref,
    '/privacy-preferences',
    (j) => PrivacyPrefs.fromJson(j as Map<String, dynamic>),
  ),
);

final devicesProvider = FutureProvider.autoDispose<Loaded<List<Device>>>(
  (ref) =>
      cachedGet(ref, '/members/me/devices', (j) => listOf(j, Device.fromJson)),
);

class SettingsRepository {
  SettingsRepository(this._ref);
  final Ref _ref;

  Future<NotificationPrefs> saveNotificationPrefs(NotificationPrefs p) async {
    final before = _ref.read(classRemindersProvider);
    final j = await _ref
        .read(apiClientProvider)
        .put('/notification-preferences', body: p.toJson());
    final saved = NotificationPrefs.fromJson(j as Map<String, dynamic>);
    await _ref.read(classRemindersProvider.notifier).set(saved.classReminders);
    if (before != saved.classReminders) {
      await _syncReminders(saved.classReminders);
    }
    _ref.invalidate(notificationPrefsProvider);
    return saved;
  }

  /// Schedules or cancels the local reminders for every upcoming booking.
  Future<void> _syncReminders(bool on) async {
    final notifications = _ref.read(localNotificationsProvider);
    try {
      final bookings = (await _ref.read(
        bookingsProvider.future,
      )).value.bookings;
      for (final b in bookings) {
        if (on) {
          await scheduleClassReminder(_ref, b.klass);
        } else {
          await notifications.cancel(reminderId(b.klass.id));
        }
      }
    } on Exception {
      // Reminders catch up the next time a class is booked.
    }
  }

  Future<PrivacyPrefs> savePrivacy(PrivacyPrefs p) async {
    final j = await _ref
        .read(apiClientProvider)
        .put('/privacy-preferences', body: p.toJson()..remove('devices_label'));
    _ref.invalidate(privacyPrefsProvider);
    return PrivacyPrefs.fromJson(j as Map<String, dynamic>);
  }

  Future<void> signOutDevice(int id) async {
    await _ref.read(apiClientProvider).delete('/members/me/devices/$id');
    _ref
      ..invalidate(devicesProvider)
      ..invalidate(privacyPrefsProvider);
  }

  /// Saves a JSON copy of the member's data and returns its path.
  Future<String> exportData() async {
    final j = await _ref.read(apiClientProvider).post('/members/me/export');
    final data = ExportData.fromJson(j as Map<String, dynamic>);
    final dir = await _ref.read(receiptDirProvider)();
    final file = File('${dir.path}/${data.filename}');
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(data.data),
      flush: true,
    );
    return file.path;
  }

  Future<void> deleteAccount() async {
    await _ref
        .read(apiClientProvider)
        .delete('/members/me', body: {'confirm': 'DELETE'});
  }
}

final settingsRepositoryProvider = Provider<SettingsRepository>(
  SettingsRepository.new,
);
