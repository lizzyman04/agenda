import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/matrix_task_row.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_drop_area.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_look.dart';
import 'package:flutter/material.dart';

/// One quadrant on the board: name, count and its first three tasks.
class QuadrantTile extends StatelessWidget {
  const QuadrantTile({
    required this.quadrant,
    required this.items,
    required this.actions,
    required this.onExpand,
    required this.showMeaning,
    super.key,
  });

  static const int _shown = 3;

  final EisenhowerQuadrant quadrant;
  final List<Item> items;
  final MatrixActions actions;
  final VoidCallback onExpand;

  /// Says what the quadrant means, for when the axes are not drawn.
  final bool showMeaning;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final ink = quadrant.ink(context);
    final title = quadrant.title(l10n);
    return QuadrantDropArea(
      quadrant: quadrant,
      onDrop: (item) => actions.onDrop(item, quadrant),
      radius: 26,
      minHeight: showMeaning ? 0 : 236,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            label: l10n.matrixOpenQuadrant(title, items.length),
            excludeSemantics: true,
            onTap: onExpand,
            child: InkWell(
              onTap: onExpand,
              child: Container(
                constraints: const BoxConstraints(minHeight: 52),
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: text.titleMedium?.copyWith(
                              color: ink,
                              height: 1.1,
                            ),
                          ),
                          if (showMeaning)
                            Text(
                              quadrant.meaning(l10n),
                              style: text.bodySmall?.copyWith(color: ink),
                            ),
                        ],
                      ),
                    ),
                    Text(
                      '${items.length}',
                      style: agendaNumbers(
                        text.headlineMedium!.copyWith(color: ink),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
              child: Text(
                quadrant.empty(l10n),
                style: text.bodySmall?.copyWith(color: ink),
              ),
            ),
          for (final item in items.take(_shown))
            MatrixTaskRow(item: item, actions: actions),
          if (items.length > _shown)
            TextButton(
              style: TextButton.styleFrom(foregroundColor: ink),
              onPressed: onExpand,
              child: Text(l10n.matrixMore(items.length - _shown)),
            ),
        ],
      ),
    );
  }
}
