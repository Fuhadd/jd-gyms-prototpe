import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/membership_repository.dart';
import '../domain/membership_models.dart';

class CancelDoneScreen extends ConsumerStatefulWidget {
  const CancelDoneScreen({super.key});

  @override
  ConsumerState<CancelDoneScreen> createState() => _CancelDoneScreenState();
}

class _CancelDoneScreenState extends ConsumerState<CancelDoneScreen> {
  bool _busy = false;

  Future<void> _rejoin(MembershipInfo ms) async {
    final ended = ms.status == 'ended';
    if (ended) {
      final ok = await confirmSheet(
        context,
        icon: Icons.lock_outline_rounded,
        title: 'Rejoin ${ms.plan.name}?',
        body:
            'Simulated: your membership starts again today and ${ms.price.display} is taken from your saved payment method. No real money moves.',
        confirm: 'Rejoin',
        cancel: 'Not now',
      );
      if (!ok || !mounted) return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(membershipRepositoryProvider).rejoin();
      if (!mounted) return;
      showToast(context, "Welcome back. You're still a member.");
      context.go(Routes.profile);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final m = ref.watch(membershipProvider);
    final ms = m.valueOrNull?.value;
    final c = ms?.cancellation;
    if (ms != null && c == null && !m.isLoading) {
      return const RedirectTo(Routes.profile);
    }
    if (ms == null || c == null) {
      return FlowPage(
        content: [
          if (m.hasError)
            ErrorState(
              error: m.error!,
              onRetry: () => ref.invalidate(membershipProvider),
            )
          else
            const SkeletonList(),
        ],
      );
    }
    final ended = ms.status == 'ended';
    return FlowPage(
      content: [
        if (m.valueOrNull!.fromCache) const OfflineBanner(),
        const SizedBox(height: 50),
        Center(
          child: Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: t.card,
              shape: BoxShape.circle,
              border: Border.all(color: t.line),
            ),
            child: Icon(Icons.event_available_rounded, size: 36, color: t.ink),
          ),
        ),
        const SizedBox(height: 26),
        Semantics(
          header: true,
          child: Text(
            ended
                ? 'Your membership\nended ${c.endsLabel}'
                : 'Your membership\nends ${c.endsLabel}',
            textAlign: TextAlign.center,
            style: AppText.display(32, t.ink),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Confirmation sent to ${ms.email}',
          textAlign: TextAlign.center,
          style: AppText.lead(t.mute),
        ),
        const SectionLabel('What happens now', top: 28),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(
            children: [
              _Check('Your pass works until ${c.endsLabel}'),
              Divider(height: 1, color: t.line),
              const _Check('No more payments after that'),
              Divider(height: 1, color: t.line),
              _Check(
                'Your data stays until you delete it',
                link: 'Delete it',
                onLink: () => context.push(Routes.deleteAccount),
              ),
            ],
          ),
        ),
      ],
      bottom: [
        TintCard(
          radius: 20,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Text(
            ms.price.pence == null
                ? 'Changed your mind? Rejoin with one tap and keep your price.'
                : 'Changed your mind? Rejoin with one tap and keep your ${ms.price.display} price.',
            textAlign: TextAlign.center,
            style: AppText.small(t.tintInk),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: PrimaryButton(
                'Rejoin',
                fontSize: 15,
                loading: _busy,
                onPressed: _busy ? null : () => _rejoin(ms),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SecondaryButton(
                'Done',
                fontSize: 15,
                onPressed: () => context.go(Routes.home),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Check extends StatelessWidget {
  const _Check(this.text, {this.link, this.onLink});
  final String text;
  final String? link;
  final VoidCallback? onLink;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 58),
      child: Row(
        children: [
          ExcludeSemantics(
            child: Text('✓', style: AppText.bodyStrong(t.gText)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: AppText.bodyStrong(t.ink, 14))),
          if (link != null) TextLink(link!, size: 13, onTap: onLink!),
        ],
      ),
    );
  }
}
