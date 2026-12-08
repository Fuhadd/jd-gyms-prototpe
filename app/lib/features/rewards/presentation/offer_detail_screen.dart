import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/rewards_repository.dart';
import '../domain/rewards_models.dart';
import 'code_card.dart';

class OfferDetailScreen extends ConsumerWidget {
  const OfferDetailScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = ref.watch(offerProvider(id));
    return AppPage(
      onRefresh: () async {
        ref.invalidate(offerProvider(id));
        await ref.read(offerProvider(id).future);
      },
      children: [
        const ScreenHeader('Member offer', fallback: Routes.rewards),
        const SizedBox(height: 18),
        AsyncView(
          value: o,
          onRetry: () => ref.invalidate(offerProvider(id)),
          builder: (context, d) => _Body(o: d),
        ),
      ],
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.o});
  final OfferDetail o;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final code = o.code;
    final shop = o.shopUrl;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TintCard(
          radius: 24,
          padding: EdgeInsets.zero,
          semanticLabel: '${o.headline}. ${o.subtitle}. ${o.sourceLine}',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                Positioned(
                  right: -10,
                  bottom: -30,
                  child: Text(
                    o.kind == 'code' ? '%' : '★',
                    style: AppText.number(130, t.tintLine),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(o.sourceLine, style: AppText.smallStrong(t.tintInk)),
                      const SizedBox(height: 12),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          o.headline,
                          style: AppText.number(54, t.ink),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        o.subtitle,
                        style: AppText.bodyStrong(t.tintInk, 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (code != null) ...[const SizedBox(height: 10), CodeCard(code: code)],
        const SectionLabel('Good to know', top: 20),
        AppCard(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final term in o.terms)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExcludeSemantics(
                        child: Text(
                          '•',
                          style: AppText.bodyStrong(t.gText, 14),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(term, style: AppText.bodyStrong(t.ink, 14)),
                      ),
                    ],
                  ),
                ),
              if (o.endsLabel != null) ...[
                const SizedBox(height: 6),
                Divider(height: 1, color: t.line),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Ends',
                        style: AppText.bodyStrong(t.mute, 14),
                      ),
                    ),
                    Text(o.endsLabel!, style: AppText.bodyStrong(t.ink, 14)),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (code != null)
          PrimaryButton(
            'Show code in store',
            height: 54,
            onPressed: () => _showInStore(context, code),
          )
        else
          PrimaryButton(
            'Enter the draw',
            height: 54,
            onPressed: () =>
                showNotInPrototype(context, feature: 'Prize draw entry'),
          ),
        if (shop != null) ...[
          const SizedBox(height: 10),
          SecondaryButton(
            'Shop online',
            height: 50,
            fontSize: 15,
            onPressed: () async {
              final ok = await ref
                  .read(deviceActionsProvider)
                  .openUrl(Uri.parse(shop));
              if (!ok && context.mounted) {
                showToast(context, "Couldn't open the shop");
              }
            },
          ),
        ],
      ],
    );
  }

  void _showInStore(BuildContext context, String code) {
    final t = context.tok;
    showAppSheet<void>(
      context,
      child: BottomSheetScaffold(
        children: [
          Text('Show this at the till', style: AppText.title(t.ink)),
          const SizedBox(height: 6),
          Text(o.subtitle, style: AppText.lead(t.mute, 14)),
          const SizedBox(height: 18),
          Center(child: QrBox(data: 'offer:${o.id}:$code', size: 200)),
          const SizedBox(height: 14),
          Center(child: Text(code, style: AppText.mono(t.ink, 26))),
          const SizedBox(height: 20),
          SecondaryButton('Done', onPressed: () => Navigator.of(context).pop()),
        ],
      ),
    );
  }
}
