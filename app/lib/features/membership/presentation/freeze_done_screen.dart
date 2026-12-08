import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/membership_repository.dart';
import '../domain/membership_models.dart';

class FreezeDoneScreen extends ConsumerWidget {
  const FreezeDoneScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = ref.watch(membershipProvider);
    final data = m.valueOrNull;
    final f = data?.value.freeze;
    if (data != null && f == null && !m.isLoading) {
      return const RedirectTo(Routes.freeze);
    }
    if (f == null) {
      return FlowPage(
        content: [
          if (m.hasError)
            ErrorState(
              error: m.error!,
              onRetry: () => ref.invalidate(membershipProvider),
            )
          else
            const SkeletonList(),
        ],
      );
    }
    return _Body(f: f, fromCache: data!.fromCache);
  }
}

class _Body extends ConsumerStatefulWidget {
  const _Body({required this.f, required this.fromCache});
  final FreezeInfo f;
  final bool fromCache;

  @override
  ConsumerState<_Body> createState() => _BodyState();
}

class _BodyState extends ConsumerState<_Body> {
  bool _undoing = false;

  Future<void> _undo() async {
    final ok = await confirmSheet(
      context,
      title: 'Undo freeze?',
      body: 'Your membership carries on as normal and payments continue.',
      confirm: 'Undo freeze',
      cancel: 'Keep freeze',
      icon: Icons.ac_unit_rounded,
    );
    if (!ok || !mounted) return;
    setState(() => _undoing = true);
    try {
      await ref.read(membershipRepositoryProvider).undoFreeze();
      if (!mounted) return;
      showToast(context, 'Freeze cancelled');
      context.go(Routes.profile);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _undoing = false);
    }
  }

  Future<void> _calendar() async {
    final f = widget.f;
    final ok = await ref
        .read(deviceActionsProvider)
        .addToCalendar(
          title: 'JD Gyms membership frozen',
          location: '',
          description:
              'Frozen until ${f.backOnLabel}. No payments while frozen.',
          start: f.startsOn,
          end: f.endsOn,
        );
    if (mounted) {
      showToast(
        context,
        ok ? 'Added to your calendar' : "Couldn't open your calendar",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final f = widget.f;
    return FlowPage(
      content: [
        if (widget.fromCache) const OfflineBanner(),
        const SizedBox(height: 50),
        Center(
          child: TickAnimation(size: 88, color: t.onG, background: t.g),
        ),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          child: Text(
            'Freeze booked',
            textAlign: TextAlign.center,
            style: AppText.display(32, t.ink),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Frozen from ${f.startsLabel} to ${f.backOnLabel}.\nEnjoy the break.',
          textAlign: TextAlign.center,
          style: AppText.lead(t.mute, 16),
        ),
        const SizedBox(height: 28),
        GroupCard(
          children: [
            ListRow(
              label: 'While frozen',
              chevron: false,
              height: 52,
              trailing: Text(
                f.whileFrozen.display.replaceAll('.00', ''),
                style: AppText.bodyStrong(t.ok),
              ),
            ),
            ListRow(
              label: 'Your streak',
              value: f.streakPausedLabel,
              chevron: false,
              height: 52,
            ),
            ListRow(
              label: 'First payment back',
              value: f.firstPaymentBackLabel,
              chevron: false,
              height: 52,
            ),
          ],
        ),
        const SizedBox(height: 12),
        TintCard(
          radius: 16,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Text(
            f.inProgress
                ? "Your pass is paused while you're frozen. We'll remind you a week before it starts again."
                : "Your pass keeps working until ${f.passWorksUntilLabel}. We'll remind you a week before it starts again.",
            style: AppText.smallStrong(t.tintInk),
          ),
        ),
      ],
      bottom: [
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                'Add to calendar',
                fontSize: 15,
                onPressed: _calendar,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: PrimaryButton(
                'Done',
                fontSize: 15,
                onPressed: () => context.go(Routes.profile),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('Changed your mind? ', style: AppText.smallStrong(t.mute)),
            TextLink(
              _undoing ? 'Undoing…' : 'Undo freeze',
              onTap: _undoing ? () {} : _undo,
              size: 13,
            ),
          ],
        ),
      ],
    );
  }
}
