import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/membership_repository.dart';

class FreezeScreen extends ConsumerStatefulWidget {
  const FreezeScreen({super.key});

  @override
  ConsumerState<FreezeScreen> createState() => _FreezeScreenState();
}

class _FreezeScreenState extends ConsumerState<FreezeScreen> {
  int? _months;
  bool _busy = false;

  Future<void> _book(int months, bool replace) async {
    setState(() => _busy = true);
    try {
      await ref
          .read(membershipRepositoryProvider)
          .freeze(months, replace: replace);
      if (mounted) context.pushReplacement(Routes.freezeDone);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final loaded = ref.watch(membershipProvider).valueOrNull;
    final m = loaded?.value;
    final existing = m?.freeze;
    final months = _months ?? existing?.months ?? 2;
    final preview = ref.watch(freezePreviewProvider(months));
    final p = preview.valueOrNull;
    final same = existing != null && existing.months == months;
    final cta = existing == null
        ? 'Freeze for $months month${months == 1 ? '' : 's'}'
        : same
        ? 'Keep this freeze'
        : 'Change to $months month${months == 1 ? '' : 's'}';
    return FlowPage(
      content: [
        if (loaded?.fromCache ?? false) ...[
          const OfflineBanner(),
          const SizedBox(height: 8),
        ],
        const Align(
          alignment: Alignment.centerLeft,
          child: BackCircleButton(fallback: Routes.profile),
        ),
        const SizedBox(height: 22),
        Text(
          'Take a break,\nkeep your price.',
          style: AppText.display(32, t.ink),
        ),
        const SizedBox(height: 10),
        Text(
          "Freeze for 1 to 3 months. You won't pay anything while it's frozen.",
          style: AppText.lead(t.mute),
        ),
        if (existing != null) ...[
          const SizedBox(height: 14),
          TintCard(
            radius: 16,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Text(
              'Freeze booked: ${existing.rangeLabel}. Pick a new length to change it.',
              style: AppText.smallStrong(t.tintInk),
            ),
          ),
        ],
        const SectionLabel('How long?', top: 24),
        Row(
          children: [
            for (final n in [1, 2, 3]) ...[
              if (n > 1) const SizedBox(width: 10),
              Expanded(
                child: ChoiceCard(
                  selected: months == n,
                  onTap: () => setState(() => _months = n),
                  semanticLabel: '$n month${n == 1 ? '' : 's'}',
                  minHeight: 84,
                  radius: 18,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('$n', style: AppText.number(30, t.ink)),
                      const SizedBox(height: 4),
                      Text(
                        n == 1 ? 'month' : 'months',
                        style: AppText.smallStrong(t.mute),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 14),
        if (preview.hasError && p == null)
          ErrorState(
            error: preview.error!,
            onRetry: () => ref.invalidate(freezePreviewProvider(months)),
          )
        else
          GroupCard(
            children: [
              ListRow(
                label: 'Starts',
                value: p?.startsLabel ?? '…',
                chevron: false,
                height: 52,
              ),
              ListRow(
                label: 'Back on',
                value: p?.backOnLabel ?? '…',
                chevron: false,
                height: 52,
              ),
              ListRow(
                label: 'While frozen',
                chevron: false,
                height: 52,
                trailing: Text(
                  p?.whileFrozen.display.replaceAll('.00', '') ?? '£0',
                  style: AppText.bodyStrong(t.ok),
                ),
              ),
            ],
          ),
        const SizedBox(height: 12),
        TintCard(
          radius: 16,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.local_fire_department_rounded,
                size: 18,
                color: t.tintInk,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Your streak pauses too, so you won't lose it.",
                  style: AppText.smallStrong(t.tintInk),
                ),
              ),
            ],
          ),
        ),
      ],
      bottom: [
        PrimaryButton(
          cta,
          height: 58,
          fontSize: 17,
          loading: _busy,
          onPressed: same
              ? () => context.pushReplacement(Routes.freezeDone)
              : () => _book(months, existing != null),
        ),
      ],
    );
  }
}
