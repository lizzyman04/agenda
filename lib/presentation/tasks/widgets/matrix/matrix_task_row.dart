import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_look.dart';
import 'package:agenda/presentation/tasks/widgets/task_check.dart';
import 'package:flutter/material.dart';

/// What the matrix can do with a task.
typedef MatrixActions =
    ({
      ValueChanged<Item> onOpen,
      ValueChanged<Item> onComplete,
      ValueChanged<Item> onMove,
      void Function(Item item, EisenhowerQuadrant to) onDrop,
    });

/// One task in a quadrant. Hold to drag it; [full] adds the "Mover" button,
/// the way to move it without dragging.
class MatrixTaskRow extends StatelessWidget {
  const MatrixTaskRow({
    required this.item,
    required this.actions,
    this.full = false,
    super.key,
  });

  final Item item;
  final MatrixActions actions;
  final bool full;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final quadrant = item.eisenhowerQuadrant;
    final ink = quadrant.ink(context);
    final title = Text(
      item.title,
      maxLines: full ? 3 : 2,
      overflow: TextOverflow.ellipsis,
      style: (full ? theme.textTheme.bodyLarge : theme.textTheme.bodyMedium)
          ?.copyWith(color: ink, height: 1.16, fontWeight: FontWeight.w500),
    );
    final row = Row(
      children: [
        TaskCheck(
          item: item,
          color: ink,
          mark: quadrant.fill(context),
          size: full ? 26 : 22,
          onToggle: () => actions.onComplete(item),
        ),
        Expanded(
          child: InkWell(
            onTap: () => actions.onOpen(item),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                heightFactor: 1,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 10),
                  child: title,
                ),
              ),
            ),
          ),
        ),
        if (full)
          IconButton(
            icon: const Icon(Icons.open_with),
            color: ink,
            tooltip: l10n.matrixMoveTask(item.title),
            onPressed: () => actions.onMove(item),
          ),
      ],
    );
    return LongPressDraggable<Item>(
      data: item,
      delay: const Duration(milliseconds: 350),
      feedback: _Held(item.title),
      childWhenDragging: Opacity(opacity: 0.3, child: row),
      child: row,
    );
  }
}

/// The task under the finger while it is dragged.
class _Held extends StatelessWidget {
  const _Held(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      elevation: 10,
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(18),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 220),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall,
          ),
        ),
      ),
    );
  }
}
