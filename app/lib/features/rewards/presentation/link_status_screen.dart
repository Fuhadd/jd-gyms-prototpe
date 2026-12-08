import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/util/validators.dart';
import '../../../core/widgets/widgets.dart';
import '../../profile/data/member_repository.dart';
import '../data/rewards_repository.dart';
import '../domain/rewards_models.dart';

class LinkStatusScreen extends ConsumerWidget {
  const LinkStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = ref.watch(rewardsProvider);
    return AppPage(
      onRefresh: () async {
        ref.invalidate(rewardsProvider);
        await ref.read(rewardsProvider.future);
      },
      children: [
        const ScreenHeader('JD Status', fallback: Routes.rewards),
        const SizedBox(height: 18),
        AsyncView(
          value: r,
          onRetry: () => ref.invalidate(rewardsProvider),
          builder: (context, d) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _TierCard(tier: d.tier),
              const SectionLabel('How JD Cash works', top: 20),
              const GroupCard(
                children: [
                  _Step(1, 'Train at the gym and hit your goals'),
                  _Step(2, 'Earn up to 10% back as JD Cash'),
                  _Step(3, 'Spend it at JD and 100+ brands'),
                ],
              ),
              const SectionLabel('Linked account', top: 20),
              if (d.link.linked) _Linked(link: d.link) else const _LinkForm(),
            ],
          ),
        ),
      ],
    );
  }
}

class _TierCard extends StatelessWidget {
  const _TierCard({required this.tier});
  final Tier tier;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final c = colorFromHex(tier.colour) ?? t.amber;
    return AppCard(
      radius: 24,
      padding: EdgeInsets.zero,
      semanticLabel: 'Your tier ${tier.name}. ${tier.progressLabel}',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned(
              right: -30,
              top: -30,
              child: ExcludeSemantics(
                child: Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    color: c.withValues(alpha: .18),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: c,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('Your tier', style: AppText.smallStrong(t.mute)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(tier.name, style: AppText.number(44, t.ink)),
                  const SizedBox(height: 8),
                  Text(
                    'Gym visits count towards your tier',
                    style: AppText.lead(t.mute, 14),
                  ),
                  const SizedBox(height: 14),
                  ProgressBar(value: tier.progress, height: 8, color: c),
                  const SizedBox(height: 6),
                  Text(tier.progressLabel, style: AppText.caption(t.mute)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget with FullWidthRow {
  const _Step(this.n, this.text);
  final int n;
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      label: 'Step $n. $text',
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 58),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.tint,
                  shape: BoxShape.circle,
                ),
                child: Text('$n', style: AppText.smallStrong(t.tintInk)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(text, style: AppText.bodyStrong(t.ink, 14))),
            ],
          ),
        ),
      ),
    );
  }
}

class _Linked extends ConsumerStatefulWidget {
  const _Linked({required this.link});
  final LinkedAccount link;

  @override
  ConsumerState<_Linked> createState() => _LinkedState();
}

class _LinkedState extends ConsumerState<_Linked> {
  bool _busy = false;

  Future<void> _unlink() async {
    final ok = await confirmSheet(
      context,
      title: 'Unlink JD Status?',
      body:
          'Gym visits will stop counting towards your tier until you link again.',
      confirm: 'Unlink',
      destructive: true,
      icon: Icons.link_off_rounded,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(rewardsRepositoryProvider).unlink();
      if (mounted) showToast(context, 'JD Status unlinked');
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
      child: Row(
        children: [
          IconTile(
            Icons.link_rounded,
            background: t.tint,
            color: t.gText,
            radius: 18,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.link.email ?? '',
                  style: AppText.bodyStrong(t.ink),
                  overflow: TextOverflow.ellipsis,
                ),
                if (widget.link.detail != null)
                  Text(widget.link.detail!, style: AppText.caption(t.mute)),
              ],
            ),
          ),
          TextButton(
            onPressed: _busy ? null : _unlink,
            style: TextButton.styleFrom(
              minimumSize: const Size(44, 44),
              foregroundColor: t.bad,
            ),
            child: Text('Unlink', style: AppText.smallStrong(t.bad)),
          ),
        ],
      ),
    );
  }
}

class _LinkForm extends ConsumerStatefulWidget {
  const _LinkForm();

  @override
  ConsumerState<_LinkForm> createState() => _LinkFormState();
}

class _LinkFormState extends ConsumerState<_LinkForm> {
  final _email = TextEditingController();
  String? _error;
  bool _busy = false;
  bool _filled = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _link() async {
    final err = Validators.email(_email.text);
    setState(() => _error = err);
    if (err != null) return;
    setState(() => _busy = true);
    try {
      await ref.read(rewardsRepositoryProvider).link(_email.text);
      if (mounted) showToast(context, 'JD Status linked');
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final email = ref.watch(memberProvider).valueOrNull?.value.email;
    if (!_filled && email != null) {
      _filled = true;
      _email.text = email;
    }
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Not linked', style: AppText.bodyStrong(t.ink)),
          const SizedBox(height: 4),
          Text(
            'Link your JD Status account so gym visits count towards your tier. '
            'This is simulated in the concept.',
            style: AppText.small(t.mute),
          ),
          const SizedBox(height: 14),
          AppTextField(
            label: 'JD Status email',
            controller: _email,
            error: _error,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            onSubmitted: (_) => _link(),
          ),
          const SizedBox(height: 12),
          PrimaryButton('Link account', loading: _busy, onPressed: _link),
        ],
      ),
    );
  }
}
