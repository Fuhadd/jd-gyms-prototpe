import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/rewards_repository.dart';
import '../domain/rewards_models.dart';
import 'code_card.dart';

class ReferScreen extends ConsumerWidget {
  const ReferScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = ref.watch(referralsProvider);
    return AppPage(
      onRefresh: () async {
        ref.invalidate(referralsProvider);
        await ref.read(referralsProvider.future);
      },
      children: [
        const ScreenHeader('Refer a friend', fallback: Routes.profile),
        const SizedBox(height: 18),
        AsyncView(
          value: r,
          onRetry: () => ref.invalidate(referralsProvider),
          builder: (context, d) => _Body(d: d),
        ),
      ],
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.d});
  final Referrals d;

  Future<void> _share(
    BuildContext context,
    WidgetRef ref,
    String channel,
  ) async {
    final actions = ref.read(deviceActionsProvider);
    var text = d.shareText;
    var url = d.shareUrl;
    try {
      final info = await ref.read(rewardsRepositoryProvider).share(channel);
      text = info.shareText;
      url = info.shareUrl;
    } on ApiException {
      // Offline: share the saved text anyway.
    }
    if (channel == 'copy') {
      await actions.copy(url);
      if (context.mounted) showToast(context, 'Link copied');
    } else {
      await actions.share(text, subject: 'Train free for a day');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: t.g,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(d.headline, style: AppText.display(30, t.onG)),
              const SizedBox(height: 10),
              Text(d.blurb, style: AppText.bodyStrong(t.onG, 14)),
            ],
          ),
        ),
        const SizedBox(height: 10),
        CodeCard(code: d.code),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ShareTile(
                icon: Icons.chat_bubble_outline_rounded,
                label: 'Messages',
                onTap: () => _share(context, ref, 'messages'),
              ),
              const SizedBox(width: 8),
              _ShareTile(
                icon: Icons.forum_outlined,
                label: 'WhatsApp',
                onTap: () => _share(context, ref, 'whatsapp'),
              ),
              const SizedBox(width: 8),
              _ShareTile(
                icon: Icons.link_rounded,
                label: 'Copy link',
                onTap: () => _share(context, ref, 'copy'),
              ),
            ],
          ),
        ),
        SectionLabel(
          'Your friends',
          top: 20,
          trailing: Text(
            '${d.earned.display.replaceAll('.00', '')} earned',
            style: AppText.smallStrong(t.ok),
          ),
        ),
        if (d.friends.isEmpty)
          const EmptyState(
            icon: Icons.group_outlined,
            title: 'No friends yet',
            body: 'Share your code. When a friend joins, you get JD Cash.',
          )
        else
          GroupCard(children: [for (final f in d.friends) _FriendRow(f: f)]),
      ],
    );
  }
}

class _ShareTile extends StatelessWidget {
  const _ShareTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Expanded(
      child: AppCard(
        radius: 18,
        onTap: onTap,
        semanticLabel: 'Share by $label',
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: t.ink),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppText.smallStrong(t.ink, 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _FriendRow extends StatelessWidget with FullWidthRow {
  const _FriendRow({required this.f});
  final Friend f;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final joined = f.status == 'joined';
    final reward = f.reward.display.replaceAll('.00', '');
    return Semantics(
      label: '${f.name}, ${f.detail}, ${joined ? reward : 'pending'}',
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: joined ? t.tint : t.card2,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  f.initials,
                  style: AppText.smallStrong(joined ? t.tintInk : t.mute),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(f.name, style: AppText.bodyStrong(t.ink)),
                    Text(f.detail, style: AppText.caption(t.mute)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                joined ? reward : 'Pending',
                style: joined
                    ? AppText.smallStrong(t.ok, 14)
                    : AppText.smallStrong(t.warn, 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
