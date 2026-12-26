import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/presentation/tasks/widgets/task_check.dart';
import 'package:agenda/presentation/today/widgets/task_block.dart';
import 'package:flutter/material.dart';

/// A task on a card: a check, the title and, below it, [detail].
class SmallTaskTile extends StatelessWidget {
  const SmallTaskTile({
    required this.item,
    required this.onOpen,
    required this.onToggle,
    this.detail,
    this.detailColor,
    this.trailing,
    super.key,
  });

  final Item item;
  final String? detail;
  final Color? detailColor;
  final Widget? trailing;
  final TaskCallback onOpen;

  /// Null when the task cannot be toggled from here.
  final TaskCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = AgendaColors.of(context);
    final done = item.isCompleted;
    return Material(
      color: cs.surfaceContainerLow,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onOpen(item),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(2, 2, 10, 2),
            child: Row(
              children: [
                TaskCheck(
                  item: item,
                  color: done ? colors.fill : cs.onSurfaceVariant,
                  mark: colors.onFill,
                  onToggle: onToggle == null ? null : () => onToggle!(item),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.15,
                          fontWeight: FontWeight.w500,
                          color: done ? cs.onSurfaceVariant : cs.onSurface,
                          decoration: done ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      if (detail case final detail?)
                        Text(
                          detail,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: detailColor ?? cs.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                if (trailing case final trailing?) trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
