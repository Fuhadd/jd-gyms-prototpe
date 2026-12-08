import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jd_gyms_concept/core/api/api_exception.dart';
import 'package:jd_gyms_concept/core/api/cached_fetch.dart';
import 'package:jd_gyms_concept/core/theme/app_theme.dart';
import 'package:jd_gyms_concept/core/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../helpers.dart';

void main() {
  testWidgets('PrimaryButton uses green with near-black text and is 56 high', (
    tester,
  ) async {
    var taps = 0;
    await pumpThemed(tester, PrimaryButton('Book', onPressed: () => taps++));
    final text = tester.widget<Text>(find.text('Book'));
    expect(text.style!.color, AppTokens.light.onG);
    final material = tester.widget<Material>(
      find.descendant(
        of: find.byType(PrimaryButton),
        matching: find.byType(Material),
      ),
    );
    expect(material.color, AppTokens.light.g);
    expect(tester.getSize(find.byType(PrimaryButton)).height, 56);
    await tester.tap(find.byType(PrimaryButton));
    expect(taps, 1);
  });

  testWidgets('disabled and loading buttons do not fire', (tester) async {
    var taps = 0;
    await pumpThemed(
      tester,
      Column(
        children: [
          const PrimaryButton('Off'),
          PrimaryButton('Busy', loading: true, onPressed: () => taps++),
        ],
      ),
    );
    await tester.tap(find.text('Off'));
    await tester.tap(find.byType(CircularProgressIndicator));
    expect(taps, 0);
  });

  testWidgets('AppCard has a hairline, radius 20 and no shadow', (
    tester,
  ) async {
    await pumpThemed(tester, const AppCard(child: Text('x')));
    final m = tester.widget<Material>(
      find.descendant(
        of: find.byType(AppCard),
        matching: find.byType(Material),
      ),
    );
    final shape = m.shape! as RoundedRectangleBorder;
    expect(shape.side.width, 1);
    expect(shape.side.color, AppTokens.light.line);
    expect(shape.borderRadius, BorderRadius.circular(20));
    expect(m.elevation, 0);
  });

  testWidgets('ToggleRow toggles from anywhere on the row', (tester) async {
    var v = false;
    await pumpThemed(
      tester,
      StatefulBuilder(
        builder: (context, set) => ToggleRow(
          label: 'Class reminders',
          value: v,
          onChanged: (x) => set(() => v = x),
        ),
      ),
    );
    await tester.tap(find.text('Class reminders'));
    await tester.pumpAndSettle();
    expect(v, isTrue);
  });

  testWidgets('FilterChipGroup adds and removes selections', (tester) async {
    var sel = <String>{'Strength'};
    await pumpThemed(
      tester,
      StatefulBuilder(
        builder: (context, set) => FilterChipGroup<String>(
          options: const ['Strength', 'Cardio'],
          selected: sel,
          labelOf: (s) => s,
          onChanged: (s) => set(() => sel = s),
        ),
      ),
    );
    await tester.tap(find.text('Cardio'));
    await tester.pump();
    await tester.tap(find.text('Strength'));
    await tester.pump();
    expect(sel, {'Cardio'});
  });

  testWidgets('AsyncView shows the offline banner over saved data', (
    tester,
  ) async {
    await pumpThemed(
      tester,
      AsyncView<String>(
        value: AsyncValue.data(
          Loaded('Saved', fromCache: true, savedAt: DateTime(2026)),
        ),
        builder: (context, s) => Text(s),
        onRetry: () {},
      ),
    );
    expect(find.text('Offline, showing saved info'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
  });

  testWidgets('AsyncView shows an error with retry', (tester) async {
    var retried = false;
    await pumpThemed(
      tester,
      AsyncView<String>(
        value: const AsyncValue.error(ApiException.offline(), StackTrace.empty),
        builder: (context, s) => Text(s),
        onRetry: () => retried = true,
      ),
    );
    expect(find.text("You're offline"), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(retried, isTrue);
  });

  testWidgets('Not in this prototype sheet opens and closes', (tester) async {
    await pumpThemed(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showNotInPrototype(context),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Not in this prototype'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Not in this prototype'), findsNothing);
  });

  testWidgets('tab bar marks the active tab and reports taps', (tester) async {
    var tapped = -1;
    await pumpThemed(
      tester,
      AppTabBar(index: 1, onTap: (i) => tapped = i),
      dark: true,
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Classes tab')),
      matchesSemantics(
        isButton: true,
        isSelected: true,
        hasSelectedState: true,
        hasTapAction: true,
        label: 'Classes tab',
      ),
    );
    await tester.tap(find.text('Rewards'));
    expect(tapped, 2);
  });

  testWidgets('core widgets keep 44pt targets at 130% text', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.3)),
          child: Scaffold(
            body: Column(
              children: [
                const BackCircleButton(),
                AppChip('Spin', onTap: () {}),
                ListRow(label: 'Units', value: 'kg, km', onTap: () {}),
              ],
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    for (final f in [
      find.byType(BackCircleButton),
      find.byType(AppChip),
      find.byType(ListRow),
    ]) {
      final s = tester.getSize(f);
      expect(s.height, greaterThanOrEqualTo(44));
    }
  });
}
