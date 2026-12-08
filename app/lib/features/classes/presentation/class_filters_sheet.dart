import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/classes_repository.dart';
import '../domain/class_query.dart';

Future<void> showClassFilters(BuildContext context, WidgetRef ref) =>
    showAppSheet<void>(context, child: const _FiltersSheet());

class _FiltersSheet extends ConsumerStatefulWidget {
  const _FiltersSheet();

  @override
  ConsumerState<_FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends ConsumerState<_FiltersSheet> {
  late ClassQuery _q = ref.read(classQueryProvider);

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final preview = ref.watch(classesProvider(_q));
    final count = preview.valueOrNull?.value.classes.length;
    return BottomSheetScaffold(
      scrollable: true,
      children: [
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  'Filter classes',
                  style: AppText.display(22, t.ink),
                ),
              ),
            ),
            TextLink('Reset', onTap: () => setState(() => _q = _q.cleared())),
          ],
        ),
        const SectionLabel('Type', top: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final type in classTypes)
              AppChip(
                type,
                solid: true,
                selected: _q.types.contains(type),
                onTap: () => setState(() {
                  final s = {..._q.types};
                  s.contains(type) ? s.remove(type) : s.add(type);
                  _q = _q.copyWith(types: s);
                }),
              ),
          ],
        ),
        const SectionLabel('Time of day', top: 18),
        SegmentedChoice<String?>(
          options: [...timesOfDay.keys],
          value: _q.timeOfDay,
          labelOf: (k) => timesOfDay[k] ?? 'Any',
          onChanged: (k) => setState(
            () => _q = _q.copyWith(timeOfDay: _q.timeOfDay == k ? null : k),
          ),
        ),
        const SectionLabel('Intensity', top: 18),
        Row(
          children: [
            for (final (i, level) in classIntensities.indexed) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: ChoiceCard(
                  selected: _q.intensities.contains(level),
                  semanticLabel: '$level intensity',
                  radius: 12,
                  padding: EdgeInsets.zero,
                  minHeight: 44,
                  onTap: () => setState(() {
                    final s = {..._q.intensities};
                    s.contains(level) ? s.remove(level) : s.add(level);
                    _q = _q.copyWith(intensities: s);
                  }),
                  child: SizedBox(
                    height: 44,
                    child: Center(
                      child: Text(
                        level,
                        style: _q.intensities.contains(level)
                            ? AppText.smallStrong(t.tintInk)
                            : AppText.small(t.ink),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 16),
        Divider(height: 1, color: t.line),
        ToggleRow(
          label: 'Only classes with spaces',
          subtitle: 'Hide full classes and waitlists',
          value: _q.hasSpace,
          onChanged: (v) => setState(() => _q = _q.copyWith(hasSpace: v)),
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          count == null
              ? 'Show classes'
              : count == 1
              ? 'Show 1 class'
              : 'Show $count classes',
          height: 54,
          onPressed: () {
            ref.read(classQueryProvider.notifier).set(_q);
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
