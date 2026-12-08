import 'package:flutter/material.dart';

/// Ink response clipped to a rounded shape, with a minimum 44pt target.
class Tappable extends StatelessWidget {
  const Tappable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.radius = 20,
    this.semanticLabel,
    this.button = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double radius;
  final String? semanticLabel;
  final bool button;

  @override
  Widget build(BuildContext context) {
    final br = BorderRadius.circular(radius);
    Widget w = Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: br,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          child: child,
        ),
      ),
    );
    if (semanticLabel != null) {
      w = Semantics(
        label: semanticLabel,
        button: button && onTap != null,
        onTap: onTap,
        onLongPress: onLongPress,
        excludeSemantics: true,
        child: w,
      );
    }
    return w;
  }
}
