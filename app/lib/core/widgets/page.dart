import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Standard scrolling screen: 20pt side padding, safe-area top, optional pull to refresh.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.children,
    this.onRefresh,
    this.bottom,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 28),
    this.controller,
  });

  final List<Widget> children;
  final Future<void> Function()? onRefresh;

  /// Pinned below the scroll area, e.g. the main button on a flow screen.
  final Widget? bottom;
  final EdgeInsets padding;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    Widget list = ListView(
      controller: controller,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: padding,
      children: children,
    );
    if (onRefresh != null) {
      list = RefreshIndicator(
        color: t.ink,
        backgroundColor: t.card,
        onRefresh: onRefresh!,
        child: list,
      );
    }
    return Scaffold(
      backgroundColor: t.bg,
      body: SafeArea(
        bottom: bottom == null,
        child: bottom == null
            ? list
            : Column(
                children: [
                  Expanded(child: list),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: bottom,
                  ),
                ],
              ),
      ),
    );
  }
}

/// A page whose content fills the screen without scrolling unless it has to, with the
/// main action pinned to the bottom (join flow, confirmation screens).
class FlowPage extends StatelessWidget {
  const FlowPage({
    super.key,
    required this.content,
    this.bottom,
    this.background,
  });
  final List<Widget> content;
  final List<Widget>? bottom;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Scaffold(
      backgroundColor: background ?? t.bg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: c.maxHeight - 28),
              // spaceBetween pins the bottom actions without intrinsic sizing, which
              // mis-measures multi-line text fields.
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: content,
                  ),
                  if (bottom != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: bottom!,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
