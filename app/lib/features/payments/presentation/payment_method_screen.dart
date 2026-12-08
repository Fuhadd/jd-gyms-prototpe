import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/util/formatters.dart';
import '../../../core/util/validators.dart';
import '../../../core/widgets/widgets.dart';
import '../data/payments_repository.dart';
import '../domain/payment_models.dart';
import 'method_badge.dart';

class PaymentMethodScreen extends ConsumerWidget {
  const PaymentMethodScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = ref.watch(paymentMethodProvider);
    final data = m.valueOrNull;
    if (data == null) {
      return FlowPage(
        content: [
          const ScreenHeader('Payment method', fallback: Routes.payments),
          const SizedBox(height: 18),
          if (m.hasError)
            ErrorState(
              error: m.error!,
              onRetry: () => ref.invalidate(paymentMethodProvider),
            )
          else
            const SkeletonList(header: false, cards: 4, cardHeight: 58),
        ],
      );
    }
    return _Form(current: data.value, offline: data.fromCache);
  }
}

class _Option {
  const _Option(this.kind, this.name, this.detail);
  final String kind;
  final String name;
  final String detail;
}

class _Form extends ConsumerStatefulWidget {
  const _Form({required this.current, required this.offline});
  final PaymentMethodInfo current;
  final bool offline;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  /// `current`, a wallet or direct debit kind, or `new_card`.
  String _picked = 'current';
  final _card = TextEditingController();
  final _expiry = TextEditingController();
  final _cvc = TextEditingController();
  Map<String, String> _errors = {};
  String? _declined;
  bool _busy = false;

  @override
  void dispose() {
    _card.dispose();
    _expiry.dispose();
    _cvc.dispose();
    super.dispose();
  }

  List<_Option> _others(BuildContext context) {
    final ios = Theme.of(context).platform == TargetPlatform.iOS;
    return [
      if (ios)
        const _Option('apple_pay', 'Apple Pay', 'Confirm with Face ID')
      else
        const _Option('google_pay', 'Google Pay', 'Confirm on this phone'),
      const _Option('direct_debit', 'Direct Debit', 'From your bank account'),
    ].where((o) => o.kind != widget.current.kind).toList();
  }

