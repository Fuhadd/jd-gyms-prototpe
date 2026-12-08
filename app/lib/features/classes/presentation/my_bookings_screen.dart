import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/bookings_repository.dart';
import '../domain/class_models.dart';
import 'class_actions.dart';
import '../../../core/util/clock.dart';

String dayHeading(DateTime when) {
  final d = when.toLocal();
  final now = clockNow();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(d.year, d.month, d.day);
  final diff = day.difference(today).inDays;
  if (diff == 0) return 'Today';
  if (diff == 1) return 'Tomorrow';
  if (diff == -1) return 'Yesterday';
  return DateFormat('EEEE d MMMM', 'en_GB').format(d);
}

class MyBookingsScreen extends ConsumerStatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  ConsumerState<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends ConsumerState<MyBookingsScreen> {
  bool _past = false;

  @override
  Widget build(BuildContext context) {
    final upcoming = ref.watch(bookingsProvider);
    final count = upcoming.valueOrNull == null
        ? null
        : upcoming.valueOrNull!.value.bookings.length +
              upcoming.valueOrNull!.value.waitlist.length;
    return AppPage(
      onRefresh: () async {
        ref
          ..invalidate(bookingsProvider)
          ..invalidate(pastBookingsProvider);
        await ref.read(bookingsProvider.future);
      },
      children: [
        const ScreenHeader('My bookings', fallback: Routes.classes),
        const SizedBox(height: 18),
        SegmentedChoice<bool>(
          options: const [false, true],
          value: _past,
          labelOf: (p) =>
              p ? 'Past' : (count == null ? 'Upcoming' : 'Upcoming · $count'),
          onChanged: (v) => setState(() => _past = v),
        ),
        if (_past)
          AsyncView(
            value: ref.watch(pastBookingsProvider),
            onRetry: () => ref.invalidate(pastBookingsProvider),
            builder: (context, d) => _Past(bookings: d.bookings),
          )
        else
          AsyncView(
            value: upcoming,
            onRetry: () => ref.invalidate(bookingsProvider),
            builder: (context, d) => _Upcoming(data: d),
          ),
      ],
    );
  }
}

