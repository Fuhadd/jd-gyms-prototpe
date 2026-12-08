import 'package:flutter/widgets.dart';

/// Standard motion. Everything respects the system "reduce motion" setting.
class Motion {
  static const fast = Duration(milliseconds: 200);

  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  static Duration of(BuildContext context, [Duration d = fast]) =>
      reduced(context) ? Duration.zero : d;
}
