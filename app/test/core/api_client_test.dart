import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/api/api_client.dart';
import 'package:jd_gyms_concept/core/api/api_exception.dart';
import 'package:jd_gyms_concept/core/api/cached_fetch.dart';
import 'package:jd_gyms_concept/core/api/token_holder.dart';
import 'package:jd_gyms_concept/core/storage/local_store.dart';
import 'package:jd_gyms_concept/core/storage/secure_store.dart';

import '../helpers.dart';

const _creds = Credentials(
  accessToken: 'old-access',
  refreshToken: 'old-refresh',
  deviceId: 7,
  passSecret: 'aa',
  memberId: 1,
  firstName: 'Alex',
  email: 'alex@example.com',
);

void main() {
  late TokenHolder tokens;
  late NetworkStatus network;
  var forceOffline = false;

  ApiClient client(FakeAdapter adapter) => ApiClient(
    tokens: tokens,
    network: network,
    forceOffline: () => forceOffline,
    baseUrl: 'http://test/v1',
    adapter: adapter,
  );

  setUp(() async {
    tokens = TokenHolder(MemorySecureStore(_creds));
    await tokens.load();
    network = NetworkStatus();
    forceOffline = false;
  });

  test('adds the bearer token', () async {
    final a = FakeAdapter((o) => const FakeReply(200, {'ok': true}));
    await client(a).get('/members/me');
    expect(a.requests.single.headers['Authorization'], 'Bearer old-access');
  });

  test('maps the error envelope to ApiException', () async {
    final a = FakeAdapter(
      (o) => FakeReply(409, apiError('class_full', 'This class is full.')),
    );
    await expectLater(
      client(a).post('/classes/1/book'),
      throwsA(
        isA<ApiException>()
            .having((e) => e.code, 'code', 'class_full')
            .having((e) => e.status, 'status', 409)
            .having((e) => e.message, 'message', 'This class is full.'),
      ),
    );
  });

  test('refreshes an expired token once and retries the request', () async {
    final a = FakeAdapter((o) {
      if (o.path == '/auth/refresh') {
        return const FakeReply(200, {
          'access_token': 'new-access',
          'refresh_token': 'new-refresh',
          'token_type': 'bearer',
          'expires_in': 900,
          'device_id': 7,
          'pass_secret': 'bb',
          'member': {
            'id': 1,
            'full_name': 'Alex Morgan',
            'first_name': 'Alex',
            'email': 'a',
          },
        });
      }
      if (o.headers['Authorization'] == 'Bearer old-access') {
        return FakeReply(401, apiError('token_expired', 'Expired'));
      }
      return const FakeReply(200, {'ok': true});
    });
    final res = await client(a).get('/members/me');
    expect(res, {'ok': true});
    expect(tokens.current!.accessToken, 'new-access');
    expect(tokens.current!.refreshToken, 'new-refresh');
    expect(tokens.current!.passSecret, 'bb');
    expect(a.requests.map((r) => r.path), [
      '/members/me',
      '/auth/refresh',
      '/members/me',
    ]);
  });

  test('clears credentials when the refresh token is rejected', () async {
    final a = FakeAdapter((o) {
      if (o.path == '/auth/refresh') {
        return FakeReply(401, apiError('invalid_refresh', 'Signed out'));
      }
      return FakeReply(401, apiError('token_expired', 'Expired'));
    });
    await expectLater(
      client(a).get('/members/me'),
      throwsA(
        isA<ApiException>().having((e) => e.code, 'code', 'invalid_refresh'),
      ),
    );
    expect(tokens.current, isNull);
  });

  test('marks offline on connection errors and when forced', () async {
    final a = FakeAdapter((o) => const FakeReply(200, {}))..offline = true;
    await expectLater(
      client(a).get('/gyms'),
      throwsA(isA<ApiException>().having((e) => e.isOffline, 'offline', true)),
    );
    expect(network.offline, isTrue);

    a.offline = false;
    await client(a).get('/gyms');
    expect(network.offline, isFalse);

    forceOffline = true;
    await expectLater(client(a).get('/gyms'), throwsA(isA<ApiException>()));
    expect(network.offline, isTrue);
  });

  test('fetchCached falls back to saved data when offline', () async {
    final store = LocalStore.memory();
    final a = FakeAdapter((o) => const FakeReply(200, {'count': 38}));
    final c = client(a);
    Future<Loaded<int>> load() => fetchCached(
      store: store,
      key: 'gym',
      fetch: () => c.get('/gyms/wigan/occupancy'),
      parse: (j) => (j as Map)['count'] as int,
    );
    final online = await load();
    expect(online.value, 38);
    expect(online.fromCache, isFalse);

    a.offline = true;
    final cached = await load();
    expect(cached.value, 38);
    expect(cached.fromCache, isTrue);

    await store.clearCache();
    await expectLater(load(), throwsA(isA<ApiException>()));
  });
}
