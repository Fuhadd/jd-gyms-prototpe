import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../membership/data/membership_repository.dart';
import '../../membership/domain/membership_models.dart';
import '../data/member_repository.dart';
import '../domain/member_models.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final member = ref.watch(memberProvider);
    final membership = ref.watch(membershipProvider);
    return AppPage(
      onRefresh: () async {
        ref.invalidate(memberProvider);
        ref.invalidate(membershipProvider);
        await Future.wait([
          ref.read(memberProvider.future),
          ref.read(membershipProvider.future),
        ]);
      },
      children: [
        AsyncView(
          value: member,
          onRetry: () => ref.invalidate(memberProvider),
          builder: (context, m) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Header(m: m),
              const SizedBox(height: 16),
              AsyncView(
                value: membership,
                onRetry: () => ref.invalidate(membershipProvider),
                loading: const Skeleton(height: 200, radius: 22),
                builder: (context, ms) => _MembershipCard(m: m, ms: ms),
              ),
            ],
          ),
        ),
        const SectionLabel('Manage', top: 18),
        GroupCard(
          children: [
            ListRow(
              label: 'Change plan',
              onTap: () => context.push(Routes.changePlan),
            ),
            ListRow(
              label: 'Payments and receipts',
              onTap: () => context.push(Routes.payments),
            ),
            ListRow(
              label: 'Settings and privacy',
              onTap: () => context.push(Routes.settings),
            ),
            ListRow(
              label: 'Help and app feedback',
              onTap: () => context.push(Routes.help),
            ),
            ListRow(
              label: 'Cancel membership',
              onTap: () => context.push(Routes.cancel),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _OutlineButton(
                'Sign out everywhere',
                destructive: true,
                onTap: () => _signOut(context, ref, everywhere: true),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _OutlineButton(
                'Log out',
                onTap: () => _signOut(context, ref),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _signOut(
    BuildContext context,
    WidgetRef ref, {
    bool everywhere = false,
  }) async {
    final ok = await confirmSheet(
      context,
      title: everywhere ? 'Sign out everywhere?' : 'Log out?',
      body: everywhere
          ? 'You will be signed out on every phone, tablet and watch, including this one.'
          : 'Your offline pass is removed from this phone until you sign in again.',
      confirm: everywhere ? 'Sign out everywhere' : 'Log out',
      cancel: 'Stay signed in',
      destructive: everywhere,
      icon: Icons.logout_rounded,
    );
    if (!ok) return;
    await ref.read(sessionProvider.notifier).signOut(everywhere: everywhere);
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.m});
  final MemberProfile m;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Row(
      children: [
        Tappable(
          onTap: () => context.push(Routes.details),
          radius: 28,
          semanticLabel: 'Personal details',
          child: Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: t.tint, shape: BoxShape.circle),
            child: Text(m.initials, style: AppText.cardTitle(t.tintInk, 19)),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(m.fullName, style: AppText.title(t.ink)),
              ),
              const SizedBox(height: 2),
              Text(
                '${m.email} · ${m.memberNumber}',
                style: AppText.smallStrong(t.mute),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        BackCircleButton(
          icon: Icons.settings_outlined,
          label: 'Settings',
          onPressed: () => context.push(Routes.settings),
        ),
      ],
    );
  }
}

class _MembershipCard extends ConsumerWidget {
  const _MembershipCard({required this.m, required this.ms});
  final MemberProfile m;
  final MembershipInfo ms;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final f = ms.freeze;
    final active = ms.status == 'active';
    return AppCard(
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Semantics(
                  label: 'Membership ${ms.plan.name}, ${ms.priceLabel}',
                  excludeSemantics: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Membership', style: AppText.smallStrong(t.mute)),
                      const SizedBox(height: 4),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${ms.plan.name} ',
                              style: AppText.title(t.ink),
                            ),
                            TextSpan(
                              text: ms.priceLabel,
                              style: AppText.bodyStrong(t.mute),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Pill(
                ms.statusLabel,
                background: active ? t.tint : t.badTint,
                color: active ? t.tintInk : t.bad,
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (ms.cancellation != null)
            _Banner(
              icon: Icons.event_busy_rounded,
              title: 'Membership ends ${ms.cancellation!.endsLabel}',
              body: 'Nothing more to pay',
              action: 'Rejoin',
              onTap: () => context.push(Routes.cancelDone),
              warn: true,
            )
          else if (ms.paymentFailed != null)
            _Banner(
              icon: Icons.error_outline_rounded,
              title: "Payment didn't go through",
              body: 'Pass works until ${ms.paymentFailed!.passWorksUntilLabel}',
              action: 'Fix',
              onTap: () => context.push(Routes.paymentFailed),
              warn: true,
            )
          else if (f != null)
            _Banner(
              icon: Icons.ac_unit_rounded,
              title: f.inProgress ? 'Frozen' : 'Freeze booked',
              body: '${f.rangeLabel} · no payments while frozen',
              action: 'Change',
              onTap: () => context.push(Routes.freezeDone),
            )
          else
            _Banner(
              icon: Icons.ac_unit_rounded,
              title: 'Need a break?',
              body: 'Freeze 1 to 3 months · no payments while frozen',
              action: 'Freeze',
              onTap: () => context.push(Routes.freeze),
            ),
          if (ms.pendingPlan != null) ...[
            const SizedBox(height: 8),
            Text(
              'Switching to ${ms.pendingPlan!.label}',
              style: AppText.smallStrong(t.mute),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Home gym', style: AppText.smallStrong(t.mute)),
                    const SizedBox(height: 3),
                    Text(m.homeGym.name, style: AppText.bodyStrong(t.ink)),
                    _Link(
                      'Contact your gym',
                      () => context.push(Routes.contactGym(m.homeGym.id)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Referral code', style: AppText.smallStrong(t.mute)),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            m.referralCode,
                            style: AppText.mono(t.ink, 15),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(
                          width: 44,
                          height: 44,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            tooltip: 'Copy referral code',
                            iconSize: 16,
                            color: t.mute,
                            icon: const Icon(Icons.copy_rounded),
                            onPressed: () async {
                              await ref
                                  .read(deviceActionsProvider)
                                  .copy(m.referralCode);
                              if (context.mounted) {
                                showToast(context, 'Code copied');
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    _Link('Share, get £5', () => context.push(Routes.refer)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Link extends StatelessWidget {
  const _Link(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 32),
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: 1,
            child: Text(label, style: AppText.smallStrong(t.gText)),
          ),
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({
    required this.icon,
    required this.title,
    required this.body,
    required this.action,
    required this.onTap,
    this.warn = false,
  });
  final IconData icon;
  final String title;
  final String body;
  final String action;
  final VoidCallback onTap;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final fg = warn ? t.bad : t.tintInk;
    return Tappable(
      onTap: onTap,
      radius: 16,
      semanticLabel: '$title. $body. $action',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: warn ? t.badTint : t.tint,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: fg),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.bodyStrong(t.ink, 14)),
                  Text(body, style: AppText.caption(fg)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(action, style: AppText.smallStrong(fg)),
          ],
        ),
      ),
    );
  }
}

class _OutlineButton extends StatelessWidget {
  const _OutlineButton(
    this.label, {
    required this.onTap,
    this.destructive = false,
  });
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AppCard(
      radius: 16,
      padding: EdgeInsets.zero,
      height: 48,
      onTap: onTap,
      semanticLabel: label,
      child: Center(
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppText.button(destructive ? t.bad : t.ink, 14),
        ),
      ),
    );
  }
}
