import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/device/biometrics.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/join_repository.dart';

/// Welcome after joining: the new pass and the first receipt.
class JoinDoneScreen extends ConsumerWidget {
  const JoinDoneScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final result = ref.watch(joinResultProvider);
    final creds = ref.watch(sessionProvider).credentials;
    if (result == null || creds == null) return const RedirectTo(Routes.home);
    final first = creds.firstName;
    return FlowPage(
      content: [
        const SizedBox(height: 20),
        const _Confetti(),
        const SizedBox(height: 18),
        Semantics(
          header: true,
          child: Text(
            'Welcome to\nJD Gyms, $first',
            textAlign: TextAlign.center,
            style: AppText.display(38, t.ink).copyWith(height: 1.02),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Your pass is ready. Walk in to ${result.homeGym}, or any of 100+ gyms, from today.',
          textAlign: TextAlign.center,
          style: AppText.lead(t.mute, 16),
        ),
        const SizedBox(height: 28),
        MiniPassCard(
          name: _fullName(ref, first),
          subtitle: 'Home gym · ${result.homeGym}',
          badge: result.planName,
          qrData: result.memberNumber,
          angle: -2 * math.pi / 180,
          onTap: () => context.go(Routes.pass),
        ),
        const SizedBox(height: 22),
        GroupCard(
          children: [
            const ListRow(
              label: 'Receipt',
              value: 'Sent to your email',
              chevron: false,
              height: 50,
            ),
            ListRow(
              label: 'Next payment',
              value: result.nextPaymentLabel,
              chevron: false,
              height: 50,
            ),
          ],
        ),
      ],
      bottom: [
        PrimaryButton(
          'Set up ${ref.watch(biometricLabelText)} and alerts',
          onPressed: () => context.push(Routes.setup),
        ),
        const SizedBox(height: 4),
        Center(
          child: TextLink('Skip for now', onTap: () => context.go(Routes.home)),
        ),
      ],
    );
  }

  String _fullName(WidgetRef ref, String first) =>
      ref.watch(joinedNameProvider) ?? first;
}

class _Confetti extends StatelessWidget {
  const _Confetti();

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    Widget dot(double w, double h, Color c, double top, [double deg = 0]) =>
        Padding(
          padding: EdgeInsets.only(top: top),
          child: Transform.rotate(
            angle: deg * math.pi / 180,
            child: Container(
              width: w,
              height: h,
              decoration: BoxDecoration(
                color: c,
                borderRadius: BorderRadius.circular(h / 2),
              ),
            ),
          ),
        );
    return ExcludeSemantics(
      child: SizedBox(
        height: 40,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            dot(10, 10, t.h2, 18),
            const SizedBox(width: 10),
            dot(14, 6, t.amber, 0, 30),
            const SizedBox(width: 10),
            dot(8, 8, t.g, 30),
            const SizedBox(width: 10),
            dot(14, 6, t.h2, 8, -25),
            const SizedBox(width: 10),
            dot(10, 10, t.amber, 24),
          ],
        ),
      ),
    );
  }
}
