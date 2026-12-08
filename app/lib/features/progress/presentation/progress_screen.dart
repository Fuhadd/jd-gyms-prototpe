import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/progress_repository.dart';
import '../domain/progress_models.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final p = ref.watch(progressProvider);
    return AppPage(
      onRefresh: () async {
        ref.invalidate(progressProvider);
        await ref.read(progressProvider.future);
      },
      children: [
        ScreenHeader(
          'Your progress',
          trailing: p.valueOrNull == null
              ? null
              : Text(
                  p.valueOrNull!.value.monthName,
                  style: AppText.smallStrong(t.mute),
                ),
        ),
        const SizedBox(height: 18),
        AsyncView(
          value: p,
          onRetry: () => ref.invalidate(progressProvider),
          builder: (context, s) => _Body(s: s),
        ),
      ],
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.s});
  final ProgressSummary s;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final m = s.month;
    final up = (m.changePct ?? 0) >= 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TintCard(
          radius: 24,
          padding: const EdgeInsets.all(20),
          semanticLabel: '${s.streakWeeks} week streak. ${s.streakMessage}',
          child: Row(
            children: [
              Text('${s.streakWeeks}', style: AppText.number(84, t.ink)),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('week streak', style: AppText.cardTitle(t.ink, 18)),
                    const SizedBox(height: 4),
                    Text(s.streakMessage, style: AppText.lead(t.tintInk, 14)),
                    if (s.streakPaused) ...[
                      const SizedBox(height: 6),
                      const Pill('Paused while frozen'),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Stat(value: '${m.visits}', label: 'visits in ${m.monthLabel}'),
              const SizedBox(width: 8),
              _Stat(value: m.averageLabel ?? '–', label: 'average visit'),
              const SizedBox(width: 8),
              _Stat(
                value: m.changeLabel ?? '–',
                label: 'vs ${m.previousMonthLabel}',
                colour: m.changeLabel == null ? null : (up ? t.ok : t.warn),
              ),
            ],
          ),
        ),
        const SectionLabel('Last 5 weeks', top: 20, trailing: _FromScans()),
        _HeatMap(rows: s.heatMap),
        const SectionLabel('Recent visits', top: 20),
        if (s.recent.isEmpty)
          const EmptyState(
            icon: Icons.directions_walk_rounded,
            title: 'No visits yet',
            body: 'Scan in with your pass and your visits show here.',
          )
        else
          GroupCard(
            children: [
              for (final v in s.recent)
                ListRow(
                  label: v.dayLabel,
                  subtitle: v.detail,
                  value: v.durationLabel,
                  chevron: false,
                  height: 54,
                ),
            ],
          ),
      ],
    );
  }
}

class _FromScans extends StatelessWidget {
  const _FromScans();

  @override
  Widget build(BuildContext context) =>
      Text('From your door scans', style: AppText.caption(context.tok.mute));
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label, this.colour});
  final String value;
  final String label;
  final Color? colour;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Expanded(
      child: AppCard(
        radius: 18,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        semanticLabel: '$value $label',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(value, style: AppText.number(26, colour ?? t.ink)),
            ),
            const SizedBox(height: 6),
            Text(label, style: AppText.smallStrong(t.mute, 12)),
          ],
        ),
      ),
    );
  }
}

class _HeatMap extends StatelessWidget {
  const _HeatMap({required this.rows});
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    Color colour(String v) => switch (v) {
      'strong' => t.g,
      'medium' => t.h2,
      'light' => t.h1,
      'future' => t.card2,
      _ => t.line,
    };
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final visits = rows
        .expand((r) => r)
        .where((v) => v != 'none' && v != 'future')
        .length;
    return Semantics(
      label: 'Visits over the last 5 weeks: $visits days with a visit',
      excludeSemantics: true,
      child: AppCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          children: [
            Row(
              children: [
                const SizedBox(width: 29),
                for (final d in days)
                  Expanded(
                    child: Text(
                      d,
                      textAlign: TextAlign.center,
                      style: AppText.smallStrong(t.mute, 10),
                    ),
                  ),
              ],
            ),
            for (final (i, r) in rows.indexed)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24,
                      child: Text(
                        'W${i + 1}',
                        style: AppText.smallStrong(t.mute, 10),
                      ),
                    ),
                    for (final v in r) ...[
                      const SizedBox(width: 5),
                      Expanded(
                        child: Container(
                          height: 18,
                          decoration: BoxDecoration(
                            color: colour(
                              v,
                            ).withValues(alpha: v == 'future' ? .5 : 1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
