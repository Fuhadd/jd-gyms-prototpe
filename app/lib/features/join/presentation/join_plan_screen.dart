import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/join_repository.dart';
import '../domain/join_models.dart';

/// Join step 2: choose a plan. Only plans with a confirmed price can be joined in the app.
class JoinPlanScreen extends ConsumerWidget {
  const JoinPlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final draft = ref.watch(joinDraftProvider);
    final plans = ref.watch(joinPlansProvider(draft.gymId));
    final list = plans.valueOrNull ?? const <Plan>[];
    final joinable = list.where((p) => p.joinableInApp).toList();
    final chosen = draft.plan ?? (joinable.isNotEmpty ? joinable.first : null);
    return FlowPage(
      content: [
        const Row(
          children: [
            BackCircleButton(fallback: Routes.joinGym),
            SizedBox(width: 12),
            Expanded(child: StepProgress(step: 2, total: 4)),
          ],
        ),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text('Choose a plan', style: AppText.h1(t.ink)),
        ),
        const SizedBox(height: 6),
        Text(
          'No contract. Freeze or cancel in the app.',
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 18),
        plans.when(
          data: (list) => Column(
            children: [
              for (final p in list) ...[
                if (p.joinableInApp)
                  _FeaturedPlan(
                    plan: p,
                    selected: chosen?.id == p.id,
                    onTap: () => ref
                        .read(joinDraftProvider.notifier)
                        .update((d) => d.copyWith(plan: p)),
                  )
                else
                  _OtherPlan(
                    plan: p,
                    onTap: () => showNotInPrototype(
                      context,
                      feature: 'Joining ${p.name}',
                    ),
                  ),
                const SizedBox(height: 10),
              ],
            ],
          ),
          error: (e, _) => ErrorState(
            error: e,
            onRetry: () => ref.invalidate(joinPlansProvider(draft.gymId)),
          ),
          loading: () => const SkeletonList(cards: 2, cardHeight: 150),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            "You'll see the full price, including anything due today, before you pay.",
            style: AppText.lead(t.mute, 13),
          ),
        ),
      ],
      bottom: [
        PrimaryButton(
          chosen == null ? 'Continue' : 'Continue with ${chosen.name}',
          onPressed: chosen == null
              ? null
              : () {
                  ref
                      .read(joinDraftProvider.notifier)
                      .update((d) => d.copyWith(plan: chosen));
                  context.push(Routes.joinDetails);
                },
        ),
      ],
    );
  }
}

class _FeaturedPlan extends StatelessWidget {
  const _FeaturedPlan({
    required this.plan,
    required this.selected,
    required this.onTap,
  });
  final Plan plan;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final sub = selected ? t.tintInk : t.mute;
    return ChoiceCard(
      selected: selected,
      onTap: onTap,
      radius: 22,
      padding: const EdgeInsets.all(18),
      semanticLabel:
          '${plan.name}, ${plan.tagline}, ${plan.priceLabel}. ${plan.features.join(', ')}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(plan.name, style: AppText.title(t.ink)),
                    const SizedBox(height: 2),
                    Text(plan.tagline, style: AppText.small(sub)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(plan.price.display, style: AppText.number(30, t.ink)),
                  const SizedBox(height: 4),
                  Text('a month', style: AppText.caption(sub)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (final f in plan.features)
            Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                children: [
                  Icon(Icons.check_circle_rounded, size: 18, color: t.gText),
                  const SizedBox(width: 10),
                  Expanded(child: Text(f, style: AppText.body(t.ink, 14))),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _OtherPlan extends StatelessWidget {
  const _OtherPlan({required this.plan, required this.onTap});
  final Plan plan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AppCard(
      radius: 22,
      padding: const EdgeInsets.all(18),
      onTap: onTap,
      semanticLabel: '${plan.name}, ${plan.tagline}, ${plan.priceLabel}',
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(plan.name, style: AppText.cardTitle(t.ink, 20)),
                const SizedBox(height: 4),
                Text(plan.tagline, style: AppText.lead(t.mute, 13)),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 110),
            child: Text(
              plan.priceLabel,
              textAlign: TextAlign.right,
              style: AppText.small(t.mute),
            ),
          ),
        ],
      ),
    );
  }
}
