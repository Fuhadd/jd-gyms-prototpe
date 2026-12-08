import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/util/formatters.dart';
import '../../../core/util/validators.dart';
import '../../../core/widgets/widgets.dart';
import '../data/join_repository.dart';
import '../domain/join_models.dart';

const _detailFields = {'full_name', 'email', 'mobile', 'date_of_birth'};

/// Join step 4: check the price and pay. All payment methods are simulated.
class JoinPayScreen extends ConsumerStatefulWidget {
  const JoinPayScreen({super.key});

  @override
  ConsumerState<JoinPayScreen> createState() => _JoinPayScreenState();
}

class _JoinPayScreenState extends ConsumerState<JoinPayScreen> {
  PayMethod? _method;
  final _card = TextEditingController();
  final _expiry = TextEditingController();
  final _cvc = TextEditingController();
  Map<String, String> _errors = {};
  String? _declined;
  bool _busy = false;

  /// Set once joined, so clearing the draft doesn't bounce this screen to the start.
  bool _joined = false;

  @override
  void dispose() {
    _card.dispose();
    _expiry.dispose();
    _cvc.dispose();
    super.dispose();
  }

  PayMethod _wallet(BuildContext context) =>
      Theme.of(context).platform == TargetPlatform.iOS
      ? PayMethod.applePay
      : PayMethod.googlePay;

  String _walletName(PayMethod m) =>
      m == PayMethod.applePay ? 'Apple Pay' : 'Google Pay';

  Future<void> _pay(JoinDraft draft) async {
    final method = _method ?? _wallet(context);
    final price = draft.plan!.price.display;
    CardInput? card;
    if (method == PayMethod.card) {
      final errors = <String, String>{
        'card_number': ?Validators.cardNumber(_card.text),
        'expiry': ?Validators.expiry(_expiry.text),
        'cvc': ?Validators.cvc(_cvc.text),
      };
      setState(() => _errors = errors);
      if (errors.isNotEmpty) return;
      final exp = Validators.parseExpiry(_expiry.text)!;
      card = CardInput(
        number: _card.text.replaceAll(' ', ''),
        expMonth: exp.$1,
        expYear: exp.$2,
        cvc: _cvc.text.trim(),
      );
    } else {
      final name = switch (method) {
        PayMethod.directDebit => 'Direct Debit',
        _ => _walletName(method),
      };
      final ok = await confirmSheet(
        context,
        icon: Icons.lock_outline_rounded,
        title: 'Simulated $name',
        body:
            'This is a prototype, so no money moves and no bank or wallet is contacted. '
            'Confirm to pay $price.',
        confirm: 'Pay $price',
        cancel: 'Go back',
      );
      if (!ok || !mounted) return;
    }
    setState(() {
      _busy = true;
      _declined = null;
    });
    try {
      final (tokens, result) = await ref
          .read(joinRepositoryProvider)
          .join(draft, method, card: card);
      _joined = true;
      ref.read(joinResultProvider.notifier).state = result;
      ref.read(joinedNameProvider.notifier).state = draft.fullName;
      await ref.read(sessionProvider.notifier).signedIn(tokens);
      ref.read(joinDraftProvider.notifier).reset();
      if (mounted) context.go(Routes.joinDone);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      _handle(e);
    }
  }

  void _handle(ApiException e) {
    final fields = e.fieldErrors;
    if (e.code == 'payment_declined') {
      setState(() => _declined = e.message);
    } else if (e.code == 'email_in_use') {
      _emailInUse(e.message);
    } else if (fields.keys.any(_detailFields.contains)) {
      ref
          .read(joinDraftProvider.notifier)
          .update((d) => d.copyWith(fieldErrors: fields));
      showToast(context, 'Check your details.');
      context.pushReplacement(Routes.joinDetails);
    } else if (fields.isNotEmpty) {
      setState(() => _errors = fields);
    } else {
      showToast(context, e.message);
    }
  }

  Future<void> _emailInUse(String message) async {
    final signIn = await confirmSheet(
      context,
      icon: Icons.person_outline_rounded,
      title: 'Already a member',
      body: message,
      confirm: 'Sign in instead',
      cancel: 'Use another email',
    );
    if (!mounted) return;
    if (signIn) {
      context.go(Routes.welcome);
    } else {
      context.pushReplacement(Routes.joinDetails);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final draft = ref.watch(joinDraftProvider);
    final plan = draft.plan;
    if (_joined) return Scaffold(backgroundColor: t.bg);
    if (plan == null || draft.dateOfBirth == null) {
      return const RedirectTo(Routes.joinGym);
    }
    final wallet = _wallet(context);
    final method = _method ?? wallet;
    final price = plan.price.display;
    return FlowPage(
      content: [
        const Row(
          children: [
            BackCircleButton(fallback: Routes.joinDetails),
            SizedBox(width: 12),
            Expanded(child: StepProgress(step: 4, total: 4)),
          ],
        ),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text('Check and pay', style: AppText.h1(t.ink)),
        ),
        const SizedBox(height: 16),
        GroupCard(
          children: [
            ListRow(
              label: '${plan.name} · ${draft.gymTown}',
              value: plan.priceLabel,
              chevron: false,
              height: 52,
            ),
            const ListRow(
              label: 'Contract',
              value: 'None, cancel in the app',
              chevron: false,
              height: 52,
            ),
            MergeSemantics(
              child: SizedBox(
                height: 58,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Today',
                        style: AppText.bodyStrong(t.ink, 16),
                      ),
                    ),
                    Text(price, style: AppText.number(24, t.ink)),
                  ],
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
          child: Text('Pay with', style: AppText.small(t.mute)),
        ),
        for (final m in [wallet, PayMethod.card, PayMethod.directDebit]) ...[
          _MethodOption(
            method: m,
            name: switch (m) {
              PayMethod.card => 'Debit or credit card',
              PayMethod.directDebit => 'Direct Debit',
              _ => _walletName(m),
            },
            selected: method == m,
            onTap: () => setState(() {
              _method = m;
              _declined = null;
            }),
          ),
          const SizedBox(height: 8),
        ],
        if (method == PayMethod.card) ...[
          const SizedBox(height: 4),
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
                  label: 'Security code',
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
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 14, 4, 0),
          child: Text(
            'Then $price on the same date each month. By joining you agree to the '
            'membership terms.',
            style: AppText.caption(t.mute).copyWith(height: 1.5),
          ),
        ),
      ],
      bottom: [
        PrimaryButton(
          'Join now · $price',
          loading: _busy,
          onPressed: _busy ? null : () => _pay(draft),
        ),
      ],
    );
  }
}

class _MethodOption extends StatelessWidget {
  const _MethodOption({
    required this.method,
    required this.name,
    required this.selected,
    required this.onTap,
  });
  final PayMethod method;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final badge = switch (method) {
      PayMethod.applePay ||
      PayMethod.googlePay => Text('Pay', style: AppText.smallStrong(t.ink, 11)),
      PayMethod.card => Icon(Icons.credit_card_rounded, size: 18, color: t.ink),
      PayMethod.directDebit => Text(
        'DD',
        style: AppText.smallStrong(t.ink, 10),
      ),
    };
    return ChoiceCard(
      selected: selected,
      onTap: onTap,
      radius: 16,
      minHeight: 58,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      semanticLabel: name,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? t.card : t.card2,
              borderRadius: BorderRadius.circular(7),
              border: selected ? Border.all(color: t.tintLine) : null,
            ),
            child: badge,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: selected ? AppText.bodyStrong(t.ink) : AppText.body(t.ink),
            ),
          ),
          RadioDot(selected: selected),
        ],
      ),
    );
  }
}
