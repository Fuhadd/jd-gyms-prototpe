import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/router.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/auth_repository.dart';

/// Opened by the sign-in link (`jdgymsconcept://app/auth/verify?token=...`).
class VerifyLinkScreen extends ConsumerStatefulWidget {
  const VerifyLinkScreen({super.key, required this.token});
  final String? token;

  @override
  ConsumerState<VerifyLinkScreen> createState() => _VerifyLinkScreenState();
}

class _VerifyLinkScreenState extends ConsumerState<VerifyLinkScreen> {
  Object? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _verify());
  }

  Future<void> _verify() async {
    final token = widget.token;
    if (token == null || token.isEmpty) {
      setState(
        () => _error = const ApiException(
          code: 'invalid_code',
          message: "That link isn't complete. Ask for a new one.",
        ),
      );
      return;
    }
    setState(() => _error = null);
    try {
      final tokens = await ref.read(authRepositoryProvider).verifyToken(token);
      await ref.read(sessionProvider.notifier).signedIn(tokens);
      if (!mounted) return;
      final next = safeNext(ref.read(signInNextProvider));
      ref.read(signInNextProvider.notifier).state = null;
      ref.read(magicLinkProvider.notifier).state = null;
      context.go(next ?? Routes.home);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final e = _error;
    if (e == null) {
      return Scaffold(
        backgroundColor: t.bg,
        body: Center(
          child: Semantics(
            label: 'Signing you in',
            liveRegion: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(color: t.g),
                const SizedBox(height: 16),
                Text('Signing you in', style: AppText.body(t.mute)),
              ],
            ),
          ),
        ),
      );
    }
    final expired =
        e is ApiException &&
        (e.code == 'link_expired' || e.code == 'link_used');
    return FlowPage(
      content: [
        const SizedBox(height: 60),
        SheetIcon(Icons.link_off_rounded, background: t.badTint, color: t.bad),
        const SizedBox(height: 16),
        Text(
          expired ? 'That link has run out' : "Couldn't sign you in",
          style: AppText.display(30, t.ink),
        ),
        const SizedBox(height: 8),
        Text(
          e is ApiException
              ? e.message
              : 'Something went wrong. Please try again.',
          style: AppText.lead(t.mute),
        ),
      ],
      bottom: [
        PrimaryButton(
          'Get a new link',
          onPressed: () => context.go(Routes.welcome),
        ),
        if (e is ApiException && e.isOffline) ...[
          const SizedBox(height: 10),
          SecondaryButton('Try again', onPressed: _verify),
        ],
      ],
    );
  }
}
