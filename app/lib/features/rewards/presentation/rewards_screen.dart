import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/rewards_repository.dart';
import '../domain/rewards_models.dart';

class RewardsScreen extends ConsumerWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final r = ref.watch(rewardsProvider);
    final tier = r.valueOrNull?.value.tier;
    return AppPage(
      onRefresh: () async {
        ref.invalidate(rewardsProvider);
        ref.invalidate(offersProvider);
        await ref.read(rewardsProvider.future);
      },
      children: [
        Row(
          children: [
            Expanded(child: Text('Rewards', style: AppText.h1(t.ink))),
            if (tier != null) _TierChip(tier: tier),
          ],
        ),
        const SizedBox(height: 18),
        AsyncView(
          value: r,
          onRetry: () => ref.invalidate(rewardsProvider),
          builder: (context, d) => _Body(d: d),
        ),
      ],
    );
  }
}

class _TierChip extends StatelessWidget {
  const _TierChip({required this.tier});
  final Tier tier;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Tappable(
      onTap: () => context.push(Routes.linkStatus),
      radius: 22,
      semanticLabel: 'JD Status ${tier.name}',
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Center(
          child: Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: t.card,
              border: Border.all(color: t.line),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: colorFromHex(tier.colour) ?? t.amber,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'JD Status ${tier.name}',
                  style: AppText.smallStrong(t.ink),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.d});
  final RewardsData d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final offers = ref.watch(offersProvider).valueOrNull?.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: t.g,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                label: 'JD Cash balance ${d.balance.display}',
                excludeSemantics: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('JD Cash balance', style: AppText.smallStrong(t.onG)),
                    const SizedBox(height: 10),
                    Text(d.balance.display, style: AppText.number(52, t.onG)),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(d.blurb, style: AppText.smallStrong(t.onG)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _HeroButton(
                      'Spend it',
                      solid: true,
                      onTap: () => showNotInPrototype(
                        context,
                        feature: 'Spending JD Cash',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _HeroButton(
                      'How it works',
                      onTap: () => context.push(Routes.linkStatus),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SectionLabel('Earn by training', top: 20),
        GroupCard(
          children: [for (final task in d.earnTasks) _EarnRow(task: task)],
        ),
        if (offers != null && offers.isNotEmpty) ...[
          const SectionLabel('Member offers', top: 20),
          _OfferGrid(offers: offers),
        ],
      ],
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton(this.label, {required this.onTap, this.solid = false});
  final String label;
  final VoidCallback onTap;
  final bool solid;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Tappable(
      onTap: onTap,
      radius: 14,
      semanticLabel: label,
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: solid ? t.qr : t.qr.withValues(alpha: .4),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(label, style: AppText.button(t.onG, 14)),
      ),
    );
  }
}

class _EarnRow extends StatelessWidget with FullWidthRow {
  const _EarnRow({required this.task});
  final EarnTask task;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final route = task.route;
    final progress = task.progress;
    return Semantics(
      button: route != null,
      label: [
        task.title,
        if (progress != null) '${(progress * 100).round()}% done',
        ?task.subtitle,
        'earns ${task.reward.display}',
      ].join(', '),
      excludeSemantics: true,
      child: InkWell(
        onTap: route == null ? null : () => context.push(route),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 62),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(task.title, style: AppText.bodyStrong(t.ink)),
                      if (progress != null) ...[
                        const SizedBox(height: 8),
                        ProgressBar(value: progress),
                      ],
                      if (task.subtitle != null)
                        Text(task.subtitle!, style: AppText.caption(t.mute)),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Text(task.reward.display, style: AppText.smallStrong(t.ok, 14)),
                if (route != null) ...[
                  const SizedBox(width: 4),
                  Icon(Icons.chevron_right_rounded, color: t.mute, size: 20),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OfferGrid extends StatelessWidget {
  const _OfferGrid({required this.offers});
  final List<OfferSummary> offers;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final rows = <List<OfferSummary>>[
      for (var i = 0; i < offers.length; i += 2)
        offers.sublist(i, (i + 2).clamp(0, offers.length)),
    ];
    Widget tile(OfferSummary o) {
      final body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(o.headline, style: AppText.number(26, t.ink)),
          ),
          const SizedBox(height: 8),
          Text(
            o.title,
            style: AppText.smallStrong(o.featured ? t.tintInk : t.mute),
          ),
        ],
      );
      void open() => context.push(Routes.offer(o.id));
      final label = '${o.headline}, ${o.title}';
      return o.featured
          ? TintCard(radius: 20, onTap: open, semanticLabel: label, child: body)
          : AppCard(onTap: open, semanticLabel: label, child: body);
    }

    return Column(
      children: [
        for (final (i, r) in rows.indexed) ...[
          if (i > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tile(r[0])),
                const SizedBox(width: 10),
                Expanded(
                  child: r.length > 1 ? tile(r[1]) : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
