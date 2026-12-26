import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:flutter/material.dart';

/// The 1-3-5 day as shapes: one large, three medium, five small.
/// Decoration only.
class MethodShape extends StatelessWidget {
  const MethodShape({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AgendaColors.of(context);
    final small = Theme.of(context).colorScheme.surfaceContainerHighest;
    Widget row(double height, double radius, List<Color> fills) => Row(
      spacing: 8,
      children: [
        for (final fill in fills)
          Expanded(
            child: Container(
              height: height,
              decoration: BoxDecoration(
                color: fill,
                borderRadius: BorderRadius.circular(radius),
              ),
            ),
          ),
      ],
    );
    return ExcludeSemantics(
      child: Column(
        spacing: 8,
        children: [
          row(96, 34, [colors.fill]),
          row(64, 24, [colors.sun, colors.mint, colors.coral]),
          row(28, 14, List.filled(5, small)),
        ],
      ),
    );
  }
}
