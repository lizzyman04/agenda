import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A row of views to switch between; the chosen one is raised.
///
/// With large text the options wrap to two per row instead of shrinking. More
/// than four share the row by the length of their labels.
class ViewSwitcher<T> extends StatelessWidget {
  const ViewSwitcher({
    required this.options,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  /// Label by value, in display order.
  final Map<T, String> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final large = MediaQuery.textScalerOf(context).scale(10) > 14;
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(28),
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final perRow = large ? 2 : options.length;
          final even = (box.maxWidth / perRow).floorToDouble();
          int weight(String label) => math.max(label.length, 5);
          final total = options.values.map(weight).fold(0, (a, b) => a + b);
          double width(String label) =>
              large || options.length <= 4
                  ? even
                  : (box.maxWidth * weight(label) / total).floorToDouble();
          return Wrap(
            children: [
              for (final MapEntry(key: value, value: label) in options.entries)
                SizedBox(
                  width: width(label),
                  child: _Option(
                    label: label,
                    selected: value == selected,
                    onTap: () => onSelected(value),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? cs.surfaceContainer : Colors.transparent,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Center(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: selected ? cs.onSurface : cs.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
