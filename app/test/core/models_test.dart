import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/features/classes/domain/class_models.dart';
import 'package:jd_gyms_concept/features/gyms/domain/gym_models.dart';
import 'package:jd_gyms_concept/features/join/domain/join_models.dart';
import 'package:jd_gyms_concept/features/membership/domain/membership_models.dart';
import 'package:jd_gyms_concept/features/notifications/domain/notification_models.dart';
import 'package:jd_gyms_concept/features/pass/domain/pass_models.dart';
import 'package:jd_gyms_concept/features/payments/domain/payment_models.dart';
import 'package:jd_gyms_concept/features/profile/domain/member_models.dart';
import 'package:jd_gyms_concept/features/progress/domain/progress_models.dart';
import 'package:jd_gyms_concept/features/rewards/domain/rewards_models.dart';
import 'package:jd_gyms_concept/features/support/domain/support_models.dart';

import '../fixtures.dart';

Map<String, dynamic> m(String n) => fx(n) as Map<String, dynamic>;
List<Map<String, dynamic>> l(String n) =>
    (fx(n) as List).cast<Map<String, dynamic>>();

void main() {
  test('every captured API response parses into its model', () {
    expect(MemberProfile.fromJson(m('member')).memberNumber, 'JD 1048 2231');
    expect(l('devices').map(Device.fromJson), isNotEmpty);
    expect(PassData.fromJson(m('pass')).offline.stepS, 30);
    expect(PinData.fromJson(m('pin')).pin, hasLength(6));
    expect(l('plans').map(Plan.fromJson).first.price.pence, 3499);
    expect(l('gyms').map(GymSummary.fromJson).first.town, 'Wigan');
    expect(GymDetail.fromJson(m('gym')).facilities, isNotEmpty);
    expect(Occupancy.fromJson(m('occupancy')).capacity, 260);
    expect(ClassList.fromJson(m('classes')).classes, isNotEmpty);
    expect(GymClass.fromJson(m('class')).name, isNotEmpty);
    expect(BookingsData.fromJson(m('bookings')).bookings, isNotEmpty);
    PendingRating.fromJson(m('pending_rating'));
    expect(l('visits').map(Visit.fromJson), isNotEmpty);
    expect(ProgressSummary.fromJson(m('progress')).weeklyGoal, 4);
    expect(RewardsData.fromJson(m('rewards')).earnTasks, isNotEmpty);
    expect(l('transactions').map(CashTx.fromJson), isNotEmpty);
    expect(l('offers').map(OfferSummary.fromJson), isNotEmpty);
    expect(OfferDetail.fromJson(m('offer')).terms, isNotEmpty);
    expect(Referrals.fromJson(m('referrals')).code, isNotEmpty);
    expect(MembershipInfo.fromJson(m('membership')).plan.name, 'PLUS+');
    expect(FreezeInfo.fromJson(m('freeze_preview')).months, 1);
    expect(PaymentsData.fromJson(m('payments')).history, isNotEmpty);
    PaymentMethodInfo.fromJson(m('payment_method'));
    expect(NotificationsData.fromJson(m('notifications')).unreadCount, 3);
    NotificationPrefs.fromJson(m('notification_prefs'));
    PrivacyPrefs.fromJson(m('privacy_prefs'));
    expect(Conversation.fromJson(m('conversation')).messages, isNotEmpty);
    expect(l('articles').map(Article.fromJson), isNotEmpty);
  });
}
