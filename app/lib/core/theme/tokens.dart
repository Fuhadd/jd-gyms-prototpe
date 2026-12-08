// Generated from design-reference/tokens.json. Do not edit by hand:
// run `python3 tool/gen_tokens.py` from the repo root instead.
import 'package:flutter/material.dart';

/// Design tokens as a ThemeExtension, with the same names as tokens.json.
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.bg,
    required this.card,
    required this.card2,
    required this.ink,
    required this.mute,
    required this.line,
    required this.g,
    required this.onG,
    required this.gText,
    required this.tint,
    required this.tintInk,
    required this.tintLine,
    required this.ok,
    required this.warn,
    required this.bad,
    required this.badTint,
    required this.amber,
    required this.bar,
    required this.h1,
    required this.h2,
    required this.toggleOff,
    required this.knob,
    required this.qr,
    required this.tab,
    required this.tabLine,
    required this.tabOff,
    required this.tabOn,
    required this.tabPill,
    required this.hero,
    required this.onHero,
    required this.heroMute,
    required this.heroDeco,
  });

  final Color bg;
  final Color card;
  final Color card2;
  final Color ink;
  final Color mute;
  final Color line;
  final Color g;
  final Color onG;
  final Color gText;
  final Color tint;
  final Color tintInk;
  final Color tintLine;
  final Color ok;
  final Color warn;
  final Color bad;
  final Color badTint;
  final Color amber;
  final Color bar;
  final Color h1;
  final Color h2;
  final Color toggleOff;
  final Color knob;
  final Color qr;
  final Color tab;
  final Color tabLine;
  final Color tabOff;
  final Color tabOn;
  final Color tabPill;
  final Color hero;
  final Color onHero;
  final Color heroMute;
  final Color heroDeco;

  static const radiusCard = 20.0;
  static const radiusHero = 24.0;
  static const radiusButton = 16.0;
  static const radiusChip = 17.0;
  static const tabBarHeight = 88.0;

  static const light = AppTokens(
    bg: Color(0xFFF6F7F5),
    card: Color(0xFFFFFFFF),
    card2: Color(0xFFEFF1EE),
    ink: Color(0xFF101210),
    mute: Color(0xFF5E645E),
    line: Color(0xFFE4E7E2),
    g: Color(0xFF16C516),
    onG: Color(0xFF0B0B0B),
    gText: Color(0xFF0A7A0A),
    tint: Color(0xFFE3F5E3),
    tintInk: Color(0xFF0A4F0A),
    tintLine: Color(0xFFC9EAC9),
    ok: Color(0xFF0A7A0A),
    warn: Color(0xFF8A5A00),
    bad: Color(0xFFB3261E),
    badTint: Color(0xFFFBEAE8),
    amber: Color(0xFFFFB020),
    bar: Color(0xFFDDE0DB),
    h1: Color(0xFFCDEFCD),
    h2: Color(0xFF86DF86),
    toggleOff: Color(0xFFD5D8D3),
    knob: Color(0xFFFFFFFF),
    qr: Color(0xFFFFFFFF),
    tab: Color(0xFFFFFFFF),
    tabLine: Color(0xFFE4E7E2),
    tabOff: Color(0xFF6B716B),
    tabOn: Color(0xFF0A7A0A),
    tabPill: Color(0xFFE3F5E3),
    hero: Color(0xFF16C516),
    onHero: Color(0xFF0B0B0B),
    heroMute: Color(0xFF0B4D0B),
    heroDeco: Color(0xFF2BD12B),
  );

  static const dark = AppTokens(
    bg: Color(0xFF0F1110),
    card: Color(0xFF181B19),
    card2: Color(0xFF222623),
    ink: Color(0xFFF1F3F1),
    mute: Color(0xFFA0A7A0),
    line: Color(0xFF2A2F2B),
    g: Color(0xFF16C516),
    onG: Color(0xFF0B0B0B),
    gText: Color(0xFF5BE05B),
    tint: Color(0xFF15301A),
    tintInk: Color(0xFFA6EDA6),
    tintLine: Color(0xFF24502C),
    ok: Color(0xFF5BE05B),
    warn: Color(0xFFFFC44D),
    bad: Color(0xFFFF7A70),
    badTint: Color(0xFF3A1C1A),
    amber: Color(0xFFFFB020),
    bar: Color(0xFF2E332F),
    h1: Color(0xFF1E4A26),
    h2: Color(0xFF2F8A2F),
    toggleOff: Color(0xFF3A413A),
    knob: Color(0xFFF1F3F1),
    qr: Color(0xFFFFFFFF),
    tab: Color(0xFF141715),
    tabLine: Color(0xFF2A2F2B),
    tabOff: Color(0xFF8F968F),
    tabOn: Color(0xFF5BE05B),
    tabPill: Color(0xFF15301A),
    hero: Color(0xFF15301A),
    onHero: Color(0xFFF1F3F1),
    heroMute: Color(0xFFA6EDA6),
    heroDeco: Color(0xFF1B3D21),
  );

  @override
  AppTokens copyWith({
    Color? bg,
    Color? card,
    Color? card2,
    Color? ink,
    Color? mute,
    Color? line,
    Color? g,
    Color? onG,
    Color? gText,
    Color? tint,
    Color? tintInk,
    Color? tintLine,
    Color? ok,
    Color? warn,
    Color? bad,
    Color? badTint,
    Color? amber,
    Color? bar,
    Color? h1,
    Color? h2,
    Color? toggleOff,
    Color? knob,
    Color? qr,
    Color? tab,
    Color? tabLine,
    Color? tabOff,
    Color? tabOn,
    Color? tabPill,
    Color? hero,
    Color? onHero,
    Color? heroMute,
    Color? heroDeco,
  }) {
    return AppTokens(
      bg: bg ?? this.bg,
      card: card ?? this.card,
      card2: card2 ?? this.card2,
      ink: ink ?? this.ink,
      mute: mute ?? this.mute,
      line: line ?? this.line,
      g: g ?? this.g,
      onG: onG ?? this.onG,
      gText: gText ?? this.gText,
      tint: tint ?? this.tint,
      tintInk: tintInk ?? this.tintInk,
      tintLine: tintLine ?? this.tintLine,
      ok: ok ?? this.ok,
      warn: warn ?? this.warn,
      bad: bad ?? this.bad,
      badTint: badTint ?? this.badTint,
      amber: amber ?? this.amber,
      bar: bar ?? this.bar,
      h1: h1 ?? this.h1,
      h2: h2 ?? this.h2,
      toggleOff: toggleOff ?? this.toggleOff,
      knob: knob ?? this.knob,
      qr: qr ?? this.qr,
      tab: tab ?? this.tab,
      tabLine: tabLine ?? this.tabLine,
      tabOff: tabOff ?? this.tabOff,
      tabOn: tabOn ?? this.tabOn,
      tabPill: tabPill ?? this.tabPill,
      hero: hero ?? this.hero,
      onHero: onHero ?? this.onHero,
      heroMute: heroMute ?? this.heroMute,
      heroDeco: heroDeco ?? this.heroDeco,
    );
  }

  @override
  AppTokens lerp(ThemeExtension<AppTokens>? other, double t) {
    if (other is! AppTokens) return this;
    return AppTokens(
      bg: Color.lerp(bg, other.bg, t)!,
      card: Color.lerp(card, other.card, t)!,
      card2: Color.lerp(card2, other.card2, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      mute: Color.lerp(mute, other.mute, t)!,
      line: Color.lerp(line, other.line, t)!,
      g: Color.lerp(g, other.g, t)!,
      onG: Color.lerp(onG, other.onG, t)!,
      gText: Color.lerp(gText, other.gText, t)!,
      tint: Color.lerp(tint, other.tint, t)!,
      tintInk: Color.lerp(tintInk, other.tintInk, t)!,
      tintLine: Color.lerp(tintLine, other.tintLine, t)!,
      ok: Color.lerp(ok, other.ok, t)!,
      warn: Color.lerp(warn, other.warn, t)!,
      bad: Color.lerp(bad, other.bad, t)!,
      badTint: Color.lerp(badTint, other.badTint, t)!,
      amber: Color.lerp(amber, other.amber, t)!,
      bar: Color.lerp(bar, other.bar, t)!,
      h1: Color.lerp(h1, other.h1, t)!,
      h2: Color.lerp(h2, other.h2, t)!,
      toggleOff: Color.lerp(toggleOff, other.toggleOff, t)!,
      knob: Color.lerp(knob, other.knob, t)!,
      qr: Color.lerp(qr, other.qr, t)!,
      tab: Color.lerp(tab, other.tab, t)!,
      tabLine: Color.lerp(tabLine, other.tabLine, t)!,
      tabOff: Color.lerp(tabOff, other.tabOff, t)!,
      tabOn: Color.lerp(tabOn, other.tabOn, t)!,
      tabPill: Color.lerp(tabPill, other.tabPill, t)!,
      hero: Color.lerp(hero, other.hero, t)!,
      onHero: Color.lerp(onHero, other.onHero, t)!,
      heroMute: Color.lerp(heroMute, other.heroMute, t)!,
      heroDeco: Color.lerp(heroDeco, other.heroDeco, t)!,
    );
  }
}
