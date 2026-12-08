import 'package:add_2_calendar/add_2_calendar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Things the app asks the phone to do: calendar, share sheet and links. Behind an
/// interface so tests can record them.
abstract class DeviceActions {
  Future<bool> addToCalendar({
    required String title,
    required String location,
    required String description,
    required DateTime start,
    required DateTime end,
  });
  Future<void> share(String text, {String? subject});
  Future<bool> openUrl(Uri uri);
  Future<void> copy(String text);

  /// Opens the share sheet for a file, such as a receipt PDF.
  Future<void> shareFile(String path, {String? subject});
}

class PhoneActions implements DeviceActions {
  @override
  Future<bool> addToCalendar({
    required String title,
    required String location,
    required String description,
    required DateTime start,
    required DateTime end,
  }) async {
    try {
      return await Add2Calendar.addEvent2Cal(
        Event(
          title: title,
          description: description,
          location: location,
          startDate: start.toLocal(),
          endDate: end.toLocal(),
          iosParams: const IOSParams(reminder: Duration(hours: 1)),
        ),
      );
    } on Exception {
      return false;
    }
  }

  @override
  Future<void> share(String text, {String? subject}) async {
    try {
      await SharePlus.instance.share(ShareParams(text: text, subject: subject));
    } on Exception {
      // Nothing to do if the share sheet can't open.
    }
  }

  @override
  Future<bool> openUrl(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      return false;
    }
  }

  @override
  Future<void> copy(String text) =>
      Clipboard.setData(ClipboardData(text: text));

  @override
  Future<void> shareFile(String path, {String? subject}) async {
    try {
      await SharePlus.instance.share(
        ShareParams(files: [XFile(path)], subject: subject),
      );
    } on Exception {
      // Nothing to do if the share sheet can't open.
    }
  }
}

class FakeDeviceActions implements DeviceActions {
  final calendar = <String>[];
  final shared = <String>[];
  final opened = <Uri>[];
  final copied = <String>[];
  final files = <String>[];

  @override
  Future<void> shareFile(String path, {String? subject}) async =>
      files.add(path);

  @override
  Future<void> copy(String text) async => copied.add(text);

  @override
  Future<bool> addToCalendar({
    required String title,
    required String location,
    required String description,
    required DateTime start,
    required DateTime end,
  }) async {
    calendar.add(title);
    return true;
  }

  @override
  Future<void> share(String text, {String? subject}) async => shared.add(text);

  @override
  Future<bool> openUrl(Uri uri) async {
    opened.add(uri);
    return true;
  }
}

final deviceActionsProvider = Provider<DeviceActions>((ref) => PhoneActions());
