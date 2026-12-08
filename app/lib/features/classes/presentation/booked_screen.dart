import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/bookings_repository.dart';
import '../data/classes_repository.dart';

/// "You're booked", with a tick, what happens next and how to cancel.
class BookedScreen extends ConsumerWidget {
  const BookedScreen({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final c = ref.watch(classDetailProvider(id)).valueOrNull?.value;
    final waits = ref.watch(bookingsProvider).valueOrNull?.value.waitlist ?? [];
    final calendar = ref.watch(addToCalendarProvider);
    return AppPage(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextLink(
            'Done',
            size: 15,
            onTap: () => context.go(Routes.classes),
          ),
        ),
        const SizedBox(height: 22),
        Center(
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: t.tint, width: 12),
            ),
            child: TickAnimation(size: 88, color: t.onG, background: t.g),
          ),
        ),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          liveRegion: true,
          child: Text(
            "You're booked",
            textAlign: TextAlign.center,
            style: AppText.display(34, t.ink),
          ),
        ),
        const SizedBox(height: 8),
        if (c != null)
          Text(
            '${c.name} · ${c.dayLabel} ${c.timeLabel} · ${c.studio}',
            textAlign: TextAlign.center,
            style: AppText.lead(t.mute, 16),
          ),
        const SizedBox(height: 28),
        if (c != null)
          GroupCard(
            children: [
              ListRow(
                height: 60,
                chevron: false,
                leading: _icon(context, Icons.event_rounded),
                label: calendar ? 'In your calendar' : 'Reminder set',
                subtitle: 'Reminder at ${c.reminderLabel} with how busy it is',
              ),
              for (final w in waits.take(2))
                ListRow(
                  height: 60,
                  leading: _icon(context, Icons.hourglass_top_rounded),
                  label: '${w.klass.name} ${w.klass.timeLabel}',
                  subtitle: "You're #${w.position ?? 1} on the waitlist",
                  onTap: () => context.push(Routes.classDetail(w.klass.id)),
                ),
              ListRow(
                height: 60,
                leading: _icon(context, Icons.close_rounded, bad: true),
                label: "Can't make it?",
                subtitle: 'Cancel free until ${c.freeCancelLabel}',
                onTap: () =>
                    context.push(Routes.cancelBooking(c.bookingId ?? 0)),
              ),
            ],
          ),
        const SizedBox(height: 14),
        SecondaryButton(
          'Book another class',
          height: 54,
          fontSize: 15,
          onPressed: () => context.go(Routes.classes),
        ),
      ],
    );
  }

  Widget _icon(BuildContext context, IconData i, {bool bad = false}) {
    final t = context.tok;
    return IconTile(
      i,
      size: 34,
      radius: 11,
      iconSize: 18,
      background: bad ? t.badTint : t.tint,
      color: bad ? t.bad : t.tintInk,
    );
  }
}
