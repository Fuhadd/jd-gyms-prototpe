/// Every route in the app. Paths match the `route` values the API puts on notifications
/// and support links, so the same strings work as deep links
/// (`jdgymsconcept://app/classes/12`).
class Routes {
  // Signed out
  static const welcome = '/welcome';
  static const checkEmail = '/welcome/email';
  static const joinGym = '/join';
  static const joinPlan = '/join/plan';
  static const joinDetails = '/join/details';
  static const joinPay = '/join/pay';
  static const joinDone = '/join/done';
  static const setup = '/setup';
  static const verifyLink = '/auth/verify';

  // Home tab
  static const home = '/home';
  static const notifications = '/notifications';
  static const gymFinder = '/gyms';
  static String gymInfo(String id) => '/gyms/$id';
  static String liveGym(String id) => '/gyms/$id/live';
  static String contactGym(String id) => '/gyms/$id/contact';
  static const progress = '/progress';
  static const paymentFailed = '/payments/failed';

  // Pass
  static const pass = '/pass';
  static const passPin = '/pass/pin';

  // Classes tab
  static const classes = '/classes';
  static const classFilters = '/classes/filters';
  static String classDetail(int id) => '/classes/$id';
  static String booked(int id) => '/classes/$id/booked';
  static String rateClass(int id) => '/classes/$id/rate';
  static const myBookings = '/bookings';
  static String cancelBooking(int id) => '/bookings/$id/cancel';
  static String spotOffered(int id) => '/waitlist/$id/offer';

  // Rewards tab
  static const rewards = '/rewards';
  static const linkStatus = '/rewards/status';
  static String offer(String id) => '/rewards/offers/$id';
  static const refer = '/rewards/refer';

  // Profile tab
  static const profile = '/profile';
  static const details = '/profile/details';
  static const changePlan = '/membership/change-plan';
  static const freeze = '/membership/freeze';
  static const freezeDone = '/membership/freeze/done';
  static const payments = '/payments';
  static const paymentMethod = '/payments/method';
  static const cancel = '/membership/cancel';
  static const cancelDone = '/membership/cancelled';
  static const settings = '/settings';
  static const privacy = '/settings/privacy';
  static const devices = '/settings/devices';
  static const deleteAccount = '/settings/delete';
  static const help = '/help';
  static const support = '/support';
  static const feedback = '/feedback';
  static const beyond = '/beyond';
  static const liveActivity = '/beyond/alerts';

  /// Hidden demo panel, opened from the version line in Settings.
  static const demo = '/demo';

  /// Reachable without signing in.
  static bool isPublic(String path) =>
      path == welcome ||
      path.startsWith('$welcome/') ||
      path == verifyLink ||
      path == joinGym ||
      (path.startsWith('$joinGym/') && path != joinDone);
}
