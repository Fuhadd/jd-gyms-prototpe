import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/class_models.dart';
import 'class_actions.dart';

/// A class in the timetable: time, name, spaces and a Book / Waitlist / Booked button.
class ClassRow extends ConsumerStatefulWidget {
  const ClassRow({super.key, required this.c});
  final GymClass c;

  @override
  ConsumerState<ClassRow> createState() => _ClassRowState();
}

class _ClassRowState extends ConsumerState<ClassRow> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() f) async {
    setState(() => _busy = true);
    await f();
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final c = widget.c;
    final mine = c.state == 'booked' || c.state == 'offered';
    final subtitle = switch (c.state) {
      'booked' => '${whoTeaches(c)} · you\'re in',
      'waitlisted' =>
        'Full · you\'re #${c.waitlistPosition ?? 1} on the waitlist',
      'offered' => 'A space is waiting for you',
      'full' => c.spacesText,
      'started' => '${c.studio} · Started',
      'ended' => '${c.studio} · Finished',
      _ => '${c.studio} · ${c.spacesText}',
    };
    final subColour = mine
        ? t.tintInk
        : c.lowSpaces && c.state == 'book'
        ? t.warn
        : t.mute;
    void open() => context.push(Routes.classDetail(c.id));

    final Widget action = switch (c.state) {
      'book' => _Pill(
        label: 'Book',
        solid: true,
        busy: _busy,
        semantic: 'Book ${c.name} at ${c.timeLabel}',
        onTap: () => _run(() => bookClass(context, ref, c)),
      ),
      'full' => _Pill(
        label: 'Waitlist',
        busy: _busy,
        semantic: 'Join the waitlist for ${c.name} at ${c.timeLabel}',
        onTap: () => _run(() => joinWaitlist(context, ref, c)),
      ),
      'booked' => _Pill(
        label: 'Booked',
        icon: Icons.check_rounded,
        card: true,
        semantic: 'Booked. Open ${c.name}',
        onTap: open,
      ),
      'offered' => _Pill(
        label: 'Claim',
        solid: true,
        semantic: 'Claim your space on ${c.name}',
        onTap: () => context.push(Routes.spotOffered(c.waitlistId ?? 0)),
      ),
      'waitlisted' => _Pill(
        label: '#${c.waitlistPosition ?? 1}',
        semantic: 'Waitlist place ${c.waitlistPosition ?? 1}. Open ${c.name}',
        onTap: open,
      ),
      _ => const SizedBox.shrink(),
    };

    final card = Semantics(
      button: true,
      label:
          '${c.timeLabel}, ${c.durationMin} minutes, ${c.name}. $subtitle. Open details',
      onTap: open,
      excludeSemantics: true,
      child: InkWell(
        onTap: open,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
          child: Row(
            children: [
              SizedBox(
                width: 54,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c.timeLabel, style: AppText.number(18, t.ink)),
                    const SizedBox(height: 3),
                    Text(
                      '${c.durationMin} min',
                      style: AppText.caption(mine ? t.tintInk : t.mute),
                    ),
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
                    Text(subtitle, style: AppText.smallStrong(subColour, 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return Opacity(
      opacity: c.state == 'ended' || c.state == 'started' ? .6 : 1,
      child: Container(
        decoration: BoxDecoration(
          color: mine ? t.tint : t.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: mine ? t.tintLine : t.line),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: Row(
            children: [
              Expanded(child: card),
              Padding(padding: const EdgeInsets.only(right: 14), child: action),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.semantic,
    required this.onTap,
    this.solid = false,
    this.card = false,
    this.icon,
    this.busy = false,
  });
  final String label;
  final String semantic;
  final VoidCallback onTap;
  final bool solid;
  final bool card;
  final IconData? icon;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final (bg, fg, border) = solid
        ? (t.g, t.onG, null)
        : card
        ? (t.card, t.ink, null)
        : (Colors.transparent, t.ink, Border.all(color: t.ink, width: 1.5));
    return Semantics(
      button: true,
      label: semantic,
      onTap: busy ? null : onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: busy ? null : onTap,
        child: SizedBox(
          height: 48,
          child: Center(
            child: AnimatedContainer(
              duration: Motion.of(context),
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(18),
                border: border,
              ),
              alignment: Alignment.center,
              child: busy
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: fg,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (icon != null) ...[
                          Icon(icon, size: 16, color: fg),
                          const SizedBox(width: 6),
                        ],
                        Text(label, style: AppText.smallStrong(fg)),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
