import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';
import 'motion.dart';

class TabItem {
  const TabItem(this.label, this.icon, this.activeIcon);
  final String label;
  final IconData icon;
  final IconData activeIcon;
}

const appTabs = [
  TabItem('Home', Icons.home_outlined, Icons.home_rounded),
  TabItem(
    'Classes',
    Icons.calendar_today_outlined,
    Icons.calendar_today_rounded,
  ),
  TabItem('Rewards', Icons.card_giftcard_outlined, Icons.card_giftcard_rounded),
  TabItem('Profile', Icons.person_outline_rounded, Icons.person_rounded),
];

/// The 4-tab bar with a pill behind the active icon.
class AppTabBar extends StatelessWidget {
  const AppTabBar({super.key, required this.index, required this.onTap});
  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Container(
      decoration: BoxDecoration(
        color: t.tab,
        border: Border(top: BorderSide(color: t.tabLine)),
      ),
      padding: EdgeInsets.fromLTRB(8, 10, 8, bottom > 0 ? bottom : 12),
      child: Row(
        children: [
          for (var i = 0; i < appTabs.length; i++)
            Expanded(
              child: _TabButton(
                item: appTabs[i],
                active: i == index,
                onTap: () => onTap(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.item,
    required this.active,
    required this.onTap,
  });
  final TabItem item;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final color = active ? t.tabOn : t.tabOff;
    return Semantics(
      button: true,
      selected: active,
      label: '${item.label} tab',
      onTap: onTap,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        child: SizedBox(
          height: 52,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: Motion.of(context),
                width: 56,
                height: 30,
                decoration: BoxDecoration(
                  color: active ? t.tabPill : t.tab.withValues(alpha: 0),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  active ? item.activeIcon : item.icon,
                  size: 22,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.visible,
                textScaler: MediaQuery.textScalerOf(
                  context,
                ).clamp(maxScaleFactor: 1.3),
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 12,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                  color: color,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Wraps the tab branches with the tab bar.
class TabShell extends StatelessWidget {
  const TabShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.tok.bg,
      body: shell,
      bottomNavigationBar: AppTabBar(
        index: shell.currentIndex,
        onTap: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
      ),
    );
  }
}
