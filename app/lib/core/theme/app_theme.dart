import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'tokens.dart';

export 'tokens.dart';

/// Builds light and dark [ThemeData] from [AppTokens]. Feature code reads colours through
/// `context.tok` and text styles through [AppText], never hard-coded values.
class AppTheme {
  static const fontFamily = 'Manrope';

  static ThemeData light() => _build(AppTokens.light, Brightness.light);
  static ThemeData dark() => _build(AppTokens.dark, Brightness.dark);

  static ThemeData _build(AppTokens t, Brightness b) {
    final scheme = ColorScheme(
      brightness: b,
      primary: t.g,
      onPrimary: t.onG,
      secondary: t.tint,
      onSecondary: t.tintInk,
      error: t.bad,
      onError: t.card,
      surface: t.bg,
      onSurface: t.ink,
      surfaceContainerHighest: t.card2,
      outline: t.line,
    );
    final base = ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: t.bg,
      canvasColor: t.bg,
      dividerColor: t.line,
      splashFactory: InkSparkle.splashFactory,
      extensions: [t],
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: _ReducibleTransitions(
            FadeForwardsPageTransitionsBuilder(),
          ),
          TargetPlatform.iOS: _ReducibleTransitions(
            CupertinoPageTransitionsBuilder(),
          ),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: t.bg,
        foregroundColor: t.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: b == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: t.g,
        selectionColor: t.h2.withValues(alpha: 0.5),
        selectionHandleColor: t.g,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: t.ink,
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          color: t.bg,
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: t.g),
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: t.ink,
        displayColor: t.ink,
        fontFamily: fontFamily,
      ),
    );
  }
}

extension TokensX on BuildContext {
  AppTokens get tok => Theme.of(this).extension<AppTokens>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}

/// Text styles from the designs. Headings are Manrope 800 in sentence case with tight
/// tracking; numbers use tabular figures.
class AppText {
  static const _tnum = [FontFeature.tabularFigures()];

  static TextStyle _s(
    double size,
    FontWeight weight, {
    Color? color,
    double tracking = 0,
    double? height,
  }) => TextStyle(
    fontFamily: AppTheme.fontFamily,
    fontSize: size,
    fontWeight: weight,
    color: color,
    letterSpacing: tracking * size,
    height: height,
    fontFeatures: _tnum,
  );

  /// Big page titles (Home greeting, Classes, Rewards): 30 / 800.
  static TextStyle h1([Color? c]) =>
      _s(30, FontWeight.w800, color: c, tracking: -.025);

  /// Display headings on flow screens ("Check your email", "Cancel your membership").
  static TextStyle display(double size, [Color? c]) =>
      _s(size, FontWeight.w800, color: c, tracking: -.025, height: 1.05);

  /// Screen titles next to a back button: 24 / 800.
  static TextStyle title([Color? c]) =>
      _s(24, FontWeight.w800, color: c, tracking: -.025);

  /// Section headings like "Up next": 19 / 800.
  static TextStyle h2([Color? c]) =>
      _s(19, FontWeight.w800, color: c, tracking: -.025);

  /// Card titles (17 / 800 by default).
  static TextStyle cardTitle([Color? c, double size = 17]) =>
      _s(size, FontWeight.w800, color: c, tracking: -.025);

  /// Big tabular numbers (counts, prices, timers).
  static TextStyle number(double size, [Color? c]) =>
      _s(size, FontWeight.w800, color: c, tracking: -.04, height: .95);

  static TextStyle body([Color? c, double size = 15]) =>
      _s(size, FontWeight.w700, color: c);
  static TextStyle bodyStrong([Color? c, double size = 15]) =>
      _s(size, FontWeight.w800, color: c);
  static TextStyle lead([Color? c, double size = 15]) =>
      _s(size, FontWeight.w600, color: c, height: 1.45);
  static TextStyle small([Color? c, double size = 13]) =>
      _s(size, FontWeight.w700, color: c);
  static TextStyle smallStrong([Color? c, double size = 13]) =>
      _s(size, FontWeight.w800, color: c);
  static TextStyle caption([Color? c, double size = 12]) =>
      _s(size, FontWeight.w600, color: c);
  static TextStyle mono([Color? c, double size = 22]) => TextStyle(
    fontFamily: 'Menlo',
    fontFamilyFallback: const ['Courier', 'monospace'],
    fontSize: size,
    fontWeight: FontWeight.w800,
    letterSpacing: size * .06,
    color: c,
  );
  static TextStyle button([Color? c, double size = 16]) =>
      _s(size, FontWeight.w800, color: c);
}

/// Uses [inner] unless the system asks for reduced motion, then swaps pages instantly.
class _ReducibleTransitions extends PageTransitionsBuilder {
  const _ReducibleTransitions(this.inner);
  final PageTransitionsBuilder inner;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    return inner.buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }
}
