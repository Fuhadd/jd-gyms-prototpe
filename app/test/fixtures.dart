import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' show RequestOptions;

import 'package:jd_gyms_concept/core/util/clock.dart';

import 'helpers.dart';

/// The day the fixtures were captured. Dates in them are moved by whole days so that
/// "today" in a fixture is always the day the tests run.
final _captured = DateTime.utc(2026, 12, 8);
Duration get _shift {
  final t = clockNow();
  return DateTime.utc(t.year, t.month, t.day).difference(_captured);
}

final _date = RegExp(r'\b(\d{4})-(\d{2})-(\d{2})(?=T|")');

String _shifted(String json) {
  final shift = _shift;
  return shift.inDays == 0
      ? json
      : json.replaceAllMapped(_date, (m) {
          final d = DateTime.utc(
            int.parse(m[1]!),
            int.parse(m[2]!),
            int.parse(m[3]!),
          ).add(shift);
          return '${d.year.toString().padLeft(4, '0')}-'
              '${d.month.toString().padLeft(2, '0')}-'
              '${d.day.toString().padLeft(2, '0')}';
        });
}

/// Real API responses saved by tool/capture_fixtures.py, with dates moved to today.
dynamic fx(String name) =>
    jsonDecode(_shifted(File('test/fixtures/$name.json').readAsStringSync()));

const _getRoutes = <String, String>{
  '/members/me': 'member',
  '/members/me/devices': 'devices',
  '/pass': 'pass',
  '/pass/pin': 'pin',
  '/plans': 'plans',
  '/gyms': 'gyms',
  '/gyms/wigan': 'gym',
  '/gyms/wigan/occupancy': 'occupancy',
  '/classes': 'classes',
  '/bookings': 'bookings',
  '/ratings/pending': 'pending_rating',
  '/visits': 'visits',
  '/progress/summary': 'progress',
  '/rewards': 'rewards',
  '/rewards/transactions': 'transactions',
  '/offers': 'offers',
  '/referrals': 'referrals',
  '/membership': 'membership',
  '/membership/freeze/preview': 'freeze_preview',
  '/payments': 'payments',
  '/payment-method': 'payment_method',
  '/notifications': 'notifications',
  '/notification-preferences': 'notification_prefs',
  '/privacy-preferences': 'privacy_prefs',
  '/support/conversation': 'conversation',
  '/help/articles': 'articles',
};

/// Answers GETs from the fixtures; [extra] is asked first and may return null to fall
/// through. Unknown writes answer `{"ok": true}`.
Handler fixtureApi([FakeReply? Function(RequestOptions o)? extra]) => (o) {
  final custom = extra?.call(o);
  if (custom != null) return custom;
  if (o.method == 'GET') {
    final name = _getRoutes[o.path];
    if (name != null) return FakeReply(200, fx(name));
    if (o.path.startsWith('/classes/')) return FakeReply(200, fx('class'));
    if (o.path.startsWith('/offers/')) return FakeReply(200, fx('offer'));
    if (o.path.startsWith('/gyms/')) return FakeReply(200, fx('gym'));
    return FakeReply(404, apiError('not_found', 'Not found.'));
  }
  return const FakeReply(200, {'ok': true, 'message': 'Done.'});
};
