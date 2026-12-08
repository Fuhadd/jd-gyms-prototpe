import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/gyms_repository.dart';
import '../domain/gym_models.dart';
import 'live_gym_screen.dart' show levelColours;

class GymFinderScreen extends ConsumerStatefulWidget {
  const GymFinderScreen({super.key});

  @override
  ConsumerState<GymFinderScreen> createState() => _GymFinderScreenState();
}

class _GymFinderScreenState extends ConsumerState<GymFinderScreen> {
  String _q = '';
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gyms = ref.watch(gymsProvider(_q));
    return AppPage(
      onRefresh: () async {
        ref.invalidate(gymsProvider(_q));
        await ref.read(gymsProvider(_q).future);
      },
      children: [
        const ScreenHeader('Find a gym'),
        const SizedBox(height: 16),
        SearchField(
          hint: 'Town or postcode',
          onChanged: (v) {
            _debounce?.cancel();
            _debounce = Timer(const Duration(milliseconds: 300), () {
              if (mounted) setState(() => _q = v.trim());
            });
          },
        ),
        const SizedBox(height: 12),
        AsyncView(
          value: gyms,
          onRetry: () => ref.invalidate(gymsProvider(_q)),
          builder: (context, list) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (list.isNotEmpty) _GymMap(gyms: list),
              SectionLabel(
                'Nearest first',
                trailing: TextLink(
                  'All 100+ gyms',
                  size: 13,
                  onTap: () =>
                      showNotInPrototype(context, feature: 'The full gym list'),
                ),
              ),
              if (list.isEmpty)
                const EmptyState(
                  title: 'No gyms found',
                  body: 'Try another town or postcode.',
                  icon: Icons.search_off_rounded,
                )
              else
                GroupCard(
                  children: [
                    for (final g in list)
                      _GymRow(
                        gym: g,
                        onTap: () => context.push(Routes.gymInfo(g.id)),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GymRow extends StatelessWidget {
  const _GymRow({required this.gym, required this.onTap});
  final GymSummary gym;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label:
          '${gym.town}${gym.isHome ? ', your home gym' : ''}, ${gym.distanceLabel}, '
          '${gym.opening}, ${gym.levelLabel}',
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 62,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(gym.town, style: AppText.bodyStrong(t.ink)),
                        if (gym.isHome) ...[
                          const SizedBox(width: 6),
                          const Pill('Home', height: 20),
                        ],
                      ],
                    ),
                    Text(
                      '${gym.distanceLabel} · ${gym.opening}',
                      style: AppText.caption(t.mute),
                    ),
                  ],
                ),
              ),
              BusyLabel(level: gym.level.name, label: gym.levelLabel),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right_rounded, color: t.mute),
            ],
          ),
        ),
      ),
    );
  }
}

/// A drawn, not real, map: roads and parks for texture, with gyms placed by their
/// coordinates. Tapping a pin opens the gym.
class _GymMap extends StatelessWidget {
  const _GymMap({required this.gyms});
  final List<GymSummary> gyms;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final shown = gyms.take(6).toList();
    final lats = shown.map((g) => g.lat);
    final lons = shown.map((g) => g.lon);
    final minLat = lats.reduce(math.min), maxLat = lats.reduce(math.max);
    final minLon = lons.reduce(math.min), maxLon = lons.reduce(math.max);
    double nx(double lon) =>
        maxLon == minLon ? .5 : (lon - minLon) / (maxLon - minLon);
    double ny(double lat) =>
        maxLat == minLat ? .5 : 1 - (lat - minLat) / (maxLat - minLat);
    return Semantics(
      label: 'Map of nearby gyms',
      child: Container(
        height: 210,
        decoration: BoxDecoration(
          color: t.card2,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: t.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth, h = c.maxHeight;
            Offset at(GymSummary g) =>
                Offset(24 + nx(g.lon) * (w - 48), 28 + ny(g.lat) * (h - 56));
            return Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _RoadsPainter(road: t.card, park: t.tint),
                  ),
                ),
                for (final g in shown.reversed)
                  if (g == shown.first)
                    Positioned(
                      left: at(g).dx - 60,
                      top: at(g).dy - 44,
                      width: 120,
                      child: _MainPin(gym: g),
                    )
                  else
                    Positioned(
                      left: at(g).dx - 22,
                      top: at(g).dy - 22,
                      child: _Pin(gym: g),
                    ),
                Positioned(
                  left: w * .66,
                  top: h * .82,
                  child: ExcludeSemantics(
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: t.ink,
                        shape: BoxShape.circle,
                        border: Border.all(color: t.card, width: 3),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _MainPin extends StatelessWidget {
  const _MainPin({required this.gym});
  final GymSummary gym;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label: '${gym.town}, ${gym.count} people in',
      onTap: () => context.push(Routes.gymInfo(gym.id)),
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => context.push(Routes.gymInfo(gym.id)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 30,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: t.g,
                borderRadius: BorderRadius.circular(15),
              ),
              alignment: Alignment.center,
              child: Text(
                '${gym.town} · ${gym.count}',
                style: AppText.smallStrong(t.onG),
              ),
            ),
            Container(width: 2, height: 10, color: t.g),
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: t.g,
                shape: BoxShape.circle,
                border: Border.all(color: t.card, width: 2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pin extends StatelessWidget {
  const _Pin({required this.gym});
  final GymSummary gym;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      label: '${gym.town}, ${gym.levelLabel}',
      onTap: () => context.push(Routes.gymInfo(gym.id)),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.push(Routes.gymInfo(gym.id)),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: t.card,
                shape: BoxShape.circle,
                border: Border.all(
                  color: levelColours(t, gym.level).$1,
                  width: 3,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoadsPainter extends CustomPainter {
  _RoadsPainter({required this.road, required this.park});
  final Color road;
  final Color park;

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()..color = park.withValues(alpha: .9);
    canvas
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(s.width * .66, 20, 90, 60),
          const Radius.circular(30),
        ),
        p,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(30, s.height * .52, 70, 50),
          const Radius.circular(25),
        ),
        p,
      );
    final r = Paint()
      ..color = road
      ..strokeCap = StrokeCap.butt;
    void line(Offset a, Offset b, double w) =>
        canvas.drawLine(a, b, r..strokeWidth = w);
    line(Offset(-40, s.height * .5), Offset(s.width + 40, s.height * .2), 14);
    line(Offset(s.width * .36, -30), Offset(s.width * .52, s.height + 30), 12);
    line(Offset(-20, s.height * .7), Offset(s.width + 20, s.height * .82), 8);
  }

  @override
  bool shouldRepaint(_RoadsPainter old) => old.road != road || old.park != park;
}
