import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum _Kind { primary, secondary, destructive }

class _AppButton extends StatelessWidget {
  const _AppButton({
    required this.kind,
    required this.label,
    this.onPressed,
    this.icon,
    this.loading = false,
    this.height = 56,
    this.fontSize = 16,
  });

  final _Kind kind;
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final enabled = onPressed != null && !loading;
    final (Color bg, Color fg, BorderSide side) = switch (kind) {
      _Kind.primary when onPressed == null => (
        t.card2,
        t.mute,
        BorderSide.none,
      ),
      _Kind.primary => (t.g, t.onG, BorderSide.none),
      _Kind.secondary => (t.card, t.ink, BorderSide(color: t.line)),
      _Kind.destructive => (
        t.card,
        t.bad,
        BorderSide(color: t.bad, width: 1.5),
      ),
    };
    final content = Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (loading)
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: fg),
          )
        else ...[
          if (icon != null) ...[
            Icon(icon, size: 20, color: fg),
            const SizedBox(width: 10),
          ],
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: AppText.button(fg, fontSize),
            ),
          ),
        ],
      ],
    );
    return Semantics(
      button: true,
      enabled: enabled,
      label: loading ? '$label, loading' : label,
      onTap: enabled ? onPressed : null,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Material(
          color: bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusButton),
            side: side,
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

/// Green button with near-black text. The main action on a screen.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
    this.label, {
    super.key,
    this.onPressed,
    this.icon,
    this.loading = false,
    this.height = 56,
    this.fontSize = 16,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) => _AppButton(
    kind: _Kind.primary,
    label: label,
    onPressed: onPressed,
    icon: icon,
    loading: loading,
    height: height,
    fontSize: fontSize,
  );
}

/// Card-coloured button with a hairline.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton(
    this.label, {
    super.key,
    this.onPressed,
    this.icon,
    this.loading = false,
    this.height = 56,
    this.fontSize = 16,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) => _AppButton(
    kind: _Kind.secondary,
    label: label,
    onPressed: onPressed,
    icon: icon,
    loading: loading,
    height: height,
    fontSize: fontSize,
  );
}

/// Red-outlined button for actions that remove or end something.
class DestructiveButton extends StatelessWidget {
  const DestructiveButton(
    this.label, {
    super.key,
    this.onPressed,
    this.icon,
    this.loading = false,
    this.height = 56,
    this.fontSize = 16,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) => _AppButton(
    kind: _Kind.destructive,
    label: label,
    onPressed: onPressed,
    icon: icon,
    loading: loading,
    height: height,
    fontSize: fontSize,
  );
}

/// Small green text link like "All classes".
class TextLink extends StatelessWidget {
  const TextLink(this.label, {super.key, required this.onTap, this.size = 14});
  final String label;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Align(
            widthFactor: 1,
            child: Text(
              label,
              style: AppText.bodyStrong(context.tok.gText, size),
            ),
          ),
        ),
      ),
    );
  }
}
