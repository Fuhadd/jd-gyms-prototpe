import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/beyond/presentation/live_activity_screen.dart';
import '../../features/beyond/presentation/beyond_screen.dart';
import '../../features/demo/presentation/demo_panel_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/support/presentation/contact_gym_screen.dart';
import '../notifications/local_notifications.dart';
import '../../features/support/presentation/feedback_screen.dart';
import '../../features/support/presentation/support_screen.dart';
import '../../features/support/presentation/help_screen.dart';
import '../../features/membership/presentation/cancel_done_screen.dart';
import '../../features/membership/presentation/cancel_screen.dart';
import '../../features/settings/presentation/delete_account_screen.dart';
import '../../features/settings/presentation/devices_screen.dart';
import '../../features/settings/presentation/privacy_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/payments/presentation/payment_failed_screen.dart';
import '../../features/payments/presentation/payment_method_screen.dart';
import '../../features/payments/presentation/payments_screen.dart';
import '../../features/membership/presentation/freeze_done_screen.dart';
import '../../features/membership/presentation/freeze_screen.dart';
import '../../features/membership/presentation/change_plan_screen.dart';
import '../../features/profile/presentation/details_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/rewards/presentation/refer_screen.dart';
import '../../features/rewards/presentation/offer_detail_screen.dart';
import '../../features/rewards/presentation/link_status_screen.dart';
import '../../features/rewards/presentation/rewards_screen.dart';
import '../../features/progress/presentation/progress_screen.dart';
import '../../features/classes/presentation/cancel_booking_sheet.dart';
import '../../features/classes/presentation/spot_offered_screen.dart';
import '../../features/classes/presentation/rate_class_screen.dart';
import '../../features/classes/presentation/my_bookings_screen.dart';
import '../../features/classes/presentation/classes_screen.dart';
import '../../features/classes/presentation/class_detail_screen.dart';
import '../../features/classes/presentation/booked_screen.dart';
import '../../features/gyms/presentation/gym_finder_screen.dart';
import '../../features/gyms/presentation/gym_info_screen.dart';
import '../../features/gyms/presentation/live_gym_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/pass/presentation/pass_pin_screen.dart';
import '../../features/pass/presentation/pass_screen.dart';
import '../../features/join/presentation/join_details_screen.dart';
import '../../features/join/presentation/join_done_screen.dart';
import '../../features/join/presentation/join_gym_screen.dart';
import '../../features/join/presentation/join_pay_screen.dart';
import '../../features/join/presentation/join_plan_screen.dart';
import '../../features/join/presentation/setup_screen.dart';
import '../../features/auth/presentation/check_email_screen.dart';
import '../../features/auth/presentation/verify_link_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../session/session.dart';
import '../widgets/sheets.dart';
import '../widgets/tab_shell.dart';
import 'routes.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Rebuilds router redirects when the session changes.
class _SessionListenable extends ChangeNotifier {
  _SessionListenable(Ref ref) {
    ref.listen<SessionState>(sessionProvider, (prev, next) {
      if (prev?.status != next.status) notifyListeners();
    });
  }
}

GoRoute _page(
  String path,
  Widget Function(GoRouterState s) build, {
  bool root = true,
}) => GoRoute(
  path: path,
  parentNavigatorKey: root ? rootNavigatorKey : null,
  builder: (context, state) => build(state),
);

/// A route shown as a bottom sheet over the screen below it, so it still works as a
/// deep link (CancelBooking, for example).
GoRoute sheetRoute(String path, Widget Function(GoRouterState s) build) =>
    GoRoute(
      path: path,
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (context, state) => CustomTransitionPage<void>(
        key: state.pageKey,
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.black.withValues(alpha: .4),
        transitionDuration: const Duration(milliseconds: 250),
        reverseTransitionDuration: const Duration(milliseconds: 200),
        child: SheetRouteFrame(child: build(state)),
        transitionsBuilder: (context, animation, _, child) =>
            MediaQuery.maybeDisableAnimationsOf(context) ?? false
            ? child
            : SlideTransition(
                position: Tween(begin: const Offset(0, 1), end: Offset.zero)
                    .animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutCubic,
                      ),
                    ),
                child: child,
              ),
      ),
    );

String? redirectFor(SessionState session, Uri uri) {
  final path = uri.path;
  final status = session.status;
  if (path == '/' || path.isEmpty) {
    return status == AuthStatus.signedIn ? Routes.home : Routes.welcome;
  }
  // Signed out, or signed in but waiting for Face ID: keep the link for afterwards.
  if (status != AuthStatus.signedIn && !Routes.isPublic(path)) {
    return Uri(
      path: Routes.welcome,
      queryParameters: {'next': uri.toString()},
    ).toString();
  }
  if (status == AuthStatus.signedIn &&
      (path == Routes.welcome || path == Routes.checkEmail)) {
    return safeNext(uri.queryParameters['next']) ?? Routes.home;
  }
  return null;
}

/// Accepts only in-app paths that need a session, so a link can't bounce somewhere odd.
String? safeNext(String? next) {
  if (next == null || !next.startsWith('/') || next.startsWith('//')) {
    return null;
  }
  return Routes.isPublic(Uri.parse(next).path) ? null : next;
}

