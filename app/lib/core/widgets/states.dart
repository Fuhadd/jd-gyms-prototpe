import 'package:flutter/material.dart';

import '../api/api_exception.dart';
import '../theme/app_theme.dart';
import 'buttons.dart';
import 'motion.dart';

/// Shown when a list has nothing in it.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    this.body,
    this.icon = Icons.inbox_outlined,
    this.action,
    this.onAction,
  });

  final String title;
  final String? body;
  final IconData icon;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(color: t.card2, shape: BoxShape.circle),
            child: Icon(icon, size: 28, color: t.mute),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppText.cardTitle(t.ink, 19),
          ),
          if (body != null) ...[
            const SizedBox(height: 6),
            Text(
              body!,
              textAlign: TextAlign.center,
              style: AppText.lead(t.mute, 14),
            ),
          ],
          if (action != null) ...[
            const SizedBox(height: 18),
            SizedBox(
              width: 220,
              child: SecondaryButton(
                action!,
                height: 48,
                fontSize: 15,
                onPressed: onAction,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Shown when loading failed, with a retry button.
class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.error, required this.onRetry});
  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final e = error;
    final offline = e is ApiException && e.isOffline;
    final title = offline ? "You're offline" : "Couldn't load this";
    final body = e is ApiException
        ? e.message
        : 'Something went wrong. Please try again.';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: offline ? t.card2 : t.badTint,
              shape: BoxShape.circle,
            ),
            child: Icon(
              offline ? Icons.wifi_off_rounded : Icons.error_outline_rounded,
              size: 28,
              color: offline ? t.mute : t.bad,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppText.cardTitle(t.ink, 19),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: AppText.lead(t.mute, 14),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: 200,
            child: PrimaryButton(
              'Try again',
              height: 48,
              fontSize: 15,
              icon: Icons.refresh_rounded,
              onPressed: onRetry,
            ),
          ),
        ],
      ),
    );
  }
}

/// Strip shown at the top of a screen when it is showing saved data.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, this.text = 'Offline, showing saved info'});
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: t.card2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: t.line),
        ),
        child: Row(
          children: [
            Icon(Icons.cloud_off_rounded, size: 18, color: t.mute),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: AppText.small(t.ink))),
          ],
        ),
      ),
    );
  }
}

/// A grey placeholder block that gently pulses while content loads.
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, this.height = 16, this.width, this.radius = 10});
  final double height;
  final double? width;
  final double radius;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _c.stop();
      _c.value = .5;
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Container(
        height: widget.height,
        width: widget.width,
        decoration: BoxDecoration(
          color: Color.lerp(t.card2, t.line, _c.value),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
    );
  }
}

/// A typical loading layout: a title line and a few card-shaped blocks.
class SkeletonList extends StatelessWidget {
  const SkeletonList({
    super.key,
    this.cards = 4,
    this.cardHeight = 84,
    this.header = true,
  });
  final int cards;
  final double cardHeight;
  final bool header;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading',
      liveRegion: true,
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (header) ...[
            const Skeleton(height: 14, width: 140),
            const SizedBox(height: 10),
            const Skeleton(height: 28, width: 220),
            const SizedBox(height: 20),
          ],
          for (var i = 0; i < cards; i++) ...[
            Skeleton(height: cardHeight, radius: 20),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
