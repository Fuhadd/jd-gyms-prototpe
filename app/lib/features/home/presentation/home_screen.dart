import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../classes/data/bookings_repository.dart';
import '../../classes/data/classes_repository.dart';
import '../../classes/domain/class_models.dart';
import '../../gyms/data/gyms_repository.dart';
import '../../gyms/domain/gym_models.dart';
import '../../membership/data/membership_repository.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../payments/presentation/payment_failed_card.dart';
import '../../profile/data/member_repository.dart';
import '../../progress/data/progress_repository.dart';
import '../../../core/util/clock.dart';

String greeting(DateTime now) => switch (now.hour) {
  < 12 => 'Morning',
  < 17 => 'Afternoon',
  _ => 'Evening',
};

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final member = ref.watch(memberProvider);
    final m = member.valueOrNull?.value;
    final gymId = m?.homeGym.id ?? 'wigan';
    final occ = ref.watch(occupancyProvider(gymId));
    final progress = ref.watch(progressProvider);
    final bookings = ref.watch(bookingsProvider);
    final failed = ref
        .watch(membershipProvider)
        .valueOrNull
        ?.value
        .paymentFailed;
    final toRate = ref.watch(pendingRatingProvider).valueOrNull?.klass;
    final unread =
        ref.watch(notificationsProvider).valueOrNull?.value.unreadCount ?? 0;
    final first =
        m?.firstName ?? ref.watch(sessionProvider).credentials?.firstName ?? '';
    final now = clockNow();
    final offline = [
      member,
      occ,
      progress,
      bookings,
    ].any((a) => (a.valueOrNull as Loaded?)?.fromCache ?? false);

    if (member.hasError && m == null) {
      return AppPage(
        children: [
          const SizedBox(height: 40),
          ErrorState(
            error: member.error!,
            onRetry: () => ref.invalidate(memberProvider),
          ),
        ],
      );
    }

    Future<void> refresh() async {
      ref
        ..invalidate(memberProvider)
        ..invalidate(occupancyProvider(gymId))
        ..invalidate(progressProvider)
        ..invalidate(bookingsProvider)
        ..invalidate(membershipProvider)
        ..invalidate(pendingRatingProvider)
        ..invalidate(notificationsProvider);
      try {
        await ref.read(memberProvider.future);
      } on Object {
        // The error is shown on screen.
      }
    }

    return Poll(
      interval: const Duration(seconds: 15),
      onTick: () => ref.invalidate(occupancyProvider(gymId)),
      child: AppPage(
        onRefresh: refresh,
        children: [
          if (offline) ...[const OfflineBanner(), const SizedBox(height: 8)],
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${DateFormat('EEEE d MMMM', 'en_GB').format(now)}'
                      '${m == null ? '' : ' · ${m.homeGym.name}'}',
                      style: AppText.small(t.mute),
                    ),
                    const SizedBox(height: 4),
                    Semantics(
                      header: true,
                      child: Text(
                        '${greeting(now)}, $first',
                        style: AppText.h1(t.ink),
                      ),
                    ),
                  ],
                ),
              ),
              _RoundButton(
                label: unread > 0
                    ? 'Notifications, $unread new'
                    : 'Notifications',
                onTap: () => context.go(Routes.notifications),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(Icons.notifications_none_rounded, color: t.ink),
                    if (unread > 0)
                      Positioned(
                        top: 1,
                        right: 2,
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: t.g,
                            shape: BoxShape.circle,
                            border: Border.all(color: t.card, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _RoundButton(
                label: 'Your profile',
                tinted: true,
                onTap: () => context.go(Routes.profile),
                child: Text(
                  m?.initials ?? '',
                  style: AppText.bodyStrong(t.tintInk),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (failed != null) ...[
            PaymentFailedCard(f: failed),
            const SizedBox(height: 14),
          ],
          _PassHero(onTap: () => context.push(Routes.pass)),
          const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _LiveTile(occ: occ, gymId: gymId),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _WeekTile(
                    done: progress.valueOrNull?.value.thisWeek,
                    goal: progress.valueOrNull?.value.weeklyGoal,
                  ),
                ),
              ],
            ),
          ),
          SectionHeading(
            'Up next',
            action: 'All classes',
            onAction: () => context.go(Routes.classes),
          ),
          bookings.when(
            data: (b) => _UpNext(data: b.value),
            error: (e, _) => ErrorState(
              error: e,
              onRetry: () => ref.invalidate(bookingsProvider),
            ),
            loading: () => const Skeleton(height: 86, radius: 22),
          ),
          if (toRate != null) ...[
            const SizedBox(height: 10),
            _RatePrompt(klass: toRate),
          ],
          const SizedBox(height: 10),
          if (occ.valueOrNull != null)
            _HybridRow(hybrid: occ.valueOrNull!.value.hybrid, gymId: gymId),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.label,
    required this.onTap,
    required this.child,
    this.tinted = false,
  });
  final String label;
  final VoidCallback onTap;
  final Widget child;
  final bool tinted;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: tinted ? t.tint : t.card,
        shape: CircleBorder(
          side: tinted ? BorderSide.none : BorderSide(color: t.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(width: 44, height: 44, child: Center(child: child)),
        ),
      ),
    );
  }
}

