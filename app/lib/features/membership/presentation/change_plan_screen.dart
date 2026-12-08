import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../join/domain/join_models.dart';
import '../data/membership_repository.dart';
import '../domain/membership_models.dart';

class ChangePlanScreen extends ConsumerStatefulWidget {
  const ChangePlanScreen({super.key});

  @override
  ConsumerState<ChangePlanScreen> createState() => _ChangePlanScreenState();
}

class _ChangePlanScreenState extends ConsumerState<ChangePlanScreen> {
  String? _picked;
  bool _busy = false;

  Future<void> _switch(Plan plan, MembershipInfo ms) async {
    setState(() => _busy = true);
    try {
      final m = await ref
          .read(membershipRepositoryProvider)
          .changePlan(plan.id);
      if (!mounted) return;
      showToast(
        context,
        m.pendingPlan == null
            ? 'Staying on ${ms.plan.name}'
            : 'Switching to ${m.pendingPlan!.label}',
      );
      setState(() => _picked = null);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final ms = ref.watch(membershipProvider);
    final plans = ref.watch(memberPlansProvider);
    final m = ms.valueOrNull?.value;
    final list = plans.valueOrNull?.value;
    final error = ms.error ?? plans.error;
    if (m == null || list == null) {
      return FlowPage(
        content: [
          const ScreenHeader('Change plan', fallback: Routes.profile),
          const SizedBox(height: 18),
          if (error != null)
            ErrorState(
              error: error,
              onRetry: () {
                ref.invalidate(membershipProvider);
                ref.invalidate(memberPlansProvider);
              },
            )
          else
            const SkeletonList(header: false, cards: 2, cardHeight: 150),
        ],
      );
    }
    final pendingId = m.pendingPlan?.plan.id;
    // What the member will be on after the next bill date.
    final targetId = _picked ?? pendingId ?? m.plan.id;
    final target = list.where((p) => p.id == targetId).firstOrNull;
    final changed = _picked != null && _picked != (pendingId ?? m.plan.id);
    final active = m.status == 'active';
    return FlowPage(
      content: [
        const ScreenHeader('Change plan', fallback: Routes.profile),
        if (ms.valueOrNull!.fromCache) ...[
          const SizedBox(height: 12),
          const OfflineBanner(),
        ],
        const SizedBox(height: 16),
        Text(
          active
              ? 'Changes start on your next bill date, ${m.nextBillDateLabel}. No fees for switching.'
              : 'Rejoin first to change your plan.',
          style: AppText.lead(t.mute),
        ),
        if (m.pendingPlan != null) ...[
          const SizedBox(height: 12),
          TintCard(
            radius: 16,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Text(
              'Booked: ${m.pendingPlan!.label}.',
              style: AppText.smallStrong(t.tintInk),
            ),
          ),
        ],
        const SizedBox(height: 18),
        for (final p in list) ...[
          _PlanCard(
            plan: p,
            current: p.id == m.plan.id,
            selected: p.id == targetId,
            onTap: active ? () => setState(() => _picked = p.id) : null,
          ),
          const SizedBox(height: 12),
        ],
      ],
      bottom: [
        SecondaryButton(
          changed && target != null
              ? (target.id == m.plan.id
                    ? 'Stay on ${target.name}'
                    : 'Switch to ${target.name}')
              : 'Pick a plan',
          loading: _busy,
          onPressed: changed && target != null && active
              ? () => _switch(target, m)
              : null,
        ),
        const SizedBox(height: 10),
        Text(
          "We'll email you to confirm. You can switch back before ${m.nextBillDateLabel}.",
          textAlign: TextAlign.center,
          style: AppText.caption(t.mute),
        ),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.current,
    required this.selected,
    this.onTap,
  });

  final Plan plan;
  final bool current;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return ChoiceCard(
      selected: selected,
      onTap: onTap ?? () {},
      radius: 22,
      semanticLabel: [
        plan.name,
        plan.priceLabel,
        if (current) 'current plan',
        ...plan.features,
        ...plan.excluded,
      ].join(', '),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(plan.name, style: AppText.title(t.ink))),
              if (current) Pill('Current', background: t.g, color: t.onG),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            plan.priceLabel,
            style: AppText.bodyStrong(
              plan.price.pence == null ? t.mute : t.ink,
            ),
          ),
          const SizedBox(height: 12),
          for (final f in plan.features) _Feature(text: f, included: true),
          for (final f in plan.excluded) _Feature(text: f, included: false),
        ],
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature({required this.text, required this.included});
  final String text;
  final bool included;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            included ? '✓' : '✕',
            style: AppText.smallStrong(included ? t.gText : t.bad),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppText.smallStrong(included ? t.ink : t.mute),
            ),
          ),
        ],
      ),
    );
  }
}
