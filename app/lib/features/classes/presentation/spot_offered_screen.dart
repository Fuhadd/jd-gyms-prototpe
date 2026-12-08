import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/classes_repository.dart';
import '../domain/class_models.dart';
import '../../../core/util/clock.dart';

final waitlistEntryProvider = FutureProvider.autoDispose
    .family<WaitlistEntry, int>(
      (ref, id) => ref.watch(classesRepositoryProvider).waitlistEntry(id),
    );

/// A waitlist space opened up: claim it before the timer runs out, or pass it on.
class SpotOfferedScreen extends ConsumerStatefulWidget {
  const SpotOfferedScreen({super.key, required this.entryId});
  final int entryId;

  @override
  ConsumerState<SpotOfferedScreen> createState() => _SpotOfferedScreenState();
}

class _SpotOfferedScreenState extends ConsumerState<SpotOfferedScreen> {
  bool _busy = false;

  Future<void> _claim(WaitlistEntry w) async {
    setState(() => _busy = true);
    try {
      await ref.read(classesRepositoryProvider).claim(w.id);
      if (mounted) context.go(Routes.booked(w.klass.id));
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showToast(context, e.message);
      ref.invalidate(waitlistEntryProvider(widget.entryId));
    }
  }

  Future<void> _pass(WaitlistEntry w) async {
    setState(() => _busy = true);
    try {
      await ref.read(classesRepositoryProvider).passOffer(w.id, w.klass.id);
      if (!mounted) return;
      showToast(context, 'Passed on. The next person gets the space.');
      context.go(Routes.myBookings);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showToast(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final entry = ref.watch(waitlistEntryProvider(widget.entryId));
    return AppPage(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextLink(
            'Later',
            size: 15,
            onTap: () => context.go(Routes.myBookings),
          ),
        ),
        entry.when(
          loading: () => const SkeletonList(cards: 2),
          error: (e, _) => ErrorState(
            error: e,
            onRetry: () =>
                ref.invalidate(waitlistEntryProvider(widget.entryId)),
          ),
          data: (w) => EverySecond(
            builder: (context) {
              final left = w.offerExpiresAt == null
                  ? 0
                  : w.offerExpiresAt!.difference(clockNow()).inSeconds;
              final live = w.status == 'offered' && left > 0;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  Center(
                    child: SheetIcon(
                      live
                          ? Icons.celebration_outlined
                          : Icons.hourglass_bottom_rounded,
                      size: 80,
                      background: t.tint,
                      color: t.tintInk,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Semantics(
                    header: true,
                    child: Text(
                      live ? 'A space opened up' : 'This offer has ended',
                      textAlign: TextAlign.center,
                      style: AppText.display(32, t.ink).copyWith(height: 1.05),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    live
                        ? 'You were next on the waitlist.'
                        : w.status == 'waiting'
                        ? "You're still on the waitlist. We'll tell you if another space opens."
                        : 'The space went to the next person waiting.',
                    textAlign: TextAlign.center,
                    style: AppText.lead(t.mute, 16),
                  ),
                  const SizedBox(height: 24),
                  _OfferCard(
                    w: w,
                    secondsLeft: left.clamp(0, 9999),
                    live: live,
                  ),
                  const SizedBox(height: 20),
                  if (live) ...[
                    PrimaryButton(
                      'Claim my space',
                      height: 56,
                      fontSize: 17,
                      loading: _busy,
                      onPressed: _busy ? null : () => _claim(w),
                    ),
                    const SizedBox(height: 10),
                    SecondaryButton(
                      'Pass it to the next person',
                      height: 54,
                      fontSize: 15,
                      onPressed: _busy ? null : () => _pass(w),
                    ),
                  ] else
                    SecondaryButton(
                      'See my bookings',
                      onPressed: () => context.go(Routes.myBookings),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({
    required this.w,
    required this.secondsLeft,
    required this.live,
  });
  final WaitlistEntry w;
  final int secondsLeft;
  final bool live;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final c = w.klass;
    final mm = (secondsLeft ~/ 60).toString();
    final ss = (secondsLeft % 60).toString().padLeft(2, '0');
    return AppCard(
      radius: 24,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c.name, style: AppText.cardTitle(t.ink, 22)),
                    const SizedBox(height: 2),
                    Text(
                      '${c.dayLabel} ${c.timeLabel} · ${c.studio} · ${c.durationMin} min',
                      style: AppText.lead(t.mute, 14),
                    ),
                  ],
                ),
              ),
              if (live) const Pill('1 space'),
            ],
          ),
          if (live) ...[
            const SizedBox(height: 18),
            Semantics(
              label: 'Claim it within $mm minutes $ss seconds',
              excludeSemantics: true,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: t.card2,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Claim it within',
                        style: AppText.body(t.ink, 14),
                      ),
                    ),
                    Text('$mm:$ss', style: AppText.number(32, t.warn)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: (secondsLeft / (15 * 60)).clamp(0, 1),
                minHeight: 6,
                color: t.amber,
                backgroundColor: t.bar,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
