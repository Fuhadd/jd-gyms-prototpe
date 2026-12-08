import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';

/// Shown instead of a code when the membership doesn't allow entry right now.
class PassBlocked extends StatelessWidget {
  const PassBlocked({super.key, required this.error});
  final ApiException error;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final (action, route) = switch (error.code) {
      'membership_frozen' => ('Manage your freeze', Routes.freeze),
      'membership_payment_failed' => (
        'Sort out the payment',
        Routes.paymentFailed,
      ),
      'membership_ended' => ('See your options', Routes.cancelDone),
      _ => ('Get help', Routes.support),
    };
    return AppCard(
      radius: 24,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SheetIcon(
            Icons.lock_clock_outlined,
            background: t.badTint,
            color: t.bad,
          ),
          const SizedBox(height: 14),
          Text('Pass paused', style: AppText.title(t.ink)),
          const SizedBox(height: 6),
          Semantics(
            liveRegion: true,
            child: Text(error.message, style: AppText.lead(t.mute)),
          ),
          const SizedBox(height: 18),
          PrimaryButton(action, onPressed: () => context.push(route)),
        ],
      ),
    );
  }
}
