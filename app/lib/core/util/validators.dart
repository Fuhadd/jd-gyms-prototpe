import 'clock.dart';

/// Client-side checks that mirror the API, so most mistakes are caught before sending.
/// The API checks again and its messages win.
class Validators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? name(String v) {
    final s = v.trim();
    if (s.length < 2 || !RegExp('[A-Za-z]').hasMatch(s)) {
      return 'Enter your full name.';
    }
    if (s.length > 80) return 'Name is too long.';
    return null;
  }

  static String? email(String v) => _email.hasMatch(v.trim())
      ? null
      : 'Enter an email address, like name@example.com.';

  static String? mobile(String v) {
    var d = v.replaceAll(RegExp(r'[\s()-]'), '');
    if (d.startsWith('+44')) d = '0${d.substring(3)}';
    return RegExp(r'^07\d{9}$').hasMatch(d)
        ? null
        : 'Enter a UK mobile number, like 07700 900000.';
  }

  /// Parses DD / MM / YYYY. Returns null when it isn't a real date.
  static DateTime? parseDate(String v) {
    final d = v.replaceAll(RegExp(r'\D'), '');
    if (d.length != 8) return null;
    final day = int.parse(d.substring(0, 2));
    final month = int.parse(d.substring(2, 4));
    final year = int.parse(d.substring(4));
    final dt = DateTime(year, month, day);
    if (dt.year != year || dt.month != month || dt.day != day) return null;
    return dt;
  }

  static String? dateOfBirth(String v, {DateTime? today}) {
    final dt = parseDate(v);
    if (dt == null) return 'Enter your date of birth, like 14 / 03 / 1994.';
    final now = today ?? clockNow();
    if (!dt.isBefore(DateTime(now.year, now.month, now.day))) {
      return 'Enter a date in the past.';
    }
    var age = now.year - dt.year;
    if (now.month < dt.month || (now.month == dt.month && now.day < dt.day)) {
      age--;
    }
    if (age < 16) return 'You need to be 16 or over to join in the app.';
    if (age > 110) return 'Check the year.';
    return null;
  }

  static bool luhn(String digits) {
    var total = 0;
    for (var i = 0; i < digits.length; i++) {
      var d = int.parse(digits[digits.length - 1 - i]);
      if (i.isOdd) {
        d *= 2;
        if (d > 9) d -= 9;
      }
      total += d;
    }
    return total % 10 == 0;
  }

  static String? cardNumber(String v) {
    final d = v.replaceAll(RegExp(r'\D'), '');
    return d.length >= 13 && d.length <= 19 && luhn(d)
        ? null
        : 'Check the card number.';
  }

  /// Returns (month, year) from MM / YY, or null.
  static (int, int)? parseExpiry(String v) {
    final d = v.replaceAll(RegExp(r'\D'), '');
    if (d.length != 4) return null;
    return (int.parse(d.substring(0, 2)), int.parse(d.substring(2)));
  }

  static String? expiry(String v, {DateTime? today}) {
    final e = parseExpiry(v);
    final now = today ?? clockNow();
    if (e == null || e.$1 < 1 || e.$1 > 12) return 'Check the expiry date.';
    final year = 2000 + e.$2;
    if (year < now.year || (year == now.year && e.$1 < now.month)) {
      return 'Check the expiry date.';
    }
    return null;
  }

  static String? cvc(String v) => RegExp(r'^\d{3,4}$').hasMatch(v.trim())
      ? null
      : 'Check the security code.';
}
