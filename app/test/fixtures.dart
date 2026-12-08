import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' show RequestOptions;

import 'helpers.dart';

/// Real API responses saved by tool/capture_fixtures.py.
dynamic fx(String name) =>
    jsonDecode(File('test/fixtures/$name.json').readAsStringSync());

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
