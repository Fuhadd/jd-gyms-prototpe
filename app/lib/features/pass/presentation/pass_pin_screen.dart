import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/pass_repository.dart';
import '../domain/pass_codes.dart';
import 'pass_blocked.dart';
import 'pass_screen.dart' show BrightScreen;
import '../../../core/util/clock.dart';

class PassPinScreen extends ConsumerStatefulWidget {
  const PassPinScreen({super.key});

  @override
  ConsumerState<PassPinScreen> createState() => _PassPinScreenState();
}

class _PassPinScreenState extends ConsumerState<PassPinScreen>
    with BrightScreen {
  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final access = ref.watch(pinProvider);
    final passInfo = ref.watch(passProvider).valueOrNull?.value;
    final creds = ref.watch(sessionProvider).credentials;
    final err = access.error;
    final blocked = err is ApiException && err.status == 403 ? err : null;
    final where = passInfo == null
        ? ''
        : '${passInfo.homeGym} · ${passInfo.planName}';
    return FlowPage(
      content: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text('Entry PIN', style: AppText.display(26, t.ink)),
              ),
            ),
            const BackCircleButton(icon: Icons.close_rounded),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Type this on the keypad by the gate. Handy if your screen is cracked or the '
          "scanner won't read.",
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 34),
        if (blocked != null)
          PassBlocked(error: blocked)
        else if (creds != null)
          EverySecond(
            builder: (context) {
              final now = clockNow();
              final pin = PassCodes.pin(creds.passSecret, PassCodes.step(now));
              final left = PassCodes.secondsLeft(now);
              return _PinCard(pin: pin, secondsLeft: left, where: where);
            },
          ),
        const SizedBox(height: 14),
        const GroupCard(
          children: [
            _OkRow(),
            ListRow(
              label: 'Good for',
              value: 'One entry',
              chevron: false,
              height: 52,
            ),
          ],
        ),
      ],
      bottom: [
        PrimaryButton(
          'Back to QR code',
          icon: Icons.qr_code_2_rounded,
          onPressed: () => context.pushReplacement(Routes.pass),
        ),
      ],
    );
  }
}

class _OkRow extends StatelessWidget {
  const _OkRow();

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return MergeSemantics(
      child: SizedBox(
        height: 52,
        child: Row(
          children: [
            Expanded(child: Text('Works offline', style: AppText.body(t.ink))),
            Text('Yes', style: AppText.bodyStrong(t.ok)),
          ],
        ),
      ),
    );
  }
}

class _PinCard extends StatelessWidget {
  const _PinCard({
    required this.pin,
    required this.secondsLeft,
    required this.where,
  });
  final String pin;
  final int secondsLeft;
  final String where;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 28),
      decoration: BoxDecoration(
        color: t.tint,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: t.tintLine),
      ),
      child: Column(
        children: [
          Semantics(
            label: 'PIN ${pin.split('').join(' ')}',
            excludeSemantics: true,
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              child: Row(
                children: [
                  for (var i = 0; i < pin.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        height: 66,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: t.card,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: FittedBox(
                          child: Text(pin[i], style: AppText.number(36, t.ink)),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Semantics(
            label: 'New PIN in $secondsLeft seconds',
            excludeSemantics: true,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'New PIN in ${secondsLeft}s',
                    style: AppText.smallStrong(t.tintInk),
                  ),
                ),
                Expanded(
                  child: Text(
                    where,
                    textAlign: TextAlign.right,
                    style: AppText.smallStrong(t.tintInk),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: secondsLeft / PassCodes.stepSeconds,
              minHeight: 6,
              color: t.g,
              backgroundColor: t.tintLine,
            ),
          ),
        ],
      ),
    );
  }
}
