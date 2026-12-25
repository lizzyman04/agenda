import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_look.dart';
import 'package:agenda/presentation/tasks/widgets/task_check.dart';
import 'package:flutter/material.dart';

/// The coloured shape of a quadrant, which takes tasks dragged onto it and
/// is outlined while one is held above it.
class QuadrantDropArea extends StatelessWidget {
  const QuadrantDropArea({
    required this.quadrant,
    required this.onDrop,
    required this.radius,
    required this.child,
    this.minHeight = 0,
    super.key,
  });

  final EisenhowerQuadrant quadrant;
  final ValueChanged<Item> onDrop;
  final double radius;
  final double minHeight;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ink = quadrant.ink(context);
    return DragTarget<Item>(
      onWillAcceptWithDetails: (d) => d.data.eisenhowerQuadrant != quadrant,
      onAcceptWithDetails: (d) => onDrop(d.data),
      builder:
          (context, held, _) => AnimatedContainer(
            duration: shapeDuration(context),
            curve: Curves.easeOutCubic,
            constraints: BoxConstraints(minHeight: minHeight),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: quadrant.fill(context),
              borderRadius: BorderRadius.circular(radius),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius),
              border:
                  held.isEmpty ? null : Border.all(color: ink, width: 4),
            ),
            child: Material(
              type: MaterialType.transparency,
              child: IconTheme.merge(
                data: IconThemeData(color: ink),
                child: child,
              ),
            ),
          ),
    );
  }
}
