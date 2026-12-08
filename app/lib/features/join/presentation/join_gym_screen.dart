import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../gyms/domain/gym_models.dart';
import '../data/join_repository.dart';

/// Join step 1: choose a home gym.
class JoinGymScreen extends ConsumerStatefulWidget {
  const JoinGymScreen({super.key});

  @override
  ConsumerState<JoinGymScreen> createState() => _JoinGymScreenState();
}

class _JoinGymScreenState extends ConsumerState<JoinGymScreen> {
  String _query = '';
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _search(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) setState(() => _query = q.trim());
    });
  }

  void _choose(GymSummary g) {
    ref
        .read(joinDraftProvider.notifier)
        .update((d) => d.copyWith(gymId: g.id, gymTown: g.town, plan: null));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final draft = ref.watch(joinDraftProvider);
    final gyms = ref.watch(joinGymsProvider(_query));
    return FlowPage(
      content: [
        const Row(
          children: [
            BackCircleButton(fallback: Routes.welcome),
            SizedBox(width: 12),
            Expanded(child: StepProgress(step: 1, total: 4)),
          ],
        ),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text('Choose your home gym', style: AppText.h1(t.ink)),
        ),
        const SizedBox(height: 6),
        Text('You can change it any time.', style: AppText.lead(t.mute)),
        const SizedBox(height: 16),
        SearchField(hint: 'Town or postcode', onChanged: _search),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 10, 4, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _query.isEmpty ? 'Near you' : 'Results',
                  style: AppText.small(t.mute),
                ),
              ),
              TextLink(
                'Use my location',
                size: 13,
                onTap: () => showToast(
                  context,
                  'Using a demo location in Wigan. Your real location is not used.',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        gyms.when(
          data: (list) => list.isEmpty
              ? const EmptyState(
                  title: 'No gyms found',
                  body: 'Try another town or postcode.',
                  icon: Icons.search_off_rounded,
                )
              : Column(
                  children: [
                    for (final g in list.take(6)) ...[
                      _GymOption(
                        gym: g,
                        selected: g.id == draft.gymId,
                        onTap: () => _choose(g),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
          error: (e, _) => ErrorState(
            error: e,
            onRetry: () => ref.invalidate(joinGymsProvider(_query)),
          ),
          loading: () => const SkeletonList(cards: 5, cardHeight: 64),
        ),
      ],
      bottom: [
        PrimaryButton(
          'Continue with ${draft.gymTown}',
          onPressed: () => context.push(Routes.joinPlan),
        ),
      ],
    );
  }
}

class _GymOption extends StatelessWidget {
  const _GymOption({
    required this.gym,
    required this.selected,
    required this.onTap,
  });
  final GymSummary gym;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return ChoiceCard(
      selected: selected,
      onTap: onTap,
      semanticLabel:
          '${gym.town}, ${gym.distanceLabel}, ${gym.opening}, ${gym.levelLabel}',
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(gym.town, style: AppText.bodyStrong(t.ink)),
                Text(
                  '${gym.distanceLabel} · ${gym.opening}',
                  style: AppText.caption(selected ? t.tintInk : t.mute),
                ),
              ],
            ),
          ),
          BusyLabel(level: gym.level.name, label: gym.levelLabel),
          const SizedBox(width: 12),
          RadioDot(selected: selected),
        ],
      ),
    );
  }
}
