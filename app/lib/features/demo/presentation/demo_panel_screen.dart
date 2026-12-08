import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/config/env.dart';
import '../../../core/notifications/local_notifications.dart';
import '../../../core/providers.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/dev_repository.dart';

class _Trigger {
  const _Trigger(
    this.action,
    this.title,
    this.subtitle,
    this.icon, {
    this.push,
  });
  final String action;
  final String title;
  final String subtitle;
  final IconData icon;

  /// Also show a device notification, as the real service would push one.
  final String? push;
}

const _triggers = [
  _Trigger(
    'waitlist-offer',
    'Offer a waitlist space',
    'Frees a space on your next waitlisted class',
    Icons.hourglass_top_rounded,
    push: 'A space opened up',
  ),
  _Trigger(
    'quiet',
    'Make the gym quiet',
    'Drops your home gym to quiet for 10 minutes',
    Icons.self_improvement_rounded,
    push: 'Your gym is quiet now',
  ),
  _Trigger(
    'fail-payment',
    'Fail the last payment',
    'Home shows the payment problem until you retry',
    Icons.credit_card_off_outlined,
    push: "Payment didn't go through",
  ),
  _Trigger(
    'end-class',
    'End your next class',
    "So you're asked how it went",
    Icons.flag_outlined,
    push: 'How was your class?',
  ),
];

/// Hidden panel for demos: tap the version in Settings seven times.
class DemoPanelScreen extends ConsumerStatefulWidget {
  const DemoPanelScreen({super.key});

  @override
  ConsumerState<DemoPanelScreen> createState() => _DemoPanelScreenState();
}

class _DemoPanelScreenState extends ConsumerState<DemoPanelScreen> {
  String? _busy;

  Future<void> _run(_Trigger tr) async {
    setState(() => _busy = tr.action);
    try {
      final r = await ref.read(devRepositoryProvider).trigger(tr.action);
      final route = r.route;
      if (tr.push != null && route != null) {
        await ref
            .read(localNotificationsProvider)
            .show(
              900100 + _triggers.indexOf(tr),
              tr.push!,
              r.message,
              route: route,
            );
      }
      if (!mounted) return;
      showToast(context, r.message);
      if (route != null) context.push(route);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _reset() async {
    final ok = await confirmSheet(
      context,
      title: 'Reset demo data?',
      body: 'Everything goes back to the start and you are signed out.',
      confirm: 'Reset',
      destructive: true,
      icon: Icons.restart_alt_rounded,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = 'reset');
    try {
      await ref.read(devRepositoryProvider).trigger('reset');
      await ref.read(sessionProvider.notifier).forget();
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
      if (mounted) setState(() => _busy = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final offline = ref.watch(devOfflineProvider);
    return AppPage(
      children: [
        const ScreenHeader('Demo panel', fallback: Routes.settings),
        const SizedBox(height: 10),
        Text(
          'Set up moments for a demo. Changes are real in the local API.',
          style: AppText.lead(t.mute),
        ),
        const SectionLabel('Moments', top: 18),
        GroupCard(
          children: [
            for (final tr in _triggers)
              ListRow(
                label: _busy == tr.action ? '${tr.title}…' : tr.title,
                subtitle: tr.subtitle,
                height: 60,
                leading: IconTile(tr.icon, background: t.tint, color: t.gText),
                onTap: _busy == null ? () => _run(tr) : null,
              ),
          ],
        ),
        const SectionLabel('Connection'),
        GroupCard(
          children: [
            ToggleRow(
              label: 'Pretend to be offline',
              subtitle: 'Every request fails as if there were no signal',
              value: offline,
              onChanged: (v) => ref.read(devOfflineProvider.notifier).set(v),
            ),
          ],
        ),
        const SectionLabel('Previews'),
        GroupCard(
          children: [
            ListRow(
              label: 'Wallet, watch and widgets',
              onTap: () => context.push(Routes.beyond),
            ),
            ListRow(
              label: 'Lock screen and alerts',
              onTap: () => context.push(Routes.liveActivity),
            ),
          ],
        ),
        const SizedBox(height: 18),
        DestructiveButton(
          'Reset demo data',
          loading: _busy == 'reset',
          onPressed: _busy == null ? _reset : null,
        ),
        const SizedBox(height: 14),
        Text(
          'API ${Env.apiBaseUrl}\n${Env.unofficialLabel}',
          textAlign: TextAlign.center,
          style: AppText.caption(t.mute),
        ),
      ],
    );
  }
}
