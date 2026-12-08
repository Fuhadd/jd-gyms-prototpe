import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/classes_repository.dart';
import '../domain/class_models.dart';
import '../domain/class_query.dart';
import 'class_filters_sheet.dart';
import 'class_row.dart';
import '../../../core/util/clock.dart';

class ClassesScreen extends ConsumerStatefulWidget {
  const ClassesScreen({super.key, this.openFilters = false});
  final bool openFilters;

  @override
  ConsumerState<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends ConsumerState<ClassesScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.openFilters) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) showClassFilters(context, ref);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final q = ref.watch(classQueryProvider);
    final list = ref.watch(classesProvider(q));
    final upcoming = list.valueOrNull?.value.upcomingBookings;
    final now = clockNow();
    final today = DateTime(now.year, now.month, now.day);
    return AppPage(
      onRefresh: () async {
        ref.invalidate(classesProvider(q));
        await ref.read(classesProvider(q).future);
      },
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text('Classes', style: AppText.h1(t.ink)),
              ),
            ),
            Semantics(
              button: true,
              label: upcoming == null
                  ? 'My bookings'
                  : 'My bookings, $upcoming upcoming',
              onTap: () => context.go(Routes.myBookings),
              excludeSemantics: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.go(Routes.myBookings),
                child: SizedBox(
                  height: 44,
                  child: Center(
                    child: Pill(
                      upcoming == null
                          ? 'My bookings'
                          : 'My bookings · $upcoming',
                      height: 36,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _DayStrip(
          days: [for (var i = 0; i < 7; i++) today.add(Duration(days: i))],
          selected: q.day,
          onPick: (d) => ref.read(classQueryProvider.notifier).day(d),
        ),
        const SizedBox(height: 14),
        _QuickFilters(q: q),
        const SizedBox(height: 4),
        AsyncView(
          value: list,
          onRetry: () => ref.invalidate(classesProvider(q)),
          loading: const SkeletonList(cards: 4, cardHeight: 76),
          builder: (context, data) => _ClassList(data: data, q: q),
        ),
      ],
    );
  }
}

class _DayStrip extends StatelessWidget {
  const _DayStrip({
    required this.days,
    required this.selected,
    required this.onPick,
  });
  final List<DateTime> days;
  final DateTime selected;
  final ValueChanged<DateTime> onPick;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Row(
      children: [
        for (final (i, d) in days.indexed) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: Builder(
              builder: (context) {
                final on = DateUtils.isSameDay(d, selected);
                return Semantics(
                  button: true,
                  selected: on,
                  label: DateFormat('EEEE d MMMM', 'en_GB').format(d),
                  onTap: () => onPick(d),
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: () => onPick(d),
                    child: AnimatedContainer(
                      duration: Motion.of(context),
                      height: 64,
                      decoration: BoxDecoration(
                        color: on ? t.g : t.card,
                        borderRadius: BorderRadius.circular(16),
                        border: on ? null : Border.all(color: t.line),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              DateFormat('EEE', 'en_GB').format(d),
                              style: AppText.smallStrong(
                                on ? t.onG : t.mute,
                                11,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${d.day}',
                              style: AppText.number(20, on ? t.onG : t.ink),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _QuickFilters extends ConsumerWidget {
  const _QuickFilters({required this.q});
  final ClassQuery q;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final n = ref.read(classQueryProvider.notifier);
    final onlyType = q.types.length == 1 ? q.types.first : null;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          Semantics(
            button: true,
            label: q.filtered ? 'Filters, ${q.filterCount} on' : 'Filters',
            onTap: () => showClassFilters(context, ref),
            excludeSemantics: true,
            child: GestureDetector(
              onTap: () => showClassFilters(context, ref),
              child: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: q.filtered ? t.tint : t.card,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: q.filtered ? t.g : t.line,
                      width: q.filtered ? 1.5 : 1,
                    ),
                  ),
                  child: Icon(
                    Icons.tune_rounded,
                    size: 18,
                    color: q.filtered ? t.tintInk : t.ink,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          for (final label in ['All', 'Strength', 'Cardio', 'Cycle']) ...[
            AppChip(
              label,
              height: 34,
              showCheck: false,
              selected: label == 'All' ? q.types.isEmpty : onlyType == label,
              onTap: () =>
                  n.set(q.copyWith(types: label == 'All' ? const {} : {label})),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

String _section(String partOfDay, bool today) => switch (partOfDay) {
  'morning' => today ? 'This morning' : 'Morning',
  'daytime' => today ? 'This afternoon' : 'Daytime',
  _ => today ? 'This evening' : 'Evening',
};

class _ClassList extends ConsumerWidget {
  const _ClassList({required this.data, required this.q});
  final ClassList data;
  final ClassQuery q;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (data.classes.isEmpty) {
      return EmptyState(
        icon: Icons.event_busy_rounded,
        title: q.filtered ? 'No classes match' : 'No classes this day',
        body: q.filtered
            ? '${data.totalForDay} classes on this day without your filters.'
            : 'Try another day.',
        action: q.filtered ? 'Clear filters' : null,
        onAction: q.filtered
            ? () => ref.read(classQueryProvider.notifier).set(q.cleared())
            : null,
      );
    }
    final today = DateUtils.isSameDay(q.day, clockNow());
    final groups = <String, List<GymClass>>{};
    for (final c in data.classes) {
      groups.putIfAbsent(c.partOfDay, () => []).add(c);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final e in groups.entries) ...[
          SectionLabel(_section(e.key, today), top: 18),
          for (final c in e.value) ...[
            ClassRow(c: c),
            const SizedBox(height: 8),
          ],
        ],
      ],
    );
  }
}
