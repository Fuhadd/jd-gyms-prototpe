import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/gyms_repository.dart';
import '../domain/gym_models.dart';
import '../../../core/util/clock.dart';

(Color, Color) levelColours(AppTokens t, BusyLevel l) => switch (l) {
  BusyLevel.veryBusy => (t.bad, t.bad),
  BusyLevel.busy => (t.amber, t.warn),
  BusyLevel.quiet => (t.g, t.ok),
};

class LiveGymScreen extends ConsumerWidget {
  const LiveGymScreen({super.key, required this.gymId});
  final String gymId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final occ = ref.watch(occupancyProvider(gymId));
    final town = occ.valueOrNull?.value.town ?? '';
    return Poll(
      interval: const Duration(seconds: 15),
      onTick: () => ref.invalidate(occupancyProvider(gymId)),
      child: AppPage(
        onRefresh: () async {
          ref.invalidate(occupancyProvider(gymId));
          await ref.read(occupancyProvider(gymId).future);
        },
        children: [
          ScreenHeader(
            'Live gym',
            trailing: town.isEmpty
                ? null
                : _GymChip(
                    town: town,
                    onTap: () => context.go(Routes.gymFinder),
                  ),
          ),
          const SizedBox(height: 18),
          AsyncView(
            value: occ,
            onRetry: () => ref.invalidate(occupancyProvider(gymId)),
            builder: (context, o) => _LiveBody(o: o, gymId: gymId),
          ),
        ],
      ),
    );
  }
}

class _GymChip extends StatelessWidget {
  const _GymChip({required this.town, required this.onTap});
  final String town;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label: '$town. Change gym',
      onTap: onTap,
      excludeSemantics: true,
      child: SizedBox(
        height: 44,
        child: Center(
          child: Material(
            color: t.card,
            shape: StadiumBorder(side: BorderSide(color: t.line)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(town, style: AppText.smallStrong(t.ink)),
                    const SizedBox(width: 4),
                    Icon(Icons.expand_more_rounded, size: 18, color: t.ink),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LiveBody extends ConsumerStatefulWidget {
  const _LiveBody({required this.o, required this.gymId});
  final Occupancy o;
  final String gymId;

  @override
  ConsumerState<_LiveBody> createState() => _LiveBodyState();
}

class _LiveBodyState extends ConsumerState<_LiveBody> {
  bool _busy = false;

  Future<void> _toggleAlert() async {
    setState(() => _busy = true);
    final repo = ref.read(gymsRepositoryProvider);
    try {
      if (widget.o.alertActive) {
        await repo.clearQuietAlert(widget.gymId);
        if (mounted) showToast(context, 'Quiet alert turned off.');
      } else {
        final a = await repo.setQuietAlert(widget.gymId);
        if (mounted) showToast(context, a.message);
      }
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final o = widget.o;
    final (dot, text) = levelColours(t, o.level);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          radius: 24,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  BusyLabel(level: o.level.name, label: o.levelLabel, size: 13),
                  const Spacer(),
                  EverySecond(
                    builder: (_) {
                      final s = clockNow()
                          .difference(o.updatedAt)
                          .inSeconds
                          .clamp(0, 3600);
                      return Text(
                        s < 60
                            ? 'Updated ${s}s ago'
                            : 'Updated ${s ~/ 60}m ago',
                        style: AppText.caption(t.mute),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.end,
                spacing: 8,
                children: [
                  AnimatedCount(
                    o.count,
                    style: AppText.number(64, t.ink),
                    semanticsSuffix: 'people in',
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      'people in, of about ${o.capacity}',
                      style: AppText.body(t.mute),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: o.fraction.clamp(0, 1)),
                  duration: Motion.of(
                    context,
                    const Duration(milliseconds: 600),
                  ),
                  builder: (_, v, _) => LinearProgressIndicator(
                    value: v,
                    minHeight: 10,
                    color: dot,
                    backgroundColor: t.bar,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (o.alertActive)
                SecondaryButton(
                  "We'll tell you when it's quiet · Turn off",
                  height: 48,
                  fontSize: 15,
                  icon: Icons.notifications_active_outlined,
                  loading: _busy,
                  onPressed: _busy ? null : _toggleAlert,
                )
              else
                PrimaryButton(
                  "Tell me when it's quiet",
                  height: 48,
                  fontSize: 15,
                  icon: Icons.notifications_none_rounded,
                  loading: _busy,
                  onPressed: _busy ? null : _toggleAlert,
                ),
            ],
          ),
        ),
        const SectionLabel('By zone', top: 20),
        GroupCard(
          children: [
            for (final z in o.zones)
              MergeSemantics(
                child: SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      Expanded(child: Text(z.name, style: AppText.body(t.ink))),
                      Text(
                        z.label,
                        style: AppText.smallStrong(levelColours(t, z.level).$2),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        SectionLabel(
          'Usually on ${o.typical.dayLabel}',
          top: 20,
          trailing: o.quietAfter == null
              ? null
              : Text(
                  'Quiet after ${o.quietAfter}',
                  style: AppText.smallStrong(t.gText),
                ),
        ),
        _TypicalChart(typical: o.typical, level: o.level),
      ],
    );
  }
}

String _hourLabel(String hhmm) {
  final h = int.tryParse(hhmm.split(':').first) ?? 0;
  if (h == 0) return '12am';
  if (h == 12) return '12pm';
  return h < 12 ? '${h}am' : '${h - 12}pm';
}

class _TypicalChart extends StatelessWidget {
  const _TypicalChart({required this.typical, required this.level});
  final Typical typical;
  final BusyLevel level;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final pts = typical.points;
    final now = typical.nowIndex;
    final n = pts.length;
    double x(int i) => n <= 1 ? 0 : -1 + 2 * i / (n - 1);
    final peak = pts.isEmpty
        ? null
        : pts.reduce((a, b) => a.fraction >= b.fraction ? a : b);
    return Semantics(
      label:
          'Typical busyness on ${typical.dayLabel}. '
          '${peak == null ? '' : 'Busiest around ${peak.time}.'}',
      excludeSemantics: true,
      child: AppCard(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Column(
          children: [
            SizedBox(
              height: 70,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < n; i++) ...[
                    if (i > 0) const SizedBox(width: 4),
                    Expanded(
                      child: FractionallySizedBox(
                        heightFactor: pts[i].fraction.clamp(.06, 1),
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          decoration: BoxDecoration(
                            color: now == null || i < now
                                ? t.bar
                                : i == now
                                ? levelColours(t, level).$1
                                : t.h2,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 16,
              child: Stack(
                children: [
                  if (n > 0) ...[
                    Align(
                      alignment: Alignment(x(0), 0),
                      child: Text(
                        _hourLabel(pts.first.time),
                        style: AppText.caption(t.mute, 11),
                      ),
                    ),
                    if (now == null || (now - n ~/ 2).abs() > 2)
                      Align(
                        alignment: Alignment(x(n ~/ 2), 0),
                        child: Text(
                          _hourLabel(pts[n ~/ 2].time),
                          style: AppText.caption(t.mute, 11),
                        ),
                      ),
                    if (now != null)
                      Align(
                        alignment: Alignment(x(now), 0),
                        child: Text(
                          'Now',
                          style: AppText.smallStrong(t.ink, 11),
                        ),
                      ),
                    Align(
                      alignment: Alignment(x(n - 1), 0),
                      child: Text(
                        _hourLabel(pts.last.time),
                        style: AppText.caption(t.mute, 11),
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
