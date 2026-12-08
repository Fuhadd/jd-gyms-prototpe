import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../membership/domain/membership_models.dart';
import '../data/payments_repository.dart';

/// "Your payment didn't go through" with update and retry, on Home, Payments and
/// the PaymentFailed screen.
class PaymentFailedCard extends ConsumerStatefulWidget {
  const PaymentFailedCard({super.key, required this.f});
  final FailedPayment f;

  @override
  ConsumerState<PaymentFailedCard> createState() => _PaymentFailedCardState();
}

class _PaymentFailedCardState extends ConsumerState<PaymentFailedCard> {
  bool _busy = false;

  Future<void> _retry() async {
    final f = widget.f;
    final ok = await confirmSheet(
      context,
      icon: Icons.lock_outline_rounded,
      title: 'Try ${f.amount.display} again?',
      body:
          'Simulated: we take ${f.amount.display} from ${f.methodLabel}. No real money moves.',
      confirm: 'Pay ${f.amount.display}',
      cancel: 'Not now',
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      final r = await ref.read(paymentsRepositoryProvider).retry();
      if (mounted) showToast(context, r.message);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final f = widget.f;
    return AppCard(
      radius: 24,
      color: t.badTint,
      borderColor: t.bad,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            liveRegion: true,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconTile(
                  Icons.error_outline_rounded,
                  size: 40,
                  radius: 20,
                  background: t.card,
                  color: t.bad,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your ${f.dateLabel} payment didn't go through",
                        style: AppText.cardTitle(t.ink),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'No stress. Your pass still works until ${f.passWorksUntilLabel} while you sort it.',
                        style: AppText.small(t.mute),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: t.card,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Amount due', style: AppText.caption(t.mute)),
                      const SizedBox(height: 4),
                      Text(f.amount.display, style: AppText.number(22, t.ink)),
                    ],
                  ),
                ),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Pays with', style: AppText.caption(t.mute)),
                      const SizedBox(height: 4),
                      Text(
                        f.methodLabel,
                        textAlign: TextAlign.right,
                        style: AppText.bodyStrong(t.ink, 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            'Update payment method',
            height: 50,
            fontSize: 15,
            onPressed: () => context.push(Routes.paymentMethod),
          ),
          const SizedBox(height: 8),
          SecondaryButton(
            'Try ${f.amount.display} again now',
            height: 50,
            fontSize: 15,
            loading: _busy,
            onPressed: _busy ? null : _retry,
          ),
        ],
      ),
    );
  }
}
