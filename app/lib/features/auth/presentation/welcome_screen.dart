import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/config/env.dart';
import '../../../core/device/biometrics.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import 'email_sheet.dart';
import 'unlock.dart';

/// C01 Welcome.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key, this.next});
  final String? next;

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  bool _prompted = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _prompted) return;
      if (ref.read(sessionProvider).status == AuthStatus.locked) {
        _prompted = true;
        _unlock();
      }
    });
  }

  Future<void> _unlock() async {
    if (_busy) return;
    setState(() => _busy = true);
    await unlockWithBiometrics(context, ref);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final locked = ref.watch(sessionProvider).status == AuthStatus.locked;
    final bio = ref.watch(biometricLabelProvider).valueOrNull ?? 'Face ID';
    return FlowPage(
      content: [
        const Align(alignment: Alignment.centerLeft, child: Wordmark()),
        const SizedBox(height: 30),
        const ExcludeSemantics(child: _Collage()),
      ],
      bottom: [
        Semantics(
          header: true,
          child: Text(
            'Your gym,\nwithout the faff.',
            style: AppText.display(44, t.ink).copyWith(height: 1.02),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Get in, book classes and manage your membership in one place.',
          style: AppText.lead(t.mute, 16).copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 24),
        if (locked) ...[
          PrimaryButton(
            'Continue with $bio',
            icon: Icons.face_retouching_natural_rounded,
            loading: _busy,
            onPressed: _unlock,
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            'Email me a sign-in link',
            onPressed: () => showEmailSheet(context, ref, next: widget.next),
          ),
        ] else
          PrimaryButton(
            'Email me a sign-in link',
            icon: Icons.mail_outline_rounded,
            onPressed: () => showEmailSheet(context, ref, next: widget.next),
          ),
        const SizedBox(height: 6),
        Center(
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('New to JD Gyms? ', style: AppText.lead(t.mute, 13)),
              TextLink(
                'Join from £34.99',
                size: 13,
                onTap: () => context.push(Routes.joinGym),
              ),
            ],
          ),
        ),
        Center(
          child: Text(
            Env.unofficialLabel,
            textAlign: TextAlign.center,
            style: AppText.caption(t.mute),
          ),
        ),
      ],
    );
  }
}

/// The three tilted cards at the top of the welcome screen.
class _Collage extends StatelessWidget {
  const _Collage();

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    // Decorative: keep its text at the design size so the cards never overflow.
    return MediaQuery.withNoTextScaling(
      child: DefaultTextStyle.merge(
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.clip,
        child: _cards(t),
      ),
    );
  }

  Widget _cards(AppTokens t) {
    return SizedBox(
      height: 330,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 34,
            top: 0,
            height: 178,
            child: Transform.rotate(
              angle: -3 * math.pi / 180,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: t.g,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Entry pass',
                            style: AppText.smallStrong(t.onG),
                          ),
                        ),
                        Text('Works offline', style: AppText.small(t.onG, 12)),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Wigan', style: AppText.display(30, t.onG)),
                              const SizedBox(height: 4),
                              Text(
                                'PLUS+ · 100+ gyms',
                                style: AppText.small(t.onG),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 64,
                          height: 64,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: t.qr,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: QrImageView(
                            data: 'JD GYMS CONCEPT',
                            padding: EdgeInsets.zero,
                            eyeStyle: QrEyeStyle(
                              eyeShape: QrEyeShape.square,
                              color: t.onG,
                            ),
                            dataModuleStyle: QrDataModuleStyle(
                              dataModuleShape: QrDataModuleShape.square,
                              color: t.onG,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 150,
            width: 176,
            height: 122,
            child: Transform.rotate(
              angle: 3 * math.pi / 180,
              child: AppCard(
                radius: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Live gym', style: AppText.small(t.mute)),
                    const SizedBox(height: 10),
                    Text('38', style: AppText.number(38, t.ink)),
                    const SizedBox(height: 6),
                    Text('Quiet now', style: AppText.small(t.ok)),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 10,
            top: 200,
            width: 168,
            height: 116,
            child: Transform.rotate(
              angle: -1.5 * math.pi / 180,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: t.tint,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Booked', style: AppText.small(t.tintInk)),
                    const SizedBox(height: 8),
                    Text('Bodypump', style: AppText.cardTitle(t.ink, 20)),
                    const SizedBox(height: 2),
                    Text('Today 19:15', style: AppText.caption(t.tintInk, 13)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
