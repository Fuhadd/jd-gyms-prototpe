import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// White (or dark) card with a 1px hairline, radius 20 and no shadow.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = AppTokens.radiusCard,
    this.onTap,
    this.color,
    this.borderColor,
    this.borderWidth = 1,
    this.semanticLabel,
    this.height,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;
  final double borderWidth;
  final String? semanticLabel;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: borderWidth == 0
          ? BorderSide.none
          : BorderSide(color: borderColor ?? t.line, width: borderWidth),
    );
    Widget body = Padding(padding: padding, child: child);
    // A minimum, so larger text grows the card instead of overflowing it.
    if (height != null) {
      body = ConstrainedBox(
        constraints: BoxConstraints(minHeight: height!),
        child: body,
      );
    }
    Widget card = Material(
      color: color ?? t.card,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: onTap == null ? body : InkWell(onTap: onTap, child: body),
    );
    if (semanticLabel != null) {
      card = Semantics(
        label: semanticLabel,
        button: onTap != null,
        onTap: onTap,
        excludeSemantics: true,
        child: card,
      );
    } else if (onTap != null) {
      card = Semantics(button: true, child: card);
    }
    return card;
  }
}

/// Soft green card used for the current or chosen thing, with green-ink text.
class TintCard extends StatelessWidget {
  const TintCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 22,
    this.onTap,
    this.outlined = false,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;

  /// Draws the 1.5px green border used for a selected option.
  final bool outlined;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AppCard(
      color: t.tint,
      borderColor: outlined ? t.g : t.tintLine,
      borderWidth: outlined ? 1.5 : 0,
      radius: radius,
      padding: padding,
      onTap: onTap,
      semanticLabel: semanticLabel,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: t.tintInk),
        child: child,
      ),
    );
  }
}

/// A rounded square holding an icon, as used at the start of list rows.
class IconTile extends StatelessWidget {
  const IconTile(
    this.icon, {
    super.key,
    this.size = 36,
    this.radius = 12,
    this.background,
    this.color,
    this.iconSize = 20,
  });

  final IconData icon;
  final double size;
  final double radius;
  final Color? background;
  final Color? color;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background ?? t.card2,
        borderRadius: BorderRadius.circular(radius),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize, color: color ?? t.ink),
    );
  }
}

/// Small rounded label like "Works offline" or "Full".
class Pill extends StatelessWidget {
  const Pill(
    this.label, {
    super.key,
    this.background,
    this.color,
    this.icon,
    this.height = 24,
  });

  final String label;
  final Color? background;
  final Color? color;
  final IconData? icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final fg = color ?? t.tintInk;
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: background ?? t.tint,
        borderRadius: BorderRadius.circular(height / 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.smallStrong(fg, 12),
            ),
          ),
        ],
      ),
    );
  }
}

/// Thin progress segments, as on Home ("This week") and the join steps.
class Segments extends StatelessWidget {
  const Segments({
    super.key,
    required this.total,
    required this.filled,
    this.height = 6,
    this.gap = 4,
  });

  final int total;
  final int filled;
  final double height;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Row(
      children: [
        for (var i = 0; i < total; i++) ...[
          if (i > 0) SizedBox(width: gap),
          Expanded(
            child: Container(
              height: height,
              decoration: BoxDecoration(
                color: i < filled ? t.g : t.bar,
                borderRadius: BorderRadius.circular(height / 2),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// A rounded progress bar on the `bar` track.
class ProgressBar extends StatelessWidget {
  const ProgressBar({
    super.key,
    required this.value,
    this.height = 6,
    this.color,
  });

  final double value;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: value.clamp(0, 1).toDouble(),
        minHeight: height,
        color: color ?? t.g,
        backgroundColor: t.bar,
      ),
    );
  }
}

/// Parses an API colour such as "#E3B23C"; null when it isn't one.
Color? colorFromHex(String? hex) {
  final h = hex?.replaceFirst('#', '');
  if (h == null || h.length != 6) return null;
  final v = int.tryParse(h, radix: 16);
  return v == null ? null : Color(0xFF000000 | v);
}
