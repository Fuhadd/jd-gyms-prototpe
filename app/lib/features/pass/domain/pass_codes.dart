import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Entry codes the phone can make without a signal. They match the API's
/// `services/passcodes.py`, so the gate accepts them:
///
/// * QR: `o1.<device>.<step>.<mac>`, where step is unix time / 30 and mac is the first 20
///   hex characters of `HMAC-SHA256(secret, "<device>.<step>")`.
/// * PIN: six digits, TOTP-style dynamic truncation of
///   `HMAC-SHA256(secret, "pin.<step>")`.
class PassCodes {
  static const stepSeconds = 30;

  static int step(DateTime now) =>
      now.toUtc().millisecondsSinceEpoch ~/ 1000 ~/ stepSeconds;

  /// Seconds until the code changes.
  static int secondsLeft(DateTime now) =>
      stepSeconds - (now.toUtc().millisecondsSinceEpoch ~/ 1000) % stepSeconds;

  static List<int> _mac(String secretHex, String msg) =>
      Hmac(sha256, _hex(secretHex)).convert(utf8.encode(msg)).bytes;

  static Uint8List _hex(String s) => Uint8List.fromList([
    for (var i = 0; i + 1 < s.length; i += 2)
      int.parse(s.substring(i, i + 2), radix: 16),
  ]);

  static String offlineCode(String secretHex, int deviceId, int step) {
    final mac = _mac(
      secretHex,
      '$deviceId.$step',
    ).map((b) => b.toRadixString(16).padLeft(2, '0')).join().substring(0, 20);
    return 'o1.$deviceId.$step.$mac';
  }

  static String pin(String secretHex, int step) {
    final mac = _mac(secretHex, 'pin.$step');
    final offset = mac.last & 0x0f;
    final value =
        ((mac[offset] << 24) |
            (mac[offset + 1] << 16) |
            (mac[offset + 2] << 8) |
            mac[offset + 3]) &
        0x7fffffff;
    return (value % 1000000).toString().padLeft(6, '0');
  }
}
