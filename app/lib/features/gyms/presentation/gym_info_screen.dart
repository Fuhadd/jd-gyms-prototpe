import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/gyms_repository.dart';
import '../domain/gym_models.dart';

class GymInfoScreen extends ConsumerWidget {
  const GymInfoScreen({super.key, required this.gymId});
  final String gymId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gym = ref.watch(gymDetailProvider(gymId));
    return AppPage(
      onRefresh: () async {
        ref.invalidate(gymDetailProvider(gymId));
        await ref.read(gymDetailProvider(gymId).future);
      },
      children: [
        AsyncView(
          value: gym,
          onRetry: () => ref.invalidate(gymDetailProvider(gymId)),
          loading: const Column(
            children: [
              ScreenHeader('Gym', fallback: Routes.gymFinder),
              SizedBox(height: 18),
              SkeletonList(cards: 3),
            ],
          ),
          builder: (context, g) => _GymInfoBody(g: g),
        ),
      ],
    );
  }
}

class _GymInfoBody extends ConsumerStatefulWidget {
  const _GymInfoBody({required this.g});
  final GymDetail g;

  @override
  ConsumerState<_GymInfoBody> createState() => _GymInfoBodyState();
}

class _GymInfoBodyState extends ConsumerState<_GymInfoBody> {
  bool _busy = false;

  Future<void> _makeHome() async {
    final g = widget.g;
    final ok = await confirmSheet(
      context,
      icon: Icons.home_outlined,
      title: 'Make ${g.town} your home gym?',
      body:
          'Your pass works at 100+ gyms either way. Classes and the live count will '
          'show ${g.town} first.',
      confirm: 'Make it my home gym',
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(gymsRepositoryProvider).setHomeGym(g.id);
      if (mounted) showToast(context, '${g.town} is now your home gym.');
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _directions() async {
    final g = widget.g;
    final uri = Theme.of(context).platform == TargetPlatform.iOS
        ? Uri.parse('https://maps.apple.com/?q=${g.lat},${g.lon}')
        : Uri.parse('geo:${g.lat},${g.lon}?q=${g.lat},${g.lon}');
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    ).catchError((_) => false);
    if (!ok && mounted) showNotInPrototype(context, feature: 'Directions');
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final g = widget.g;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const BackCircleButton(fallback: Routes.gymFinder),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(g.name, style: AppText.title(t.ink)),
                  ),
                  Text(
                    '${g.address} · ${g.opening}',
                    style: AppText.lead(t.mute, 13),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        TintCard(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          onTap: () => context.push(Routes.liveGym(g.id)),
          semanticLabel:
              '${g.count} people in right now. ${g.levelLabel}'
              '${g.usuallyBusyFrom == null ? '' : ', usually busy from ${g.usuallyBusyFrom}'}. '
              'Open live gym',
          child: Row(
            children: [
              AnimatedCount(g.count, style: AppText.number(44, t.ink)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'people in right now',
                      style: AppText.bodyStrong(t.ink),
                    ),
                    Text(
                      g.usuallyBusyFrom == null
                          ? g.levelLabel
                          : '${g.levelLabel} · usually busy from ${g.usuallyBusyFrom}',
                      style: AppText.small(t.tintInk),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: t.tintInk),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GroupCard(
          children: [
            ListRow(label: 'Gym floor', value: g.opening, chevron: false),
            ListRow(label: 'Staffed', value: g.staffedWeekdays, chevron: false),
            ListRow(
              label: 'Weekend staff',
              value: g.staffedWeekend,
              chevron: false,
            ),
          ],
        ),
        const SectionLabel('Facilities', top: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (i, f) in g.facilities.indexed) Tag(f, tinted: i == 0),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                'Contact gym',
                height: 52,
                fontSize: 14,
                icon: Icons.chat_bubble_outline_rounded,
                onPressed: () => context.push(Routes.contactGym(g.id)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SecondaryButton(
                'Directions',
                height: 52,
                fontSize: 14,
                icon: Icons.near_me_outlined,
                onPressed: _directions,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (g.isHome)
          TintCard(
            radius: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_rounded, color: t.gText, size: 20),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'This is your home gym',
                    style: AppText.bodyStrong(t.tintInk),
                  ),
                ),
              ],
            ),
          )
        else
          PrimaryButton(
            'Make this my home gym',
            height: 54,
            fontSize: 15,
            loading: _busy,
            onPressed: _busy ? null : _makeHome,
          ),
      ],
    );
  }
}
