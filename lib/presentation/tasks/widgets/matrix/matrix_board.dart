import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/matrix_task_row.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_full.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_tile.dart';
import 'package:flutter/material.dart';

/// The matrix: four quadrants between two labelled axes, or [open] at full
/// width with the other three below. With large text the quadrants stack
/// and say what they mean, because the axes no longer line up.
class MatrixBoard extends StatelessWidget {
  const MatrixBoard({
    required this.items,
    required this.open,
    required this.onOpen,
    required this.actions,
    super.key,
  });

  final List<Item> items;
  final EisenhowerQuadrant? open;

  /// Opens a quadrant at full width, or shows all four with null.
  final ValueChanged<EisenhowerQuadrant?> onOpen;
  final MatrixActions actions;

  List<Item> _in(EisenhowerQuadrant q) => [
    for (final i in items)
      if (i.eisenhowerQuadrant == q) i,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final large = MediaQuery.textScalerOf(context).scale(10) > 14;
    final label = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final full = open;
    if (full != null) return _opened(full, large: large);

    Widget tile(EisenhowerQuadrant q) => QuadrantTile(
      quadrant: q,
      items: _in(q),
      actions: actions,
      onExpand: () => onOpen(q),
      showMeaning: large,
    );
    Widget row(String axis, EisenhowerQuadrant a, EisenhowerQuadrant b) =>
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 6,
            children: [
              SizedBox(
                width: 20,
                child: RotatedBox(
                  quarterTurns: 3,
                  child: Center(child: Text(axis, style: label)),
                ),
              ),
              Expanded(child: tile(a)),
              Expanded(child: tile(b)),
            ],
          ),
        );
    Widget top(String axis) => Expanded(
      child: Text(axis, textAlign: TextAlign.center, style: label),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        if (large)
          for (final q in EisenhowerQuadrant.values) tile(q)
        else ...[
          Row(
            spacing: 6,
            children: [
              const SizedBox(width: 20),
              top(l10n.matrixUrgent),
              top(l10n.matrixNotUrgent),
            ],
          ),
          row(
            l10n.matrixImportant,
            EisenhowerQuadrant.doNow,
            EisenhowerQuadrant.schedule,
          ),
          row(
            l10n.matrixNotImportant,
            EisenhowerQuadrant.delegate,
            EisenhowerQuadrant.eliminate,
          ),
        ],
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
          child: Text(l10n.matrixHint, style: label),
        ),
      ],
    );
  }

  Widget _opened(EisenhowerQuadrant full, {required bool large}) {
    final minis = [
      for (final q in EisenhowerQuadrant.values)
        if (q != full)
          QuadrantMini(
            quadrant: q,
            count: _in(q).length,
            onDrop: (item) => actions.onDrop(item, q),
            onTap: () => onOpen(q),
          ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        QuadrantFull(
          quadrant: full,
          items: _in(full),
          actions: actions,
          onClose: () => onOpen(null),
        ),
        if (large)
          ...minis
        else
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [for (final m in minis) Expanded(child: m)],
            ),
          ),
      ],
    );
  }
}
