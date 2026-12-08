"""Regenerate app/lib/core/theme/tokens.dart from design-reference/tokens.json."""

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
t = json.loads((ROOT / "design-reference/tokens.json").read_text())
keys = list(t["light"].keys())


def c(h: str) -> str:
    return f"Color(0xFF{h[1:].upper()})"


out = [
    "// Generated from design-reference/tokens.json. Do not edit by hand:",
    "// run `python3 tool/gen_tokens.py` from the repo root instead.",
    "import 'package:flutter/material.dart';\n",
    "/// Design tokens as a ThemeExtension, with the same names as tokens.json.",
    "@immutable",
    "class AppTokens extends ThemeExtension<AppTokens> {",
    "  const AppTokens({",
    *[f"    required this.{k}," for k in keys],
    "  });\n",
    *[f"  final Color {k};" for k in keys],
    "",
    f"  static const radiusCard = {t['radius']['card']}.0;",
    f"  static const radiusHero = {t['radius']['hero']}.0;",
    f"  static const radiusButton = {t['radius']['button']}.0;",
    f"  static const radiusChip = {t['radius']['chip']}.0;",
    "  static const tabBarHeight = 88.0;\n",
]
for mode in ("light", "dark"):
    out += [f"  static const {mode} = AppTokens(", *[f"    {k}: {c(t[mode][k])}," for k in keys], "  );\n"]
out += [
    "  @override",
    "  AppTokens copyWith({",
    *[f"    Color? {k}," for k in keys],
    "  }) {",
    "    return AppTokens(",
    *[f"      {k}: {k} ?? this.{k}," for k in keys],
    "    );",
    "  }\n",
    "  @override",
    "  AppTokens lerp(ThemeExtension<AppTokens>? other, double t) {",
    "    if (other is! AppTokens) return this;",
    "    return AppTokens(",
    *[f"      {k}: Color.lerp({k}, other.{k}, t)!," for k in keys],
    "    );",
    "  }",
    "}",
]
(ROOT / "app/lib/core/theme/tokens.dart").write_text("\n".join(out) + "\n")
print("Wrote app/lib/core/theme/tokens.dart")
