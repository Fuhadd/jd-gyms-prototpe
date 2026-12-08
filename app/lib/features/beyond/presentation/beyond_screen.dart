import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/preview_colors.dart';
import '../../../core/util/clock.dart';
import '../../../core/widgets/widgets.dart';
import '../../classes/data/bookings_repository.dart';
import '../../gyms/data/gyms_repository.dart';
import '../../membership/data/membership_repository.dart';
import '../../profile/data/member_repository.dart';
import '../../progress/data/progress_repository.dart';

/// Previews of the pass and live data outside the app. Simulated: no Wallet pass, watch
/// app or widget is installed.
class BeyondScreen extends ConsumerWidget {
  const BeyondScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final m = ref.watch(memberProvider).valueOrNull?.value;
    final plan = ref.watch(membershipProvider).valueOrNull?.value.plan.name;
    final gymId = m?.homeGym.id ?? 'wigan';
    final occ = ref.watch(occupancyProvider(gymId)).valueOrNull?.value;
    final p = ref.watch(progressProvider).valueOrNull?.value;
    final next = ref
        .watch(bookingsProvider)
        .valueOrNull
        ?.value
        .bookings
        .firstOrNull
        ?.klass;
    return AppPage(
      children: [
        const ScreenHeader(
          'Wallet, watch and widgets',
          fallback: Routes.settings,
        ),
        const SizedBox(height: 18),
        Text(
          'Leave your phone\nin the locker.',
          style: AppText.display(32, t.ink),
        ),
        const SizedBox(height: 10),
        Text(
          'Your pass, the live count and your next class, wherever you look.',
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 8),
        const Pill('Preview · simulated'),
        const SizedBox(height: 24),
        _Caption(
          title: 'Wallet pass',
          body: 'Double-click to open at the gate',
          child: _WalletPass(
            name: m?.fullName ?? '',
            gym: m?.homeGym.name ?? '',
            plan: plan ?? '',
            data: m?.memberNumber ?? 'preview',
          ),
        ),
        const SizedBox(height: 28),
        _Caption(
          title: 'Apple Watch and Wear OS',
          body: 'Same pass, on your wrist',
          child: Center(child: _Watch(data: m?.memberNumber ?? 'preview')),
        ),
        const SizedBox(height: 28),
        _Caption(
          title: 'Home-screen widgets',
          body: 'How busy it is, your streak, your next class',
          child: Column(
            children: [
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: AppCard(
                        radius: 24,
                        padding: const EdgeInsets.all(14),
                        child: _Widget(
                          label: occ?.town ?? m?.homeGym.name ?? '',
                          value: occ == null ? '–' : '${occ.count}',
                          foot: occ == null ? '' : '${occ.levelLabel} now',
                          footColour: t.ok,
                          ink: t.ink,
                          mute: t.mute,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: t.g,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: _Widget(
                          label: 'Streak',
                          value: p == null ? '–' : '${p.streakWeeks} wk',
                          foot: p == null
                              ? ''
                              : '${p.thisWeek} of ${p.weeklyGoal} visits',
                          footColour: t.onG,
                          ink: t.onG,
                          mute: t.onG,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TintCard(
                radius: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      next == null ? 'Up next' : 'Up next · booked',
                      style: AppText.smallStrong(t.tintInk, 12),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      next == null
                          ? 'Nothing booked'
                          : '${next.name} ${next.timeLabel}',
                      style: AppText.title(t.ink),
                    ),
                    if (next != null)
                      Text(next.studio, style: AppText.caption(t.tintInk)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SecondaryButton(
          'Lock screen and alerts',
          onPressed: () => context.push(Routes.liveActivity),
        ),
      ],
    );
  }
}

class _Caption extends StatelessWidget {
  const _Caption({
    required this.title,
    required this.body,
    required this.child,
  });
  final String title;
  final String body;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        child,
        const SizedBox(height: 14),
        Text(title, style: AppText.bodyStrong(t.ink)),
        Text(body, style: AppText.small(t.mute)),
      ],
    );
  }
}

class _WalletPass extends StatelessWidget {
  const _WalletPass({
    required this.name,
    required this.gym,
    required this.plan,
    required this.data,
  });
  final String name;
  final String gym;
  final String plan;
  final String data;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    Widget field(String label, String value, {bool end = false}) => Column(
      crossAxisAlignment: end
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.smallStrong(PreviewColors.passInk, 10)),
        Text(value, style: AppText.bodyStrong(PreviewColors.passInk, 16)),
      ],
    );
    return Semantics(
      label: 'Wallet pass preview for $name, $plan, home gym $gym',
      excludeSemantics: true,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: t.g,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: t.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: PreviewColors.passInk,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      'JD',
                      style: AppText.smallStrong(
                        PreviewColors.passWhite,
                        11,
                      ).copyWith(fontStyle: FontStyle.italic),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'GYMS',
                    style: AppText.bodyStrong(PreviewColors.passInk, 14),
                  ),
                  const Spacer(),
                  field('PLAN', plan, end: true),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  field('MEMBER', name),
                  field('HOME GYM', gym, end: true),
                ],
              ),
            ),
            Container(
              color: PreviewColors.passWhite,
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  QrImageView(
                    data: data,
                    size: 130,
                    padding: EdgeInsets.zero,
                    eyeStyle: const QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: PreviewColors.passInk,
                    ),
                    dataModuleStyle: const QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: PreviewColors.passInk,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap or scan at any JD Gym',
                    style: AppText.smallStrong(PreviewColors.passMute, 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Watch extends StatelessWidget {
  const _Watch({required this.data});
  final String data;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final now = TimeOfDay.fromDateTime(clockNow());
    return Semantics(
      label: 'Watch preview showing your pass',
      excludeSemantics: true,
      child: Container(
        width: 200,
        height: 240,
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
        decoration: BoxDecoration(
          color: PreviewColors.deviceBody,
          borderRadius: BorderRadius.circular(56),
          border: Border.all(color: PreviewColors.deviceRing, width: 6),
        ),
        child: FittedBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('JD GYMS', style: AppText.smallStrong(t.g, 12)),
                  const SizedBox(width: 24),
                  Text(
                    now.format(context),
                    style: AppText.smallStrong(PreviewColors.onDevice, 12),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                color: PreviewColors.passWhite,
                padding: const EdgeInsets.all(6),
                child: QrImageView(
                  data: data,
                  size: 100,
                  padding: EdgeInsets.zero,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Works without your phone',
                style: AppText.smallStrong(PreviewColors.onDeviceMute, 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Widget extends StatelessWidget {
  const _Widget({
    required this.label,
    required this.value,
    required this.foot,
    required this.footColour,
    required this.ink,
    required this.mute,
  });
  final String label;
  final String value;
  final String foot;
  final Color footColour;
  final Color ink;
  final Color mute;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$label widget: $value. $foot',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.smallStrong(mute, 12)),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, style: AppText.number(38, ink)),
          ),
          const SizedBox(height: 6),
          Text(foot, style: AppText.smallStrong(footColour, 12)),
        ],
      ),
    );
  }
}