class _Upcoming extends StatelessWidget {
  const _Upcoming({required this.data});
  final BookingsData data;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    if (data.bookings.isEmpty && data.waitlist.isEmpty) {
      return EmptyState(
        icon: Icons.event_available_rounded,
        title: 'Nothing booked yet',
        body:
            'Bodypump, JD Engine, JD Burn: Strength and Spin are on the timetable.',
        action: 'Find a class',
        onAction: () => context.go(Routes.classes),
      );
    }
    final items = <(DateTime, Widget)>[
      for (final b in data.bookings)
        (
          b.klass.startsAt,
          dayHeading(b.klass.startsAt) == 'Today'
              ? _TodayCard(b: b)
              : _CompactRow(c: b.klass, note: b.spotLabel),
        ),
      for (final w in data.waitlist) (w.klass.startsAt, _WaitCard(w: w)),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    final out = <Widget>[];
    String? heading;
    for (final (at, w) in items) {
      final h = dayHeading(at);
      if (h != heading) {
        out.add(SectionLabel(h, top: 20));
        heading = h;
      } else {
        out.add(const SizedBox(height: 10));
      }
      out.add(w);
    }
    out.add(
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 16, 4, 0),
        child: Text(
          'Past classes live in the Past tab, where you can rate them.',
          style: AppText.lead(t.mute, 13),
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: out,
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.b});
  final Booking b;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final c = b.klass;
    return TintCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MergeSemantics(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.name, style: AppText.cardTitle(t.ink, 18)),
                      const SizedBox(height: 2),
                      Text(
                        [
                          c.timeLabel,
                          c.studio,
                          ?b.spotLabel,
                          if (c.coverInstructor != null)
                            '${c.coverInstructor} covering',
                        ].join(' · '),
                        style: AppText.lead(t.tintInk, 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Pill('Booked', background: t.card, color: t.ink),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _CardButton(
                  label: 'Details',
                  onTap: () => context.push(Routes.classDetail(c.id)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _CardButton(
                  label: 'Cancel',
                  bad: true,
                  semantic: 'Cancel ${c.name}',
                  onTap: () => context.push(Routes.cancelBooking(b.id)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CardButton extends StatelessWidget {
  const _CardButton({
    required this.label,
    required this.onTap,
    this.bad = false,
    this.semantic,
  });
  final String label;
  final VoidCallback onTap;
  final bool bad;
  final String? semantic;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label: semantic ?? label,
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: t.card,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 44,
            child: Center(
              child: Text(
                label,
                style: AppText.bodyStrong(bad ? t.bad : t.ink, 14),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WaitCard extends ConsumerWidget {
  const _WaitCard({required this.w});
  final WaitlistEntry w;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final c = w.klass;
    final offered = w.status == 'offered';
    return AppCard(
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MergeSemantics(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.name, style: AppText.cardTitle(t.ink, 18)),
                      const SizedBox(height: 2),
                      Text(
                        '${c.timeLabel} · ${c.studio}',
                        style: AppText.lead(t.mute, 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: offered ? t.g : t.warn,
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    offered ? 'Space for you' : 'Waitlist #${w.position ?? 1}',
                    style: AppText.smallStrong(offered ? t.ok : t.warn, 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            offered
                ? 'A space opened up. Claim it before the timer runs out.'
                : "We'll notify you if a space opens. You'll have 15 minutes to claim it.",
            style: AppText.lead(t.mute, 13),
          ),
          const SizedBox(height: 6),
          if (offered)
            TextLink(
              'Claim my space',
              onTap: () => context.push(Routes.spotOffered(w.id)),
            )
          else
            Semantics(
              button: true,
              label: 'Leave the waitlist for ${c.name}',
              onTap: () =>
                  leaveWaitlist(context, ref, c.copyWith(waitlistId: w.id)),
              excludeSemantics: true,
              child: InkWell(
                onTap: () =>
                    leaveWaitlist(context, ref, c.copyWith(waitlistId: w.id)),
                child: SizedBox(
                  height: 44,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Leave waitlist',
                      style: AppText.bodyStrong(t.bad, 14),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CompactRow extends StatelessWidget {
  const _CompactRow({required this.c, this.note, this.trailing});
  final GymClass c;
  final String? note;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: () => context.push(Routes.classDetail(c.id)),
      semanticLabel:
          '${c.timeLabel}, ${c.name}, ${c.studio}${note == null ? '' : ', $note'}. Manage',
      child: Row(
        children: [
          SizedBox(
            width: 54,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.timeLabel, style: AppText.number(18, t.ink)),
                const SizedBox(height: 3),
                Text('${c.durationMin} min', style: AppText.caption(t.mute)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.name, style: AppText.cardTitle(t.ink, 16)),
                const SizedBox(height: 2),
                Text(
                  [c.studio, ?note].join(' · '),
                  style: AppText.caption(t.mute),
                ),
              ],
            ),
          ),
          trailing ?? Text('Manage', style: AppText.smallStrong(t.gText)),
        ],
      ),
    );
  }
}

class _Past extends StatelessWidget {
  const _Past({required this.bookings});
  final List<Booking> bookings;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    if (bookings.isEmpty) {
      return const EmptyState(
        icon: Icons.history_rounded,
        title: 'No past classes yet',
        body: 'Classes you book show here once they finish.',
      );
    }
    final out = <Widget>[];
    String? heading;
    for (final b in bookings) {
      final h = dayHeading(b.klass.startsAt);
      if (h != heading) {
        out.add(SectionLabel(h, top: 20));
        heading = h;
      } else {
        out.add(const SizedBox(height: 10));
      }
      final canRate = b.status == 'booked' && !b.rated;
      out.add(
        _CompactRow(
          c: b.klass,
          note: switch (b.status) {
            'cancelled' => 'Cancelled',
            'late_cancelled' || 'late_cancel' => 'Cancelled late',
            _ => b.rated ? 'Rated' : 'Attended',
          },
          trailing: canRate
              ? Semantics(
                  button: true,
                  label: 'Rate ${b.klass.name}',
                  onTap: () => context.push(Routes.rateClass(b.klass.id)),
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: () => context.push(Routes.rateClass(b.klass.id)),
                    child: SizedBox(
                      height: 44,
                      child: Center(
                        child: Pill('Rate', background: t.g, color: t.onG),
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: out,
    );
  }
}
