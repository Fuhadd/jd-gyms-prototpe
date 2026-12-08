import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/payments_repository.dart';
import '../domain/payment_models.dart';
import 'method_badge.dart';
import 'payment_failed_card.dart';

class PaymentsScreen extends ConsumerWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(paymentsProvider);
    return AppPage(
      onRefresh: () async {
        ref.invalidate(paymentsProvider);
        await ref.read(paymentsProvider.future);
      },
      children: [
        const ScreenHeader('Payments', fallback: Routes.profile),
        const SizedBox(height: 18),
        AsyncView(
          value: p,
          onRetry: () => ref.invalidate(paymentsProvider),
          builder: (context, d) => _Body(d: d),
        ),
      ],
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.d});
  final PaymentsData d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final next = d.nextPayment;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (d.failed != null) ...[
          PaymentFailedCard(f: d.failed!),
          const SizedBox(height: 12),
        ],
        AppCard(
          radius: 22,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Next payment', style: AppText.smallStrong(t.mute)),
              const SizedBox(height: 6),
              if (next != null && next.pence != null)
                Semantics(
                  label:
                      'Next payment ${next.display} on ${d.nextPaymentDateLabel ?? ''}',
                  excludeSemantics: true,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          next.display,
                          style: AppText.number(40, t.ink),
                        ),
                      ),
                      Text(
                        d.nextPaymentDateLabel ?? '',
                        style: AppText.bodyStrong(t.ink, 14),
                      ),
                    ],
                  ),
                )
              else
                Text(
                  d.nextPaymentNote ??
                      (next == null
                          ? 'Nothing more to pay'
                          : '${next.display}${d.nextPaymentDateLabel == null ? '' : ' on ${d.nextPaymentDateLabel}'}'),
                  style: AppText.title(t.ink),
                ),
              const SizedBox(height: 14),
              Divider(height: 1, color: t.line),
              const SizedBox(height: 4),
              Row(
                children: [
                  MethodBadge(kind: d.method.kind, brand: d.method.brand),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      d.method.label,
                      style: AppText.bodyStrong(t.ink, 14),
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.push(Routes.paymentMethod),
                    style: TextButton.styleFrom(
                      minimumSize: const Size(44, 44),
                    ),
                    child: Text(
                      'Change',
                      semanticsLabel: 'Change payment method',
                      style: AppText.smallStrong(t.gText, 14),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionLabel(
          'History',
          top: 20,
          trailing: d.history.isEmpty
              ? null
              : TextLink(
                  'Download all',
                  size: 13,
                  onTap: () => showNotInPrototype(
                    context,
                    feature: 'Downloading every receipt at once',
                  ),
                ),
        ),
        if (d.history.isEmpty)
          const EmptyState(
            icon: Icons.receipt_long_outlined,
            title: 'No payments yet',
            body: 'Your receipts show here after your first payment.',
          )
        else
          GroupCard(children: [for (final p in d.history) _PaymentRow(p: p)]),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('Something look wrong? ', style: AppText.caption(t.mute)),
              TextLink(
                'Ask support',
                size: 12,
                onTap: () => context.push(Routes.support),
              ),
              Text(
                " and we'll sort it in the chat.",
                style: AppText.caption(t.mute),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PaymentRow extends ConsumerStatefulWidget with FullWidthRow {
  const _PaymentRow({required this.p});
  final PaymentRow p;

  @override
  ConsumerState<_PaymentRow> createState() => _PaymentRowState();
}

class _PaymentRowState extends ConsumerState<_PaymentRow> {
  bool _busy = false;

  Future<void> _receipt() async {
    setState(() => _busy = true);
    try {
      final path = await ref.read(paymentsRepositoryProvider).receipt(widget.p);
      await ref
          .read(deviceActionsProvider)
          .shareFile(path, subject: 'JD Gyms receipt, ${widget.p.dateLabel}');
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } on Exception catch (e) {
      debugPrint('Receipt failed: $e');
      if (mounted) showToast(context, "Couldn't save the receipt. Try again.");
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final p = widget.p;
    final statusColour = switch (p.status) {
      'failed' => t.bad,
      'refunded' => t.gText,
      _ => t.ok,
    };
    return Semantics(
      button: true,
      label: '${p.dateLabel}, ${p.statusLabel}, ${p.amount.display}. Receipt',
      excludeSemantics: true,
      child: InkWell(
        onTap: _busy ? null : _receipt,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 58),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.dateLabel, style: AppText.bodyStrong(t.ink)),
                      Text(
                        p.statusLabel,
                        style: AppText.smallStrong(statusColour, 12),
                      ),
                    ],
                  ),
                ),
                Text(
                  p.amount.display,
                  style: AppText.bodyStrong(p.moneyBack ? t.ok : t.ink),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 20,
                  height: 20,
                  child: _busy
                      ? const CircularProgressIndicator(strokeWidth: 2)
                      : Icon(Icons.download_rounded, size: 20, color: t.mute),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