  Future<void> _save() async {
    if (_picked == 'current') {
      goBack(context, Routes.payments);
      return;
    }
    NewCard? card;
    String kind = _picked;
    if (_picked == 'new_card') {
      kind = 'card';
      final errors = <String, String>{
        'card_number': ?Validators.cardNumber(_card.text),
        'expiry': ?Validators.expiry(_expiry.text),
        'cvc': ?Validators.cvc(_cvc.text),
      };
      setState(() => _errors = errors);
      if (errors.isNotEmpty) return;
      final exp = Validators.parseExpiry(_expiry.text)!;
      card = NewCard(
        number: _card.text.replaceAll(' ', ''),
        expMonth: exp.$1,
        expYear: exp.$2,
        cvc: _cvc.text.trim(),
      );
    } else {
      final name = _others(context).firstWhere((o) => o.kind == kind).name;
      final ok = await confirmSheet(
        context,
        icon: Icons.lock_outline_rounded,
        title: 'Simulated $name',
        body:
            'This is a prototype, so no bank or wallet is contacted. Confirm to pay with $name from now on.',
        confirm: 'Use $name',
        cancel: 'Go back',
      );
      if (!ok || !mounted) return;
    }
    setState(() {
      _busy = true;
      _declined = null;
    });
    try {
      final m = await ref
          .read(paymentsRepositoryProvider)
          .setMethod(kind, card: card);
      if (!mounted) return;
      showToast(context, 'You now pay with ${m.label}');
      goBack(context, Routes.payments);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.code == 'payment_declined' || e.status == 402) {
        setState(() => _declined = e.message);
      } else if (e.fieldErrors.isNotEmpty) {
        final fe = Map<String, String>.from(e.fieldErrors);
        for (final k in ['exp_month', 'exp_year']) {
          final v = fe.remove(k);
          if (v != null) fe['expiry'] = v;
        }
        setState(() => _errors = fe);
      } else {
        showToast(context, e.message);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final c = widget.current;
    return FlowPage(
      content: [
        const ScreenHeader('Payment method', fallback: Routes.payments),
        if (widget.offline) ...[
          const SizedBox(height: 12),
          const OfflineBanner(),
        ],
        const SectionLabel('Pay with', top: 20),
        _OptionCard(
          badge: MethodBadge(
            kind: c.kind,
            brand: c.brand,
            onCard: _picked == 'current',
          ),
          name: c.label,
          detail: c.expiryLabel == null
              ? 'Current'
              : 'Expires ${c.expiryLabel} · current',
          selected: _picked == 'current',
          onTap: () => setState(() => _picked = 'current'),
        ),
        for (final o in _others(context)) ...[
          const SizedBox(height: 8),
          _OptionCard(
            badge: MethodBadge(kind: o.kind, onCard: _picked == o.kind),
            name: o.name,
            detail: o.detail,
            selected: _picked == o.kind,
            onTap: () => setState(() => _picked = o.kind),
          ),
        ],
        const SizedBox(height: 8),
        _OptionCard(
          badge: MethodBadge(kind: 'card', onCard: _picked == 'new_card'),
          name: 'New card',
          selected: _picked == 'new_card',
          onTap: () => setState(() => _picked = 'new_card'),
        ),
        if (_picked == 'new_card') ...[
          const SizedBox(height: 10),
          AppTextField(
            label: 'Card number',
            controller: _card,
            hint: '4242 4242 4242 4242',
            error: _errors['card_number'],
            keyboardType: TextInputType.number,
            inputFormatters: [cardFormatter()],
            autofillHints: const [AutofillHints.creditCardNumber],
            onChanged: (_) => setState(() => _errors.remove('card_number')),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppTextField(
                  label: 'Expiry',
                  controller: _expiry,
                  hint: 'MM / YY',
                  error: _errors['expiry'],
                  keyboardType: TextInputType.number,
                  inputFormatters: [expiryFormatter()],
                  onChanged: (_) => setState(() => _errors.remove('expiry')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppTextField(
                  label: 'CVC',
                  controller: _cvc,
                  hint: '123',
                  error: _errors['cvc'],
                  keyboardType: TextInputType.number,
                  onChanged: (_) => setState(() => _errors.remove('cvc')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Simulated. Use a test number like 4242 4242 4242 4242. '
            'A card ending 0002 is declined.',
            style: AppText.caption(t.mute),
          ),
        ],
        if (_declined != null) ...[
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: AppCard(
              color: t.badTint,
              borderWidth: 0,
              radius: 16,
              child: Row(
                children: [
                  Icon(Icons.error_outline_rounded, color: t.bad),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(_declined!, style: AppText.body(t.bad, 14)),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        Row(
          children: [
            Icon(Icons.lock_outline_rounded, size: 16, color: t.mute),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Card details go straight to the payment provider. We never email for them.',
                style: AppText.caption(t.mute),
              ),
            ),
          ],
        ),
      ],
      bottom: [
        PrimaryButton(
          'Save payment method',
          loading: _busy,
          onPressed: _busy ? null : _save,
        ),
      ],
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.badge,
    required this.name,
    required this.selected,
    required this.onTap,
    this.detail,
  });
  final Widget badge;
  final String name;
  final String? detail;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return ChoiceCard(
      selected: selected,
      onTap: onTap,
      radius: 18,
      minHeight: 58,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      semanticLabel: [name, ?detail].join(', '),
      child: Row(
        children: [
          badge,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppText.bodyStrong(t.ink)),
                if (detail != null)
                  Text(detail!, style: AppText.caption(t.mute)),
              ],
            ),
          ),
          RadioDot(selected: selected),
        ],
      ),
    );
  }
}
