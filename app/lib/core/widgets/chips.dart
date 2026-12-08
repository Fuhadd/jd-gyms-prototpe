import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Rounded chip. Unselected chips are card-coloured with a hairline; selected filter
/// chips are tinted with a green border and a tick.
class AppChip extends StatelessWidget {
  const AppChip(
    this.label, {
    super.key,
    this.selected = false,
    this.onTap,
    this.icon,
    this.height = 36,
    this.showCheck = true,
    this.solid = false,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;
  final double height;

  /// Show a tick on selected chips (filter style).
  final bool showCheck;

  /// Solid green when selected, as used for segmented choices.
  final bool solid;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final (Color bg, Color fg, Border border) = selected
        ? solid
              ? (t.g, t.onG, Border.all(color: t.g, width: 0))
              : (t.tint, t.tintInk, Border.all(color: t.g, width: 1.5))
        : (t.card, t.ink, Border.all(color: t.line));
    final lead = selected && showCheck && !solid ? Icons.check_rounded : icon;
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Center(
            widthFactor: 1,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: height,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: bg,
                border: border,
                borderRadius: BorderRadius.circular(height / 2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (lead != null) ...[
                    Icon(lead, size: 16, color: fg),
                    const SizedBox(width: 6),
                  ],
                  Text(
                    label,
                    style: selected
                        ? AppText.smallStrong(fg)
                        : AppText.small(fg),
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

/// A wrapping group of filter chips with multiple selection.
class FilterChipGroup<T> extends StatelessWidget {
  const FilterChipGroup({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    required this.labelOf,
  });

  final List<T> options;
  final Set<T> selected;
  final ValueChanged<Set<T>> onChanged;
  final String Function(T) labelOf;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 0,
      children: [
        for (final o in options)
          AppChip(
            labelOf(o),
            height: 38,
            selected: selected.contains(o),
            onTap: () {
              final next = {...selected};
              next.contains(o) ? next.remove(o) : next.add(o);
              onChanged(next);
            },
          ),
      ],
    );
  }
}

/// Three-way segmented control like the Appearance switch in Settings.
class SegmentedChoice<T> extends StatelessWidget {
  const SegmentedChoice({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    required this.labelOf,
  });

  final List<T> options;
  final T value;
  final ValueChanged<T> onChanged;
  final String Function(T) labelOf;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: t.card2,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(
              child: Semantics(
                button: true,
                selected: options[i] == value,
                label: labelOf(options[i]),
                onTap: () => onChanged(options[i]),
                excludeSemantics: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(options[i]),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: options[i] == value ? t.card : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: options[i] == value
                            ? t.line
                            : Colors.transparent,
                      ),
                    ),
                    child: Text(
                      labelOf(options[i]),
                      style: options[i] == value
                          ? AppText.bodyStrong(t.ink, 14)
                          : AppText.body(t.mute, 14),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A static label chip, as in a gym's facilities. [tinted] marks the highlighted one.
class Tag extends StatelessWidget {
  const Tag(this.label, {super.key, this.tinted = false, this.height = 34});
  final String label;
  final bool tinted;
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Container(
      constraints: BoxConstraints(minHeight: height),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: tinted ? t.tint : t.card,
        borderRadius: BorderRadius.circular(height / 2),
        border: Border.all(color: tinted ? t.tintLine : t.line),
      ),
      child: Text(
        label,
        style: tinted ? AppText.smallStrong(t.tintInk) : AppText.small(t.ink),
      ),
    );
  }
}
