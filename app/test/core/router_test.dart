import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/router/router.dart';
import 'package:jd_gyms_concept/core/session/session.dart';
import 'package:jd_gyms_concept/core/storage/secure_store.dart';

const _c = Credentials(
  accessToken: 'a',
  refreshToken: 'r',
  deviceId: 1,
  passSecret: 's',
  memberId: 1,
  firstName: 'Alex',
  email: 'alex@example.com',
);

void main() {
  const out = SessionState.signedOut();
  const signedIn = SessionState(AuthStatus.signedIn, _c);

  test('signed-out members are sent to welcome, keeping the link', () {
    expect(
      redirectFor(out, Uri.parse('/classes/12')),
      '/welcome?next=%2Fclasses%2F12',
    );
    expect(redirectFor(out, Uri.parse('/')), '/welcome');
    expect(redirectFor(out, Uri.parse('/join/plan')), isNull);
  });

  test('signed-in members skip welcome and follow the saved link', () {
    expect(redirectFor(signedIn, Uri.parse('/welcome')), '/home');
    expect(
      redirectFor(signedIn, Uri.parse('/welcome?next=%2Fclasses%2F12')),
      '/classes/12',
    );
    expect(redirectFor(signedIn, Uri.parse('/classes/12')), isNull);
  });
}
