import 'package:agenda/core/constants/app_constants.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/domain/tasks/today_plan.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/today/widgets/empty_slot.dart';
import 'package:agenda/presentation/today/widgets/small_task_tile.dart';
import 'package:agenda/presentation/today/widgets/task_block.dart';
import 'package:flutter/material.dart';

/// The day as 1-3-5: one big block, three medium ones, small tiles in two
/// columns. With large text everything goes to one column.
class TodayBoard extends StatelessWidget {
  const TodayBoard({
    required this.plan,
    required this.onOpen,
    required this.onToggle,
    required this.onAdd,
    super.key,
  });

  final TodayPlan plan;
  final TaskCallback onOpen;
  final TaskCallback onToggle;
  final ValueChanged<SizeCategory> onAdd;

  /// A finished recurring task stays finished: its next date already exists.
  TaskCallback? _toggleOf(Item item) =>
      item.isCompleted && item.recurrenceRule != null ? null : onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final large = MediaQuery.textScalerOf(context).scale(10) > 14;
    final big = plan.big;
    final free = AppConstants.rule135MediumTasks - plan.medium.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (big != null)
          TaskBlock.big(
            item: big,
            onOpen: onOpen,
            onToggle: _toggleOf(big),
          )
        else
          EmptySlot(
            label: l10n.todayPickBig,
            minHeight: 120,
            radius: 38,
            onTap: () => onAdd(SizeCategory.big),
          ),
        const SizedBox(height: 8),
        _Columns(
          count: large ? 1 : 3,
          children: [
            for (final (i, item) in plan.medium.indexed)
              TaskBlock.medium(
                item: item,
                tone: i % 3,
                onOpen: onOpen,
                onToggle: _toggleOf(item),
              ),
            for (var i = 0; i < free; i++)
              EmptySlot(
                label: l10n.todayPickMedium,
                minHeight: large ? 56 : 128,
                radius: 24,
                onTap: () => onAdd(SizeCategory.medium),
              ),
          ],
        ),
        const SizedBox(height: 8),
        _Columns(
          count: large ? 1 : 2,
          children: [
            for (final item in plan.small)
              SmallTaskTile(item: item, onOpen: onOpen, onToggle: _toggleOf(item)),
            if (plan.small.length < AppConstants.rule135SmallTasks)
              EmptySlot(
                label: l10n.todayAddSmall,
                minHeight: 52,
                radius: 20,
                onTap: () => onAdd(SizeCategory.small),
              ),
          ],
        ),
        if (plan.more.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 24, 8, 10),
            child: Text(
              l10n.todayMore,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          for (final item in plan.more)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SmallTaskTile(
                item: item,
                onOpen: onOpen,
                onToggle: _toggleOf(item),
              ),
            ),
        ],
      ],
    );
  }
}

/// [children] in rows of [count], equal in height within a row. A last row
/// that is not full stretches to the full width.
class _Columns extends StatelessWidget {
  const _Columns({required this.count, required this.children});

  final int count;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 8,
    children: [
      for (var i = 0; i < children.length; i += count)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              for (final child in children.skip(i).take(count))
                Expanded(child: child),
            ],
          ),
        ),
    ],
  );
}
