import 'package:flutter/services.dart';

/// Keeps only digits and inserts [separator] after the given group sizes.
class GroupedDigitsFormatter extends TextInputFormatter {
  GroupedDigitsFormatter(this.groups, {this.separator = ' '})
    : maxDigits = groups.fold(0, (a, b) => a + b);

  /// e.g. [2, 2, 4] for a date, [4, 4, 4, 4, 3] for a card.
  final List<int> groups;
  final String separator;
  final int maxDigits;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    // Deleting a separator should delete the digit before it.
    final oldDigits = oldValue.text.replaceAll(RegExp(r'\D'), '');
    if (newValue.text.length < oldValue.text.length &&
        digits == oldDigits &&
        digits.isNotEmpty) {
      digits = digits.substring(0, digits.length - 1);
    }
    if (digits.length > maxDigits) digits = digits.substring(0, maxDigits);
    final out = StringBuffer();
    var i = 0;
    for (final g in groups) {
      if (i >= digits.length) break;
      if (i > 0) out.write(separator);
      final end = (i + g).clamp(0, digits.length);
      out.write(digits.substring(i, end));
      i = end;
    }
    final text = out.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// DD / MM / YYYY
TextInputFormatter dateFormatter() =>
    GroupedDigitsFormatter(const [2, 2, 4], separator: ' / ');

/// MM / YY
TextInputFormatter expiryFormatter() =>
    GroupedDigitsFormatter(const [2, 2], separator: ' / ');

/// 4242 4242 4242 4242
TextInputFormatter cardFormatter() =>
    GroupedDigitsFormatter(const [4, 4, 4, 4, 3]);

/// 07700 900000
TextInputFormatter mobileFormatter() => GroupedDigitsFormatter(const [5, 6]);