/// Debug builds only: a route to open first, for screenshots (see docs/DEMO.md).
final startRouteProvider = Provider<String?>((ref) => null);

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _SessionListenable(ref);
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: ref.read(startRouteProvider) ?? Routes.home,
    refreshListenable: refresh,
    debugLogDiagnostics: false,
    redirect: (context, state) =>
        redirectFor(ref.read(sessionProvider), state.uri),
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => TabShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              _page(Routes.home, (_) => const HomeScreen(), root: false),
              _page(
                Routes.notifications,
                (_) => const NotificationsScreen(),
                root: false,
              ),
              _page(
                Routes.gymFinder,
                (_) => const GymFinderScreen(),
                root: false,
              ),
              _page(
                '/gyms/:gymId/live',
                (s) => LiveGymScreen(gymId: s.pathParameters['gymId']!),
                root: false,
              ),
              _page(
                '/gyms/:gymId',
                (s) => GymInfoScreen(gymId: s.pathParameters['gymId']!),
                root: false,
              ),
              _page(
                Routes.progress,
                (_) => const ProgressScreen(),
                root: false,
              ),
              _page(
                Routes.paymentFailed,
                (_) => const PaymentFailedScreen(),
                root: false,
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _page(
                Routes.classes,
                (s) => ClassesScreen(
                  openFilters: s.uri.queryParameters['filters'] == '1',
                ),
                root: false,
              ),
              _page(
                '/classes/:id/booked',
                (s) => BookedScreen(id: int.parse(s.pathParameters['id']!)),
                root: false,
              ),
              _page(
                '/classes/:id/rate',
                (s) => RateClassScreen(
                  classId: int.parse(s.pathParameters['id']!),
                ),
                root: false,
              ),
              _page(
                Routes.myBookings,
                (_) => const MyBookingsScreen(),
                root: false,
              ),
              _page(
                '/waitlist/:id/offer',
                (s) => SpotOfferedScreen(
                  entryId: int.parse(s.pathParameters['id']!),
                ),
                root: false,
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _page(Routes.rewards, (_) => const RewardsScreen(), root: false),
              _page(
                Routes.linkStatus,
                (_) => const LinkStatusScreen(),
                root: false,
              ),
              _page(
                '/rewards/offers/:id',
                (s) => OfferDetailScreen(id: s.pathParameters['id']!),
                root: false,
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _page(Routes.profile, (_) => const ProfileScreen(), root: false),
              _page(
                Routes.settings,
                (_) => const SettingsScreen(),
                root: false,
              ),
              _page(Routes.help, (_) => const HelpScreen(), root: false),
              _page(Routes.refer, (_) => const ReferScreen(), root: false),
            ],
          ),
        ],
      ),
      _page(
        Routes.welcome,
        (s) => WelcomeScreen(next: safeNext(s.uri.queryParameters['next'])),
      ),
      _page(Routes.checkEmail, (_) => const CheckEmailScreen()),
      _page(
        Routes.verifyLink,
        (s) => VerifyLinkScreen(token: s.uri.queryParameters['token']),
      ),
      _page(Routes.joinGym, (_) => const JoinGymScreen()),
      _page(Routes.joinPlan, (_) => const JoinPlanScreen()),
      _page(Routes.joinDetails, (_) => const JoinDetailsScreen()),
      _page(Routes.joinPay, (_) => const JoinPayScreen()),
      _page(Routes.joinDone, (_) => const JoinDoneScreen()),
      _page(Routes.setup, (_) => const SetupScreen()),
      _page(Routes.pass, (_) => const PassScreen()),
      _page(Routes.passPin, (_) => const PassPinScreen()),
      GoRoute(
        path: Routes.classFilters,
        redirect: (_, _) => '${Routes.classes}?filters=1',
      ),
      _page(
        '/classes/:id',
        (s) => ClassDetailScreen(id: int.parse(s.pathParameters['id']!)),
      ),
      sheetRoute(
        '/bookings/:id/cancel',
        (s) =>
            CancelBookingSheet(bookingId: int.parse(s.pathParameters['id']!)),
      ),
      _page(
        '/gyms/:gymId/contact',
        (s) => ContactGymScreen(gymId: s.pathParameters['gymId']!),
      ),
      _page(Routes.details, (_) => const DetailsScreen()),
      _page(Routes.changePlan, (_) => const ChangePlanScreen()),
      _page(Routes.freeze, (_) => const FreezeScreen()),
      _page(Routes.freezeDone, (_) => const FreezeDoneScreen()),
      _page(Routes.payments, (_) => const PaymentsScreen()),
      _page(Routes.paymentMethod, (_) => const PaymentMethodScreen()),
      _page(Routes.cancel, (_) => const CancelScreen()),
      _page(Routes.cancelDone, (_) => const CancelDoneScreen()),
      _page(Routes.privacy, (_) => const PrivacyScreen()),
      _page(Routes.devices, (_) => const DevicesScreen()),
      _page(Routes.deleteAccount, (_) => const DeleteAccountScreen()),
      _page(Routes.demo, (_) => const DemoPanelScreen()),
      _page(Routes.support, (_) => const SupportScreen()),
      _page(Routes.feedback, (_) => const FeedbackScreen()),
      _page(Routes.beyond, (_) => const BeyondScreen()),
      _page(Routes.liveActivity, (_) => const LiveActivityScreen()),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  // Tapped device notifications open their route; so does one that launched the app.
  final notifications = ref.read(localNotificationsProvider);
  final taps = notifications.taps.listen(router.push);
  ref.onDispose(taps.cancel);
  notifications.launchRoute().then((r) {
    if (r != null && r.startsWith('/')) router.push(r);
  });
  return router;
});
