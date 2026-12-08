import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Stand-in for a screen that has not been built yet.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen(
    this.title, {
    super.key,
    this.fallback = '/home',
    this.back = true,
  });
  final String title;
  final String fallback;
  final bool back;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      children: [
        if (back)
          ScreenHeader(title, fallback: fallback)
        else
          Text(title, style: AppText.h1(context.tok.ink)),
        const SizedBox(height: 24),
        EmptyState(
          title: 'Not in this prototype',
          body: '$title is not built yet.',
          icon: Icons.construction_rounded,
        ),
      ],
    );
  }
}
