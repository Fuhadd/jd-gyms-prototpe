import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/device/device_info.dart';
import '../../../core/providers.dart';

class MagicLinkSent {
  const MagicLinkSent({
    required this.email,
    required this.expiresInS,
    required this.resendAfterS,
    this.devCode,
    this.devLink,
  });

  final String email;
  final int expiresInS;
  final int resendAfterS;

  /// Only from a dev API: lets the prototype show the email it would have sent.
  final String? devCode;
  final String? devLink;

  String? get devToken =>
      devLink == null ? null : Uri.parse(devLink!).queryParameters['token'];

  factory MagicLinkSent.fromJson(String email, Map<String, dynamic> j) =>
      MagicLinkSent(
        email: email,
        expiresInS: j['expires_in_s'] as int,
        resendAfterS: j['resend_after_s'] as int,
        devCode: j['dev_code'] as String?,
        devLink: j['dev_link'] as String?,
      );
}

class AuthRepository {
  AuthRepository(this._api);
  final ApiClient _api;

  Future<MagicLinkSent> requestLink(String email) async {
    final j = await _api.post(
      '/auth/magic-link',
      body: {'email': email.trim()},
    );
    return MagicLinkSent.fromJson(email.trim(), j as Map<String, dynamic>);
  }

  /// Returns the token response for the session.
  Future<Map<String, dynamic>> verifyToken(String token) async =>
      await _api.post(
            '/auth/verify',
            body: {'token': token, 'device': deviceInfo()},
          )
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> verifyCode(String email, String code) async =>
      await _api.post(
            '/auth/verify',
            body: {'email': email, 'code': code, 'device': deviceInfo()},
          )
          as Map<String, dynamic>;
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(apiClientProvider)),
);

/// The last link requested, so Check your email can show the address and countdown.
final magicLinkProvider = StateProvider<MagicLinkSent?>((ref) => null);

/// Where to go once signed in, if the member arrived from a link.
final signInNextProvider = StateProvider<String?>((ref) => null);
