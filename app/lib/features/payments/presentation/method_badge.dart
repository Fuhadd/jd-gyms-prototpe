import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

/// Small card-shaped badge for a payment method: VISA, DD, Pay or a card icon.
class MethodBadge extends StatelessWidget {
  const MethodBadge({
    super.key,
    required this.kind,
    this.brand,
    this.onCard = false,
  });

  final String kind;
  final String? brand;
  final bool onCard;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final Widget child = switch (kind) {
      'card' when brand != null => Text(
        brand!.toUpperCase(),
        style: AppText.smallStrong(t.ink, 9),
        maxLines: 1,
      ),
      'card' => Icon(Icons.credit_card_rounded, size: 18, color: t.ink),
      'direct_debit' => Text('DD', style: AppText.smallStrong(t.ink, 10)),
      _ => Text('Pay', style: AppText.smallStrong(t.ink, 11)),
    };
    return ExcludeSemantics(
      child: Container(
        width: 40,
        height: 28,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: onCard ? t.card : t.card2,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: t.line),
        ),
        child: FittedBox(fit: BoxFit.scaleDown, child: child),
      ),
    );
  }
}
