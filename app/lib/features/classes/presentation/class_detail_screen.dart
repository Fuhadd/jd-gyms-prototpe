import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/classes_repository.dart';
import '../domain/class_models.dart';
import 'class_actions.dart';

class ClassDetailScreen extends ConsumerWidget {
  const ClassDetailScreen({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final c = ref.watch(classDetailProvider(id));
    final data = c.valueOrNull?.value;
    if (data == null) {
      return Scaffold(
        backgroundColor: t.bg,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BackCircleButton(fallback: Routes.classes),
                const SizedBox(height: 16),
                if (c.hasError)
                  ErrorState(
                    error: c.error!,
                    onRetry: () => ref.invalidate(classDetailProvider(id)),
                  )
                else
                  const SkeletonList(cards: 3),
              ],
            ),
          ),
        ),
      );
    }
    return _Detail(c: data, fromCache: c.valueOrNull!.fromCache);
  }
}

class _Detail extends ConsumerStatefulWidget {
  const _Detail({required this.c, required this.fromCache});
  final GymClass c;
  final bool fromCache;

  @override
  ConsumerState<_Detail> createState() => _DetailState();
}

class _DetailState extends ConsumerState<_Detail> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() f) async {
    setState(() => _busy = true);
    await f();
    if (mounted) setState(() => _busy = false);
  }

  void _share() {
    final c = widget.c;
    ref
        .read(deviceActionsProvider)
        .share(
          'Fancy ${c.name}? ${c.dayLabel} ${c.timeLabel} at JD Gyms, ${c.studio}. '
          'Book in the JD Gyms Concept app.',
          subject: c.name,
        );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final c = widget.c;
    final calendar = ref.watch(addToCalendarProvider);
    final taken = c.capacity - c.spacesLeft;
    final heroMeta = [?c.brand, c.category, c.intensity].join(' · ');
    return FlowPage(
      content: [
        if (widget.fromCache) ...[
          const OfflineBanner(),
          const SizedBox(height: 8),
        ],
        Row(
          children: [
            const BackCircleButton(fallback: Routes.classes),
            const Spacer(),
            BackCircleButton(
              icon: Icons.ios_share_rounded,
              onPressed: _share,
              label: 'Share ${c.name}',
            ),
          ],
        ),
        const SizedBox(height: 16),
        _Hero(c: c, meta: heroMeta),
        const SizedBox(height: 14),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.tint,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  _initials(c.coverInstructor ?? c.instructor),
                  style: AppText.bodyStrong(t.tintInk),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.coverInstructor != null
                          ? '${c.coverInstructor} is covering ${c.dayLabel == 'Today' ? 'tonight' : 'this class'}'
                          : 'With ${c.instructor}',
                      style: AppText.bodyStrong(t.ink),
                    ),
                    Text(
                      c.coverInstructor != null
                          ? 'Cover changes always show here first'
                          : 'Your instructor for this class',
                      style: AppText.caption(t.mute),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          semanticLabel:
              '${c.spacesLeft} of ${c.capacity} ${c.spaceLabel} left'
              '${c.usuallyFullBy == null ? '' : '. Usually full by ${c.usuallyFullBy}'}',
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      c.spacesLeft == 0
                          ? c.spacesText
                          : '${c.spacesLeft} of ${c.capacity} ${c.spaceLabel} left',
                      style: AppText.bodyStrong(
                        c.lowSpaces ? t.warn : t.ink,
                        14,
                      ),
                    ),
                  ),
                  if (c.usuallyFullBy != null)
                    Expanded(
                      child: Text(
                        'Usually full by ${c.usuallyFullBy}',
                        textAlign: TextAlign.right,
                        style: AppText.body(t.mute, 14),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: c.capacity == 0 ? 0 : c.spacesLeft / c.capacity,
                  minHeight: 8,
                  color: c.lowSpaces ? t.amber : t.g,
                  backgroundColor: t.bar,
                ),
              ),
              if (taken > 0 && c.waitlistCount > 0) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${c.waitlistCount} on the waitlist',
                    style: AppText.caption(t.mute),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (c.state == 'book' || c.state == 'full') ...[
          const SizedBox(height: 10),
          AppCard(
            padding: EdgeInsets.zero,
            child: ToggleRow(
              label: 'Add to my calendar',
              subtitle: 'With a reminder at ${c.reminderLabel}',
              value: calendar,
              onChanged: (v) => ref.read(addToCalendarProvider.notifier).set(v),
            ),
          ),
        ],
      ],
      bottom: _actions(context, c),
    );
  }

  List<Widget> _actions(BuildContext context, GymClass c) {
    final t = context.tok;
    Widget note(String s) => Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Text(
        s,
        textAlign: TextAlign.center,
        style: AppText.caption(t.mute),
      ),
    );
    switch (c.state) {
      case 'book':
        return [
          PrimaryButton(
            'Book my space',
            height: 58,
            fontSize: 17,
            loading: _busy,
            onPressed: _busy
                ? null
                : () => _run(() => bookClass(context, ref, c)),
          ),
          note('Free to cancel until ${c.freeCancelLabel}'),
        ];
      case 'full':
        return [
          PrimaryButton(
            'Join the waitlist',
            height: 58,
            fontSize: 17,
            loading: _busy,
            onPressed: _busy
                ? null
                : () => _run(() => joinWaitlist(context, ref, c)),
          ),
          note("We'll offer you a space if one opens."),
        ];
      case 'booked':
        return [
          TintCard(
            radius: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_rounded, color: t.gText, size: 20),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    "You're booked${c.spotLabel == null ? '' : ' · ${c.spotLabel}'}",
                    style: AppText.bodyStrong(t.tintInk),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            "Can't make it? Cancel",
            onPressed: () =>
                context.push(Routes.cancelBooking(c.bookingId ?? 0)),
          ),
          note('Free to cancel until ${c.freeCancelLabel}'),
        ];
      case 'waitlisted':
        return [
          TintCard(
            radius: 16,
            child: Text(
              "You're #${c.waitlistPosition ?? 1} on the waitlist. We'll offer you a "
              'space if one opens.',
              textAlign: TextAlign.center,
              style: AppText.bodyStrong(t.tintInk, 14),
            ),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            'Leave the waitlist',
            onPressed: () => leaveWaitlist(context, ref, c),
          ),
        ];
      case 'offered':
        return [
          PrimaryButton(
            'Claim your space',
            height: 58,
            onPressed: () =>
                context.push(Routes.spotOffered(c.waitlistId ?? 0)),
          ),
        ];
      case 'ended':
        return [
          if (c.bookingId != null)
            PrimaryButton(
              'Rate this class',
              onPressed: () => context.push(Routes.rateClass(c.id)),
            )
          else
            const SecondaryButton('This class has finished', onPressed: null),
        ];
      default:
        return [
          const SecondaryButton('This class has started', onPressed: null),
        ];
    }
  }
}

String _initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.length > 1) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  return name.length >= 2 ? name.substring(0, 2).toUpperCase() : name;
}

class _Hero extends StatelessWidget {
  const _Hero({required this.c, required this.meta});
  final GymClass c;
  final String meta;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      container: true,
      label:
          '${c.name}. $meta. ${c.dayLabel} ${c.timeLabel} to ${c.endTimeLabel}, ${c.studio}',
      excludeSemantics: true,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: t.hero,
          borderRadius: BorderRadius.circular(26),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned(
              right: -14,
              bottom: -34,
              child: Text(
                '${c.durationMin}',
                style: AppText.number(170, t.heroDeco),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meta, style: AppText.smallStrong(t.heroMute)),
                  const SizedBox(height: 10),
                  Text(
                    c.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.display(40, t.onHero).copyWith(height: 1),
                  ),
                  const Spacer(),
                  Text(
                    '${c.dayLabel} ${c.timeLabel} – ${c.endTimeLabel} · ${c.studio}',
                    style: AppText.body(t.onHero),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
