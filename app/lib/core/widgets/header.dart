import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';
import 'motion.dart';

/// 42pt round back button. Pops if there is somewhere to go back to, otherwise goes to
/// [fallback] (useful when the screen was opened from a notification or link).
class BackCircleButton extends StatelessWidget {
  const BackCircleButton({
    super.key,
    this.fallback = '/home',
    this.onPressed,
    this.icon,
    this.label,
  });
  final String fallback;
  final VoidCallback? onPressed;
  final IconData? icon;

  /// Screen reader label when used for something other than back or close.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label: label ?? (icon == Icons.close_rounded ? 'Close' : 'Back'),
      onTap: onPressed ?? () => goBack(context, fallback),
      excludeSemantics: true,
      child: SizedBox(
        width: 44,
        height: 44,
        child: Center(
          child: Material(
            color: t.card,
            shape: CircleBorder(side: BorderSide(color: t.line)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed ?? () => goBack(context, fallback),
              child: SizedBox(
                width: 42,
                height: 42,
                child: Icon(
                  icon ?? Icons.chevron_left_rounded,
                  size: 24,
                  color: t.ink,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pops the current route or, with nothing to pop, goes to [fallback].
void goBack(BuildContext context, String fallback) {
  final router = GoRouter.of(context);
  if (router.canPop()) {
    router.pop();
  } else {
    router.go(fallback);
  }
}

/// Back button and a 24pt title, used at the top of most inner screens.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader(
    this.title, {
    super.key,
    this.fallback = '/home',
    this.trailing,
    this.showBack = true,
    this.onBack,
  });

  final String title;
  final String fallback;
  final Widget? trailing;
  final bool showBack;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBack) ...[
          BackCircleButton(fallback: fallback, onPressed: onBack),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: AppText.title(context.tok.ink)),
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// "Step 2 of 4" with segments, beside a back button, for the join flow.
class StepProgress extends StatelessWidget {
  const StepProgress({super.key, required this.step, required this.total});
  final int step;
  final int total;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      label: 'Step $step of $total',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Step $step of $total', style: AppText.small(t.mute)),
          const SizedBox(height: 6),
          Row(
            children: [
              for (var i = 0; i < total; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Expanded(
                  child: AnimatedContainer(
                    duration: Motion.of(context),
                    height: 5,
                    decoration: BoxDecoration(
                      color: i < step ? t.g : t.bar,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// The "JD GYMS" wordmark built from text: a round JD badge and the word GYMS. The badge
/// is the same near-black in both themes, as in the designs.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key, this.scale = 1});
  final double scale;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      label: 'JD Gyms Concept',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36 * scale,
            height: 36 * scale,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: t.onG, shape: BoxShape.circle),
            child: Text(
              'JD',
              style: AppText.number(
                15 * scale,
                t.qr,
              ).copyWith(fontStyle: FontStyle.italic),
            ),
          ),
          SizedBox(width: 10 * scale),
          Text(
            'GYMS',
            style: AppText.bodyStrong(
              t.ink,
              17 * scale,
            ).copyWith(letterSpacing: .04 * 17 * scale),
          ),
        ],
      ),
    );
  }
}
