import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/due_text.dart';
import 'package:agenda/presentation/today/widgets/small_task_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

/// One task in a list. A swipe deletes it; screen readers get the same as an
/// action.
class TaskCard extends StatelessWidget {
  const TaskCard({
    required this.item,
    required this.onComplete,
    required this.onDelete,
    required this.onTap,
    this.showDate = true,
    this.overdue = false,
    this.detail,
    super.key,
  });

  final Item item;
  final VoidCallback onComplete;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  /// False in a list of one day, where only the time says something.
  final bool showDate;
  final bool overdue;

  /// Text in place of the date and time.
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return Dismissible(
      key: Key('task-${item.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 20),
        decoration: BoxDecoration(
          color: cs.error,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(Icons.delete, color: cs.onError),
      ),
      // The list drops the row once the delete is saved; if it fails, the
      // row is still there.
      confirmDismiss: (_) async {
        onDelete();
        return false;
      },
      child: Semantics(
        customSemanticsActions: {
          CustomSemanticsAction(label: l10n.deleteButton): onDelete,
        },
        child: SmallTaskTile(
          item: item,
          detail: detail ?? dueText(context, item, showDate: showDate),
          detailColor: overdue ? AgendaColors.of(context).bad : null,
          trailing:
              item.type == ItemType.project
                  ? Icon(
                    Icons.folder_outlined,
                    color: cs.onSurfaceVariant,
                    semanticLabel: l10n.projectScreenTitle,
                  )
                  : null,
          onOpen: (_) => onTap(),
          onToggle: (_) => onComplete(),
        ),
      ),
    );
  }
}
