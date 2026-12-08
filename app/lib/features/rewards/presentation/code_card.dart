import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/device/device_actions.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';

/// "Your code" card with a Copy button, used by offers and referrals.
class CodeCard extends ConsumerWidget {
  const CodeCard({super.key, required this.code, this.label = 'Your code'});

  final String code;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    return AppCard(
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              label: '$label, ${code.split('').join(' ')}',
              excludeSemantics: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppText.smallStrong(t.mute)),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(code, style: AppText.mono(t.ink, 22)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          SmallPillButton(
            label: 'Copy',
            icon: Icons.copy_rounded,
            semanticLabel: 'Copy code',
            onTap: () async {
              await ref.read(deviceActionsProvider).copy(code);
              if (context.mounted) showToast(context, 'Code copied');
            },
          ),
        ],
      ),
    );
  }
}

/// A 44pt-tall rounded button on card2, as used for Copy.
class SmallPillButton extends StatelessWidget {
  const SmallPillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Tappable(
      onTap: onTap,
      radius: 22,
      semanticLabel: semanticLabel ?? label,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: t.card2,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: t.ink),
              const SizedBox(width: 6),
            ],
            Text(label, style: AppText.smallStrong(t.ink)),
          ],
        ),
      ),
    );
  }
}
