import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../membership/data/membership_repository.dart';
import 'payment_failed_card.dart';

/// Deep-link target for a failed payment notification. Home shows the same card.
class PaymentFailedScreen extends ConsumerWidget {
  const PaymentFailedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final m = ref.watch(membershipProvider);
    return AppPage(
      onRefresh: () async {
        ref.invalidate(membershipProvider);
        await ref.read(membershipProvider.future);
      },
      children: [
        const ScreenHeader('Payment', fallback: Routes.home),
        const SizedBox(height: 18),
        AsyncView(
          value: m,
          onRetry: () => ref.invalidate(membershipProvider),
          builder: (context, ms) {
            final f = ms.paymentFailed;
            if (f == null) {
              return EmptyState(
                icon: Icons.check_circle_outline_rounded,
                title: "You're all sorted",
                body: 'There are no failed payments on your membership.',
                action: 'See payments',
                onAction: () => context.pushReplacement(Routes.payments),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PaymentFailedCard(f: f),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text('Need more time? ', style: AppText.caption(t.mute)),
                      TextLink(
                        'Talk to us',
                        size: 12,
                        onTap: () => context.push(Routes.support),
                      ),
                      Text(
                        '. We never ask for card details by email or text.',
                        style: AppText.caption(t.mute),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