class _PassHero extends StatelessWidget {
  const _PassHero({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label: 'Entry pass. Works offline. Tap to scan in',
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: t.g,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Entry pass',
                        style: AppText.smallStrong(t.onG),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: t.qr.withValues(alpha: .55),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Works offline',
                        style: AppText.smallStrong(t.onG, 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tap to scan in',
                            style: AppText.display(26, t.onG),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Or double-click your watch',
                            style: AppText.small(t.onG),
                          ),
                        ],
                      ),
                    ),
                    const QrBox(data: 'JD GYMS CONCEPT PASS', size: 62),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LiveTile extends StatelessWidget {
  const _LiveTile({required this.occ, required this.gymId});
  final AsyncValue<Loaded<Occupancy>> occ;
  final String gymId;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final o = occ.valueOrNull?.value;
    final (dot, text) = switch (o?.level) {
      BusyLevel.veryBusy => (t.bad, t.bad),
      BusyLevel.busy => (t.amber, t.warn),
      _ => (t.g, t.ok),
    };
    final note = o == null
        ? ''
        : switch (o.level) {
            BusyLevel.quiet => 'Quiet now · go',
            BusyLevel.busy => 'Busy now',
            BusyLevel.veryBusy => 'Very busy now',
          };
    return AppCard(
      radius: 22,
      height: 132,
      onTap: () => context.go(Routes.liveGym(gymId)),
      semanticLabel: o == null
          ? 'Live gym, loading'
          : 'Live gym. ${o.count} people in. $note',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text('Live gym', style: AppText.small(t.mute))),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
              ),
            ],
          ),
          const Spacer(),
          const SizedBox(height: 12),
          if (o == null)
            const Skeleton(height: 36, width: 60)
          else
            AnimatedCount(o.count, style: AppText.number(40, t.ink)),
          const SizedBox(height: 8),
          Text(note, style: AppText.small(text), maxLines: 1),
        ],
      ),
    );
  }
}

class _WeekTile extends StatelessWidget {
  const _WeekTile({required this.done, required this.goal});
  final int? done;
  final int? goal;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AppCard(
      radius: 22,
      height: 132,
      onTap: () => context.go(Routes.progress),
      semanticLabel: done == null
          ? 'This week, loading'
          : 'This week. $done of $goal visits',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('This week', style: AppText.small(t.mute)),
          const Spacer(),
          const SizedBox(height: 12),
          if (done == null)
            const Skeleton(height: 36, width: 60)
          else
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '$done', style: AppText.number(40, t.ink)),
                  TextSpan(text: ' / $goal', style: AppText.number(20, t.mute)),
                ],
              ),
            ),
          const SizedBox(height: 12),
          Segments(total: goal ?? 4, filled: done ?? 0, height: 6),
        ],
      ),
    );
  }
}

class _UpNext extends StatelessWidget {
  const _UpNext({required this.data});
  final BookingsData data;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    // The API returns upcoming bookings only, soonest first.
    final next = data.bookings;
    if (next.isEmpty) {
      return AppCard(
        radius: 22,
        onTap: () => context.go(Routes.classes),
        semanticLabel: 'Nothing booked. Find a class',
        child: Row(
          children: [
            const IconTile(Icons.event_available_rounded, size: 44, radius: 14),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Nothing booked', style: AppText.cardTitle(t.ink)),
                  Text(
                    'Bodypump, JD Engine, Spin and more',
                    style: AppText.lead(t.mute, 13),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: t.mute),
          ],
        ),
      );
    }
    final c = next.first.klass;
    final who = c.coverInstructor != null
        ? '${c.coverInstructor} covering'
        : c.instructor;
    return TintCard(
      radius: 22,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: () => context.push(Routes.classDetail(c.id)),
      semanticLabel:
          '${c.name}, ${c.dayLabel} ${c.timeLabel}, ${c.studio}, $who. Booked',
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 58, minHeight: 58),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: t.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(c.timeLabel, style: AppText.number(19, t.ink)),
                const SizedBox(height: 3),
                Text(c.dayLabel, style: AppText.caption(t.mute, 11)),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.name, style: AppText.cardTitle(t.ink)),
                const SizedBox(height: 2),
                Text(
                  '${c.studio} · $who · Booked',
                  style: AppText.lead(t.tintInk, 13),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: t.tintInk),
        ],
      ),
    );
  }
}

class _HybridRow extends StatelessWidget {
  const _HybridRow({required this.hybrid, required this.gymId});
  final Hybrid hybrid;
  final String gymId;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final free = hybrid.rigsFree;
    return AppCard(
      radius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: () => context.go(Routes.liveGym(gymId)),
      semanticLabel:
          'Hybrid Training Zone. ${free == 0 ? 'No rigs free' : '$free rigs free right now'}',
      child: Row(
        children: [
          const IconTile(Icons.fitness_center_rounded),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hybrid Training Zone',
                  style: AppText.bodyStrong(t.ink, 14),
                ),
                Text(
                  free == 0
                      ? 'All ${hybrid.rigsTotal} rigs in use'
                      : '$free ${free == 1 ? 'rig' : 'rigs'} free right now',
                  style: AppText.caption(t.mute),
                ),
              ],
            ),
          ),
          Text(
            free == 0 ? 'Full' : 'Free',
            style: AppText.smallStrong(free == 0 ? t.warn : t.ok, 12),
          ),
        ],
      ),
    );
  }
}

/// Asks about a class the member just finished, until they rate it.
class _RatePrompt extends StatelessWidget {
  const _RatePrompt({required this.klass});
  final GymClass klass;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return TintCard(
      radius: 20,
      onTap: () => context.push(Routes.rateClass(klass.id)),
      semanticLabel: 'How was ${klass.name}? Rate it',
      child: Row(
        children: [
          const ExcludeSemantics(
            child: Text('🙂', style: TextStyle(fontSize: 26)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How was ${klass.name}?',
                  style: AppText.bodyStrong(t.ink),
                ),
                Text(
                  'Two taps helps ${klass.instructor} and the team.',
                  style: AppText.small(t.tintInk),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text('Rate', style: AppText.smallStrong(t.gText, 14)),
        ],
      ),
    );
  }
}
