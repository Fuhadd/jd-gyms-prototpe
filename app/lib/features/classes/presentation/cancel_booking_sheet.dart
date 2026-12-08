import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/bookings_repository.dart';
import '../data/classes_repository.dart';
import '../domain/class_models.dart';
import '../../../core/util/clock.dart';

/// Cancel a booking. Shown as a sheet over the previous screen. After the free-cancel
/// time it still cancels, but the API marks it late and the sheet says so first.
class CancelBookingSheet extends ConsumerStatefulWidget {
  const CancelBookingSheet({super.key, required this.bookingId});
  final int bookingId;

  @override
  ConsumerState<CancelBookingSheet> createState() => _CancelBookingSheetState();
}

class _CancelBookingSheetState extends ConsumerState<CancelBookingSheet> {
  bool _busy = false;

  Future<void> _cancel(Booking b) async {
    setState(() => _busy = true);
    try {
      final r = await ref
          .read(classesRepositoryProvider)
          .cancel(b.id, b.klass.id);
      if (!mounted) return;
      showToast(context, r.message);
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
    final data = ref.watch(bookingsProvider);
    final b = data.valueOrNull?.value.bookings
        .where((x) => x.id == widget.bookingId)
        .firstOrNull;
    final List<Widget> body;
    if (b == null) {
      body = [
        const SizedBox(height: 20),
        if (data.isLoading)
          const SkeletonList(cards: 1)
        else ...[
          Text('Booking not found', style: AppText.display(26, t.ink)),
          const SizedBox(height: 6),
          Text(
            'It may already be cancelled, or the class has started.',
            style: AppText.lead(t.mute),
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            'See my bookings',
            onPressed: () => context.go(Routes.myBookings),
          ),
        ],
      ];
    } else {
      final c = b.klass;
      final until = DateTime.tryParse(c.freeCancelUntil);
      final late = until != null && clockNow().isAfter(until);
      body = [
        const SizedBox(height: 20),
        SheetIcon(
          Icons.event_busy_rounded,
          background: t.badTint,
          color: t.bad,
        ),
        const SizedBox(height: 16),
        Semantics(
          header: true,
          child: Text('Cancel ${c.name}?', style: AppText.display(26, t.ink)),
        ),
        const SizedBox(height: 6),
        Text(
          '${c.dayLabel} ${c.timeLabel} · ${c.studio}',
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
          decoration: BoxDecoration(
            color: t.card2,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              _Line(
                icon: late
                    ? Icons.warning_amber_rounded
                    : Icons.schedule_rounded,
                colour: late ? t.warn : t.ink,
                text: late
                    ? "It's after ${c.freeCancelLabel}, so this counts as a late cancellation"
                    : 'Free to cancel until ${c.freeCancelLabel}',
              ),
              Divider(height: 1, color: t.line),
              _Line(
                icon: Icons.group_outlined,
                colour: t.ink,
                text: 'Your space goes to the next person waiting',
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        PrimaryButton(
          'Keep my space',
          height: 54,
          onPressed: () => goBack(context, Routes.myBookings),
        ),
        const SizedBox(height: 10),
        DestructiveButton(
          late ? 'Cancel anyway' : 'Cancel booking',
          height: 54,
          loading: _busy,
          onPressed: _busy ? null : () => _cancel(b),
        ),
      ];
    }
    return BottomSheetScaffold(children: body);
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.colour, required this.text});
  final IconData icon;
  final Color colour;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 52),
      child: Row(
        children: [
          Icon(icon, size: 20, color: colour),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(text, style: AppText.body(colour, 14)),
            ),
          ),
        ],
      ),
    );
  }
}
