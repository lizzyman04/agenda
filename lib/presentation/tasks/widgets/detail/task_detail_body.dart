import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/detail/finance_link_row.dart';
import 'package:agenda/presentation/tasks/widgets/detail/project_row.dart';
import 'package:agenda/presentation/tasks/widgets/due_text.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_look.dart';
import 'package:agenda/presentation/tasks/widgets/priority_name.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:agenda/presentation/today/widgets/task_block.dart';
import 'package:flutter/material.dart';

/// One task: its block with the check, how it is classified, when it is due
/// and its description.
class TaskDetailBody extends StatelessWidget {
  const TaskDetailBody({
    required this.item,
    required this.onEdit,
    required this.onToggle,
    super.key,
  });

  final Item item;
  final VoidCallback onEdit;

  /// Null when the task cannot be reopened.
  final VoidCallback? onToggle;

  static String? _filled(String? text) =>
      text == null || text.trim().isEmpty ? null : text.trim();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gtdContext = _filled(item.gtdContext);
    final waitingFor = _filled(item.waitingFor);
    final description = _filled(item.description);
    final linked = item.linkedGoalId != null || item.linkedDebtId != null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
      children: [
        TaskBlock.hero(
          item: item,
          tone: switch (item.sizeCategory) {
            SizeCategory.big => null,
            SizeCategory.medium => 0,
            _ => 1,
          },
          onOpen: (_) => onEdit(),
          onToggle: onToggle == null ? null : (_) => onToggle!(),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            DetailPill(item.eisenhowerQuadrant.title(l10n)),
            if (_sizeName(l10n) case final size?) DetailPill(size),
            DetailPill(
              '${l10n.fieldPriority}: ${priorityName(l10n, item.priority)}',
            ),
            if (item.isNextAction) DetailPill(l10n.fieldNextAction),
          ],
        ),
        const SizedBox(height: 12),
        DetailCard(
          children: [
            DetailRow(
              icon: Icons.event_outlined,
              label: l10n.fieldDueDate,
              value: dueText(context, item) ?? l10n.dueUndated,
            ),
            DetailRow(
              icon: Icons.repeat,
              label: l10n.recurrence,
              value: _recurrenceName(item.recurrenceRule, l10n),
            ),
            if (item.parentId case final id?) ProjectRow(projectId: id),
            if (gtdContext != null)
              DetailRow(
                icon: Icons.label_outline,
                label: l10n.gtdContextLabel,
                value: gtdContext,
              ),
            if (waitingFor != null)
              DetailRow(
                icon: Icons.hourglass_empty,
                label: l10n.fieldWaitingFor,
                value: waitingFor,
              ),
            if (linked) FinanceLinkRow(item: item),
          ],
        ),
        if (description != null) ...[
          TaskGroupTitle(l10n.fieldDescription),
          DetailCard(
            children: [
              Padding(
                padding: const EdgeInsets.all(18),
                child: SelectableText(
                  description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  String? _sizeName(AppLocalizations l10n) => switch (item.sizeCategory) {
    SizeCategory.big => l10n.sizeBig,
    SizeCategory.medium => l10n.sizeMedium,
    SizeCategory.small => l10n.sizeSmall,
    SizeCategory.none => null,
  };
}

String _recurrenceName(String? rule, AppLocalizations l10n) => switch (rule) {
  null => l10n.noRecurrence,
  _ when rule.contains('FREQ=DAILY') => l10n.daily,
  _ when rule.contains('FREQ=WEEKLY') => l10n.weekly,
  _ when rule.contains('FREQ=MONTHLY') => l10n.monthly,
  _ when rule.contains('FREQ=YEARLY') => l10n.yearly,
  _ => rule,
};
