import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/preview_colors.dart';
import '../../../core/widgets/widgets.dart';
import '../../classes/data/bookings_repository.dart';
import '../../gyms/data/gyms_repository.dart';
import '../../profile/data/member_repository.dart';
import '../../../core/util/clock.dart';

/// Previews of Live Activities, alerts and the pass in the Dynamic Island. Simulated.
class LiveActivityScreen extends ConsumerWidget {
  const LiveActivityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final m = ref.watch(memberProvider).valueOrNull?.value;
    final gymId = m?.homeGym.id ?? 'wigan';
    final occ = ref.watch(occupancyProvider(gymId)).valueOrNull?.value;
    final next = ref
        .watch(bookingsProvider)
        .valueOrNull
        ?.value
        .bookings
        .firstOrNull
        ?.klass;
    final now = clockNow();
    final mins = next?.startsAt.difference(now).inMinutes.clamp(0, 999);
    final day = DateFormat('EEEE d MMMM', 'en_GB').format(now);
    final clock = DateFormat('HH:mm').format(now);
    return AppPage(
      children: [
        const ScreenHeader('Lock screen and alerts', fallback: Routes.beyond),
        const SizedBox(height: 18),
        Text(
          'Useful before you\neven open it.',
          style: AppText.display(32, t.ink),
        ),
        const SizedBox(height: 10),
        Text(
          "Live Activities, quiet-gym alerts and a pass that's one tap from the top of the screen.",
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 8),
        const Pill('Preview · simulated'),
        const SizedBox(height: 24),
        _Phone(
          top: PreviewColors.lockGreenTop,
          bottom: PreviewColors.lockGreenBottom,
          day: day,
          clock: clock,
          semantic: next == null
              ? 'Lock screen preview. Nothing booked.'
              : 'Lock screen preview: ${next.name} in $mins minutes',
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: PreviewColors.activity,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    _Jd(colour: t.g),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        next?.name ?? 'No class booked',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.smallStrong(PreviewColors.onDevice, 12),
                      ),
                    ),
                    if (next != null)
                      Text(
                        next.studio,
                        maxLines: 1,
                        style: AppText.smallStrong(
                          PreviewColors.onDeviceMute,
                          12,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: Text(
                        mins == null ? '–' : _duration(mins),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.number(26, PreviewColors.onDevice),
                      ),
                    ),
                    if (mins != null && mins <= 30)
                      Text('Leave now', style: AppText.smallStrong(t.g, 12)),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: mins == null
                        ? 0
                        : (1 - mins / 60).clamp(0, 1).toDouble(),
                    minHeight: 6,
                    color: t.g,
                    backgroundColor: PreviewColors.deviceTrack,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  next == null
                      ? 'Book a class to see a countdown'
                      : 'Starts ${next.timeLabel} · gym is ${occ?.levelLabel.toLowerCase() ?? 'open'} · pass ready',
                  style: AppText.smallStrong(PreviewColors.onDeviceMute, 11),
                ),
              ],
            ),
          ),
        ),
        const _Label('Class countdown', 'Live Activity from booking to start'),
        const SizedBox(height: 28),
        _Phone(
          top: PreviewColors.lockGreyTop,
          bottom: PreviewColors.lockGreyBottom,
          day: day,
          clock: clock,
          semantic: 'Lock screen preview with two JD Gyms alerts',
          child: Column(
            children: [
              _Banner(
                when: 'now',
                title:
                    '${occ?.town ?? m?.homeGym.name ?? 'Your gym'} is quiet now',
                body: occ == null
                    ? 'Good time to go.'
                    : '${occ.count} people in. Good time to go.',
              ),
              const SizedBox(height: 8),
              const _Banner(
                when: '2h ago',
                title: 'A space opened up',
                body: 'Claim it from your waitlist before the timer runs out.',
              ),
            ],
          ),
        ),
        const _Label(
          'Alerts you asked for',
          'Quiet-gym nudges and waitlist news',
        ),
        const SizedBox(height: 28),
        Semantics(
          label: 'Dynamic Island preview: pass ready',
          excludeSemantics: true,
          child: Center(
            child: Container(
              padding: const EdgeInsets.fromLTRB(10, 10, 18, 10),
              decoration: BoxDecoration(
                color: PreviewColors.deviceBody,
                borderRadius: BorderRadius.circular(32),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _Jd(colour: t.g, size: 36),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pass ready',
                        style: AppText.bodyStrong(PreviewColors.onDevice, 14),
                      ),
                      Text(
                        'Hold to the gate',
                        style: AppText.smallStrong(
                          PreviewColors.onDeviceMute,
                          12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 24),
                  Text(
                    m == null ? '' : '${m.fullName} · ${m.homeGym.name}',
                    style: AppText.smallStrong(PreviewColors.onDeviceMute, 11),
                  ),
                ],
              ),
            ),
          ),
        ),
        const _Label(
          'Pass in the Dynamic Island',
          'Near your gym, the pass waits up top',
        ),
      ],
    );
  }

  static String _duration(int mins) {
    if (mins < 60) return '$mins min';
    final h = mins ~/ 60;
    final m = mins % 60;
    return m == 0 ? '$h h' : '$h h $m min';
  }
}

class _Phone extends StatelessWidget {
  const _Phone({
    required this.top,
    required this.bottom,
    required this.day,
    required this.clock,
    required this.semantic,
    required this.child,
  });
  final Color top;
  final Color bottom;
  final String day;
  final String clock;
  final String semantic;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semantic,
      excludeSemantics: true,
      child: Center(
        child: Container(
          width: 260,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: PreviewColors.deviceBody,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Container(
            height: 420,
            padding: const EdgeInsets.fromLTRB(14, 30, 14, 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [top, bottom],
              ),
            ),
            child: Column(
              children: [
                Text(
                  day,
                  style: AppText.smallStrong(PreviewColors.onDeviceMute),
                ),
                Text(clock, style: AppText.number(58, PreviewColors.onDevice)),
                const Spacer(),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.when, required this.title, required this.body});
  final String when;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: PreviewColors.banner,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'JD GYMS',
                style: AppText.smallStrong(PreviewColors.bannerMute, 11),
              ),
              const Spacer(),
              Text(
                when,
                style: AppText.smallStrong(PreviewColors.bannerMute, 11),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(title, style: AppText.bodyStrong(PreviewColors.bannerInk, 14)),
          const SizedBox(height: 2),
          Text(body, style: AppText.smallStrong(PreviewColors.bannerInk, 12)),
        ],
      ),
    );
  }
}

class _Jd extends StatelessWidget {
  const _Jd({required this.colour, this.size = 18});
  final Color colour;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: colour, shape: BoxShape.circle),
      child: Text(
        'JD',
        style: AppText.smallStrong(
          PreviewColors.passInk,
          size * .42,
        ).copyWith(fontStyle: FontStyle.italic),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.title, this.body);
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: AppText.bodyStrong(t.ink)),
          Text(body, style: AppText.small(t.mute)),
        ],
      ),
    );
  }
}
