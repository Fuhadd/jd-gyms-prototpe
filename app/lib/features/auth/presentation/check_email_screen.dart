import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/biometrics.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/auth_repository.dart';
import 'unlock.dart';

/// C02 Check your email.
class CheckEmailScreen extends ConsumerStatefulWidget {
  const CheckEmailScreen({super.key});

  @override
  ConsumerState<CheckEmailScreen> createState() => _CheckEmailScreenState();
}

class _CheckEmailScreenState extends ConsumerState<CheckEmailScreen> {
  Timer? _timer;
  int _wait = 0;
  bool _resending = false;

  @override
  void initState() {
    super.initState();
    _startCountdown(ref.read(magicLinkProvider)?.resendAfterS ?? 30);
  }

  void _startCountdown(int seconds) {
    _timer?.cancel();
    setState(() => _wait = seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _wait = _wait > 0 ? _wait - 1 : 0);
      if (_wait == 0) t.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _resend(MagicLinkSent sent) async {
    setState(() => _resending = true);
    try {
      final again = await ref
          .read(authRepositoryProvider)
          .requestLink(sent.email);
      ref.read(magicLinkProvider.notifier).state = again;
      if (mounted) showToast(context, 'New link sent to ${sent.email}.');
      _startCountdown(again.resendAfterS);
    } on ApiException catch (e) {
      if (!mounted) return;
      final retry = e.details['retry_after_s'];
      if (retry is int) _startCountdown(retry);
      showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _resending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final sent = ref.watch(magicLinkProvider);
    final locked = ref.watch(sessionProvider).status == AuthStatus.locked;
    final bio = ref.watch(biometricLabelProvider).valueOrNull ?? 'Face ID';
    if (sent == null) {
      return const FlowPage(
        content: [
          Align(
            alignment: Alignment.centerLeft,
            child: BackCircleButton(fallback: Routes.welcome),
          ),
          SizedBox(height: 40),
          EmptyState(
            title: 'No link requested',
            body: 'Go back and enter your email to get a sign-in link.',
            icon: Icons.mail_outline_rounded,
          ),
        ],
      );
    }
    final minutes = (sent.expiresInS / 60).round();
    final mm = _wait ~/ 60, ss = (_wait % 60).toString().padLeft(2, '0');
    return FlowPage(
      content: [
        const Align(
          alignment: Alignment.centerLeft,
          child: BackCircleButton(fallback: Routes.welcome),
        ),
        const SizedBox(height: 40),
        const Center(child: ExcludeSemantics(child: _MailIllustration())),
        const SizedBox(height: 32),
        Semantics(
          header: true,
          child: Text(
            'Check your email',
            textAlign: TextAlign.center,
            style: AppText.display(32, t.ink),
          ),
        ),
        const SizedBox(height: 12),
        Text.rich(
          TextSpan(
            style: AppText.lead(t.mute, 16),
            children: [
              const TextSpan(text: 'We sent a sign-in link to\n'),
              TextSpan(text: sent.email, style: AppText.bodyStrong(t.ink, 16)),
              const TextSpan(text: ". Tap it on this phone and you're in."),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 28),
        GroupCard(
          children: [
            _Row('Link works for', '$minutes minutes', strong: true),
            const _Row('Not there?', 'Check spam or junk'),
          ],
        ),
      ],
      bottom: [
        PrimaryButton(
          'Open mail app',
          onPressed: () => _openInbox(context, ref, sent),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                _wait > 0 ? 'Resend in $mm:$ss' : 'Resend link',
                height: 50,
                fontSize: 14,
                loading: _resending,
                onPressed: _wait > 0 ? null : () => _resend(sent),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: locked
                  ? SecondaryButton(
                      'Use $bio instead',
                      height: 50,
                      fontSize: 14,
                      onPressed: () => unlockWithBiometrics(context, ref),
                    )
                  : SecondaryButton(
                      'Different email',
                      height: 50,
                      fontSize: 14,
                      onPressed: () => goBack(context, Routes.welcome),
                    ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.strong = false});
  final String label;
  final String value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return MergeSemantics(
      child: SizedBox(
        height: 52,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(child: Text(label, style: AppText.body(t.ink))),
              Text(value, style: AppText.bodyStrong(strong ? t.ink : t.mute)),
            ],
          ),
        ),
      ),
    );
  }
}

class _MailIllustration extends StatelessWidget {
  const _MailIllustration();

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return SizedBox(
      width: 132,
      height: 132,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(color: t.tint, shape: BoxShape.circle),
          ),
          Center(
            child: Container(
              width: 84,
              height: 62,
              decoration: BoxDecoration(
                color: t.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: t.tintLine),
              ),
              child: Icon(
                Icons.mail_outline_rounded,
                size: 40,
                color: t.tintInk,
              ),
            ),
          ),
          Positioned(
            right: 6,
            top: 8,
            child: Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: t.g, shape: BoxShape.circle),
              child: Text('1', style: AppText.smallStrong(t.onG, 14)),
            ),
          ),
        ],
      ),
    );
  }
}

/// No real email is sent in the prototype. With a dev API the app shows the message it
/// would have sent, so the link can be tapped.
Future<void> _openInbox(
  BuildContext context,
  WidgetRef ref,
  MagicLinkSent sent,
) async {
  final token = sent.devToken;
  if (token == null) {
    await showNotInPrototype(context, feature: 'Opening your mail app');
    return;
  }
  final t = context.tok;
  final tapped = await showAppSheet<bool>(
    context,
    child: Builder(
      builder: (context) => BottomSheetScaffold(
        children: [
          const SizedBox(height: 16),
          Pill(
            'Simulated email, nothing was sent',
            background: t.card2,
            color: t.mute,
          ),
          const SizedBox(height: 14),
          Text('From JD Gyms Concept', style: AppText.small(t.mute)),
          const SizedBox(height: 4),
          Text('Your sign-in link', style: AppText.display(24, t.ink)),
          const SizedBox(height: 12),
          Text(
            'Hi, tap the button to sign in on this phone. The link works once, for '
            '${(sent.expiresInS / 60).round()} minutes.',
            style: AppText.lead(t.ink),
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            'Sign in to JD Gyms Concept',
            onPressed: () => Navigator.of(context).pop(true),
          ),
          if (sent.devCode != null) ...[
            const SizedBox(height: 12),
            Text(
              'Or enter this code: ${sent.devCode}',
              textAlign: TextAlign.center,
              style: AppText.small(t.mute),
            ),
          ],
        ],
      ),
    ),
  );
  if (tapped == true && context.mounted) {
    context.go(
      Uri(
        path: Routes.verifyLink,
        queryParameters: {'token': token},
      ).toString(),
    );
  }
}
