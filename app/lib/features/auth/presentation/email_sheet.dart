import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/auth_repository.dart';

const demoEmail = 'alex@example.com';

/// Asks for an email address and sends a sign-in link, then opens Check your email.
Future<void> showEmailSheet(
  BuildContext context,
  WidgetRef ref, {
  String? next,
}) async {
  final sent = await showAppSheet<MagicLinkSent>(
    context,
    child: const _EmailSheet(),
  );
  if (sent == null || !context.mounted) return;
  ref.read(magicLinkProvider.notifier).state = sent;
  ref.read(signInNextProvider.notifier).state = next;
  context.push(Routes.checkEmail);
}

class _EmailSheet extends ConsumerStatefulWidget {
  const _EmailSheet();

  @override
  ConsumerState<_EmailSheet> createState() => _EmailSheetState();
}

class _EmailSheetState extends ConsumerState<_EmailSheet> {
  final _email = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final email = _email.text.trim();
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      setState(
        () => _error = 'Enter your email address, like name@example.com.',
      );
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final sent = await ref.read(authRepositoryProvider).requestLink(email);
      if (mounted) Navigator.of(context).pop(sent);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.code == 'validation_error'
              ? 'Enter your email address, like name@example.com.'
              : e.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return BottomSheetScaffold(
      children: [
        const SizedBox(height: 20),
        Text('Sign in with email', style: AppText.display(26, t.ink)),
        const SizedBox(height: 6),
        Text(
          "We'll email you a link. Tap it on this phone and you're in. No password needed.",
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 18),
        AppTextField(
          label: 'Email',
          controller: _email,
          hint: 'name@example.com',
          error: _error,
          autofocus: true,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.send,
          autofillHints: const [AutofillHints.email],
          onSubmitted: (_) => _send(),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: TextLink(
            'Use the demo member, $demoEmail',
            size: 13,
            onTap: () => setState(() {
              _email.text = demoEmail;
              _error = null;
            }),
          ),
        ),
        const SizedBox(height: 10),
        PrimaryButton('Send link', loading: _busy, onPressed: _send),
      ],
    );
  }
}
