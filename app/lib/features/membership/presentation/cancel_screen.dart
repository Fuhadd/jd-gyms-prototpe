import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/membership_repository.dart';

const cancelReasons = ['Moving', 'Too busy', 'Price', 'Injury', 'Other'];

class CancelScreen extends ConsumerStatefulWidget {
  const CancelScreen({super.key});

  @override
  ConsumerState<CancelScreen> createState() => _CancelScreenState();
}

class _CancelScreenState extends ConsumerState<CancelScreen> {
  String? _reason;
  bool _busy = false;

  Future<void> _cancel() async {
    final ok = await confirmSheet(
      context,
      title: 'Cancel your membership?',
      body: 'Your pass keeps working until the end of what you have paid for.',
      confirm: 'Cancel my membership',
      cancel: 'Keep my membership',
      destructive: true,
      icon: Icons.event_busy_rounded,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(membershipRepositoryProvider).cancel(_reason);
      if (mounted) context.pushReplacement(Routes.cancelDone);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final m = ref.watch(membershipProvider);
    final ms = m.valueOrNull?.value;
    if (ms != null && ms.status != 'active' && !m.isLoading) {
      return const RedirectTo(Routes.cancelDone);
    }
    return FlowPage(
      content: [
        if (m.valueOrNull?.fromCache ?? false) ...[
          const OfflineBanner(),
          const SizedBox(height: 8),
        ],
        const Align(
          alignment: Alignment.centerLeft,
          child: BackCircleButton(fallback: Routes.profile),
        ),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text(
            'Cancel your\nmembership',
            style: AppText.display(32, t.ink),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "Here's exactly what happens. No calls or forms.",
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 18),
        if (ms == null && m.hasError)
          ErrorState(
            error: m.error!,
            onRetry: () => ref.invalidate(membershipProvider),
          )
        else if (ms == null)
          const Skeleton(height: 160, radius: 20)
        else
          GroupCard(
            children: [
              ListRow(
                label: 'More to pay',
                chevron: false,
                height: 52,
                trailing: Text('£0', style: AppText.bodyStrong(t.ok)),
              ),
              ListRow(
                label: 'Your pass works until',
                value: ms.paidUntilLabel,
                chevron: false,
                height: 52,
              ),
              const ListRow(
                label: 'Confirmation',
                value: 'Emailed instantly',
                chevron: false,
                height: 52,
              ),
            ],
          ),
        const SectionLabel('Why are you leaving? (optional)', top: 20),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final r in cancelReasons)
              AppChip(
                r,
                selected: _reason == r,
                icon: _reason == r ? Icons.check_rounded : null,
                onTap: () => setState(() => _reason = _reason == r ? null : r),
              ),
          ],
        ),
        if (ms != null && ms.freeze == null) ...[
          const SizedBox(height: 16),
          TintCard(
            radius: 20,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _reason == 'Too busy'
                            ? 'Too busy right now?'
                            : 'Need a break instead?',
                        style: AppText.bodyStrong(t.ink),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ms.price.pence == null
                            ? 'Freeze for up to 3 months and keep your price.'
                            : 'Freeze for up to 3 months and keep your ${ms.price.display} price.',
                        style: AppText.small(t.tintInk),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Tappable(
                  onTap: () => context.push(Routes.freeze),
                  radius: 22,
                  semanticLabel: 'Freeze instead',
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.g,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Text('Freeze', style: AppText.button(t.onG, 14)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
      bottom: [
        DestructiveButton(
          'Cancel my membership',
          loading: _busy,
          onPressed: ms == null || _busy ? null : _cancel,
        ),
        const SizedBox(height: 10),
        Text(
          "One tap. We'll never ask for bank details by email.",
          textAlign: TextAlign.center,
          style: AppText.caption(t.mute),
        ),
      ],
    );
  }
}
