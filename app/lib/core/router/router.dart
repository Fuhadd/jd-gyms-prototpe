import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../session/session.dart';
import '../widgets/tab_shell.dart';
import 'placeholder_screen.dart';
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

GoRoute _todo(
  String path,
  String title, {
  bool root = true,
  String fallback = '/home',
}) => _page(
  path,
  (_) => PlaceholderScreen(title, fallback: fallback),
  root: root,
);

String? redirectFor(SessionState session, Uri uri) {
  final path = uri.path;
  if (path == '/' || path.isEmpty) {
    return session.status == AuthStatus.signedOut
        ? Routes.welcome
        : Routes.home;
  }
  final public = Routes.isPublic(path);
  if (session.status == AuthStatus.signedOut && !public) {
    return Uri(
      path: Routes.welcome,
      queryParameters: {'next': uri.toString()},
    ).toString();
  }
  if (session.status != AuthStatus.signedOut &&
      (path == Routes.welcome || path == Routes.checkEmail)) {
    final next = uri.queryParameters['next'];
    return next != null &&
            next.startsWith('/') &&
            !Routes.isPublic(Uri.parse(next).path)
        ? next
        : Routes.home;
  }
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _SessionListenable(ref);
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.home,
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
              _todo(Routes.home, 'Home', root: false),
              _todo(Routes.notifications, 'Notifications', root: false),
              _todo(Routes.gymFinder, 'Find a gym', root: false),
              _todo('/gyms/:gymId/live', 'Live gym', root: false),
              _todo('/gyms/:gymId', 'Gym', root: false),
              _todo(Routes.progress, 'Progress', root: false),
              _todo(
                Routes.paymentFailed,
                "Payment didn't go through",
                root: false,
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _todo(Routes.classes, 'Classes', root: false),
              _todo(
                '/classes/:id/booked',
                'Booked',
                root: false,
                fallback: Routes.classes,
              ),
              _todo(
                '/classes/:id/rate',
                'How was it?',
                root: false,
                fallback: Routes.classes,
              ),
              _todo(
                Routes.myBookings,
                'My bookings',
                root: false,
                fallback: Routes.classes,
              ),
              _todo('/waitlist/:id/offer', 'A space opened up', root: false),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _todo(Routes.rewards, 'Rewards', root: false),
              _todo(
                Routes.linkStatus,
                'JD Status',
                root: false,
                fallback: Routes.rewards,
              ),
              _todo(
                '/rewards/offers/:id',
                'Offer',
                root: false,
                fallback: Routes.rewards,
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _todo(Routes.profile, 'Profile', root: false),
              _todo(
                Routes.settings,
                'Settings',
                root: false,
                fallback: Routes.profile,
              ),
              _todo(Routes.help, 'Help', root: false, fallback: Routes.profile),
              _todo(
                Routes.refer,
                'Refer a friend',
                root: false,
                fallback: Routes.profile,
              ),
            ],
          ),
        ],
      ),
      _todo(Routes.welcome, 'Welcome'),
      _todo(Routes.checkEmail, 'Check your email', fallback: Routes.welcome),
      _todo(Routes.joinGym, 'Choose your gym', fallback: Routes.welcome),
      _todo(Routes.joinPlan, 'Choose a plan', fallback: Routes.joinGym),
      _todo(Routes.joinDetails, 'Your details', fallback: Routes.joinPlan),
      _todo(Routes.joinPay, 'Payment', fallback: Routes.joinDetails),
      _todo(Routes.joinDone, "You're a member"),
      _todo(Routes.setup, 'Set up'),
      _todo(Routes.pass, 'Entry pass'),
      _todo(Routes.passPin, 'Entry PIN', fallback: Routes.pass),
      _todo(Routes.classFilters, 'Filter classes', fallback: Routes.classes),
      _todo('/classes/:id', 'Class', fallback: Routes.classes),
      _todo(
        '/bookings/:id/cancel',
        'Cancel booking',
        fallback: Routes.myBookings,
      ),
      _todo('/gyms/:gymId/contact', 'Contact your gym'),
      _todo(Routes.details, 'Personal details', fallback: Routes.profile),
      _todo(Routes.changePlan, 'Change plan', fallback: Routes.profile),
      _todo(Routes.freeze, 'Freeze', fallback: Routes.profile),
      _todo(Routes.freezeDone, 'Freeze booked', fallback: Routes.profile),
      _todo(Routes.payments, 'Payments and receipts', fallback: Routes.profile),
      _todo(Routes.paymentMethod, 'Payment method', fallback: Routes.payments),
      _todo(Routes.cancel, 'Cancel', fallback: Routes.profile),
      _todo(
        Routes.cancelDone,
        'Membership cancelled',
        fallback: Routes.profile,
      ),
      _todo(Routes.privacy, 'Privacy', fallback: Routes.settings),
      _todo(Routes.devices, 'Signed-in devices', fallback: Routes.settings),
      _todo(Routes.deleteAccount, 'Delete account', fallback: Routes.privacy),
      _todo(Routes.support, 'Support', fallback: Routes.help),
      _todo(Routes.feedback, 'App feedback', fallback: Routes.help),
      _todo(
        Routes.beyond,
        'Wallet, watch and widgets',
        fallback: Routes.profile,
      ),
      _todo(
        Routes.liveActivity,
        'Lock screen and alerts',
        fallback: Routes.beyond,
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
