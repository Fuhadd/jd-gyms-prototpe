import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../profile/data/member_repository.dart';
import '../data/support_repository.dart';
import '../domain/support_models.dart';

const _categoryIcons = {
  'Getting in': Icons.qr_code_2_rounded,
  'Payments': Icons.credit_card_rounded,
  'Classes': Icons.event_rounded,
  'Freeze & cancel': Icons.ac_unit_rounded,
  'Your data': Icons.lock_outline_rounded,
  'App problems': Icons.phone_iphone_rounded,
};

class HelpScreen extends ConsumerStatefulWidget {
  const HelpScreen({super.key});

  @override
  ConsumerState<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends ConsumerState<HelpScreen> {
  String _q = '';
  String? _category;

  List<Article> _filter(List<Article> all) {
    final q = _q.trim().toLowerCase();
    return [
      for (final a in all)
        if ((_category == null || a.category == _category) &&
            (q.isEmpty ||
                a.title.toLowerCase().contains(q) ||
                a.body.toLowerCase().contains(q)))
          a,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final articles = ref.watch(articlesProvider);
    final gymId = ref.watch(memberProvider).valueOrNull?.value.homeGym.id;
    return AppPage(
      onRefresh: () async {
        ref.invalidate(articlesProvider);
        await ref.read(articlesProvider.future);
      },
      children: [
        const ScreenHeader('Help', fallback: Routes.profile),
        const SizedBox(height: 16),
        SearchField(
          hint: 'Search help',
          onChanged: (v) => setState(() => _q = v),
        ),
        const SizedBox(height: 14),
        AsyncView(
          value: articles,
          onRetry: () => ref.invalidate(articlesProvider),
          builder: (context, all) {
            final cats = <String>{
              for (final c in _categoryIcons.keys)
                if (all.any((a) => a.category == c)) c,
              for (final a in all)
                if (!_categoryIcons.containsKey(a.category)) a.category,
            }.toList();
            final searching = _q.trim().isNotEmpty || _category != null;
            final list = searching
                ? _filter(all)
                : all.where((a) => a.top).toList();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _CategoryGrid(
                  categories: cats,
                  selected: _category,
                  onTap: (c) =>
                      setState(() => _category = _category == c ? null : c),
                ),
                SectionLabel(
                  searching ? (_category ?? 'Results') : 'Top questions',
                  top: 20,
                  trailing: _category == null
                      ? null
                      : TextLink(
                          'Show all',
                          size: 13,
                          onTap: () => setState(() => _category = null),
                        ),
                ),
                if (list.isEmpty)
                  EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No answers for that',
                    body: 'Try other words, or ask us in the chat.',
                    action: 'Chat with us',
                    onAction: () => context.push(Routes.support),
                  )
                else
                  GroupCard(
                    children: [for (final a in list) _ArticleRow(a: a)],
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          'Chat with us · about 3 min',
          icon: Icons.chat_bubble_outline_rounded,
          onPressed: () => context.push(Routes.support),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                'Contact your gym',
                fontSize: 14,
                height: 50,
                onPressed: () =>
                    context.push(Routes.contactGym(gymId ?? 'wigan')),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SecondaryButton(
                'Send app feedback',
                fontSize: 14,
                height: 50,
                onPressed: () => context.push(Routes.feedback),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            'Unofficial concept, not affiliated with JD Gyms',
            style: AppText.caption(t.mute),
          ),
        ),
      ],
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({
    required this.categories,
    required this.selected,
    required this.onTap,
  });
  final List<String> categories;
  final String? selected;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final rows = <List<String>>[
      for (var i = 0; i < categories.length; i += 2)
        categories.sublist(i, (i + 2).clamp(0, categories.length)),
    ];
    Widget tile(String c) {
      final on = selected == c;
      return ChoiceCard(
        selected: on,
        onTap: () => onTap(c),
        radius: 16,
        minHeight: 52,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        semanticLabel: c,
        child: Row(
          children: [
            Icon(
              _categoryIcons[c] ?? Icons.help_outline_rounded,
              size: 20,
              color: t.gText,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(c, style: AppText.bodyStrong(t.ink, 14))),
          ],
        ),
      );
    }

    return Column(
      children: [
        for (final (i, r) in rows.indexed) ...[
          if (i > 0) const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tile(r[0])),
                const SizedBox(width: 8),
                Expanded(
                  child: r.length > 1 ? tile(r[1]) : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _ArticleRow extends StatelessWidget {
  const _ArticleRow({required this.a});
  final Article a;

  @override
  Widget build(BuildContext context) {
    return ListRow(
      label: a.title,
      height: 52,
      onTap: () => showAppSheet<void>(context, child: _ArticleSheet(a: a)),
    );
  }
}

class _ArticleSheet extends StatelessWidget {
  const _ArticleSheet({required this.a});
  final Article a;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return BottomSheetScaffold(
      children: [
        Text(a.category, style: AppText.smallStrong(t.gText)),
        const SizedBox(height: 6),
        Semantics(
          header: true,
          child: Text(a.title, style: AppText.title(t.ink)),
        ),
        const SizedBox(height: 12),
        Text(a.body, style: AppText.lead(t.ink)),
        const SizedBox(height: 20),
        Text('Still stuck?', style: AppText.smallStrong(t.mute)),
        const SizedBox(height: 8),
        SecondaryButton(
          'Chat with us',
          onPressed: () {
            Navigator.of(context).pop();
            context.push(Routes.support);
          },
        ),
      ],
    );
  }
}
