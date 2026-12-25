import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/matrix_task_row.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_drop_area.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_look.dart';
import 'package:flutter/material.dart';

/// One quadrant at full width with all its tasks.
class QuadrantFull extends StatelessWidget {
  const QuadrantFull({
    required this.quadrant,
    required this.items,
    required this.actions,
    required this.onClose,
    super.key,
  });

  final EisenhowerQuadrant quadrant;
  final List<Item> items;
  final MatrixActions actions;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final ink = quadrant.ink(context);
    return QuadrantDropArea(
      quadrant: quadrant,
      onDrop: (item) => actions.onDrop(item, quadrant),
      radius: 34,
      minHeight: 340,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          quadrant.title(l10n),
                          style: text.headlineMedium?.copyWith(color: ink),
                        ),
                      ),
                      Text(
                        quadrant.meaning(l10n),
                        style: text.bodySmall?.copyWith(color: ink),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  color: ink,
                  tooltip: l10n.matrixShowAll,
                  onPressed: onClose,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  quadrant.empty(l10n),
                  style: text.bodyMedium?.copyWith(color: ink),
                ),
              ),
            for (final item in items)
              MatrixTaskRow(item: item, actions: actions, full: true),
          ],
        ),
      ),
    );
  }
}

/// Another quadrant beside the open one: a count, a name and a drop area.
class QuadrantMini extends StatelessWidget {
  const QuadrantMini({
    required this.quadrant,
    required this.count,
    required this.onDrop,
    required this.onTap,
    super.key,
  });

  final EisenhowerQuadrant quadrant;
  final int count;
  final ValueChanged<Item> onDrop;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final ink = quadrant.ink(context);
    return QuadrantDropArea(
      quadrant: quadrant,
      onDrop: onDrop,
      radius: 24,
      minHeight: 88,
      child: Semantics(
        button: true,
        label: l10n.matrixOpenQuadrant(quadrant.title(l10n), count),
        excludeSemantics: true,
        onTap: onTap,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count',
                  style: agendaNumbers(text.titleLarge!.copyWith(color: ink)),
                ),
                const SizedBox(height: 8),
                Text(
                  quadrant.title(l10n),
                  style: text.titleSmall?.copyWith(color: ink, height: 1.1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
