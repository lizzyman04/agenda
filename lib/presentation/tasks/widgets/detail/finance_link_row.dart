import 'dart:async';

import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/task_form_logic.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';

/// The goal or debt [item] is linked to. Place it only when there is one.
///
/// Stateful because the item holds only an id; the title is read once.
class FinanceLinkRow extends StatefulWidget {
  const FinanceLinkRow({required this.item, super.key});

  final Item item;

  @override
  State<FinanceLinkRow> createState() => _FinanceLinkRowState();
}

class _FinanceLinkRowState extends State<FinanceLinkRow> {
  /// Null until read, and when the goal or debt no longer exists.
  String? _title;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final links = await loadFinanceLinks(
      getIt<GoalRepository>(),
      getIt<DebtRepository>(),
      linkedGoalId: widget.item.linkedGoalId,
      linkedDebtId: widget.item.linkedDebtId,
    );
    if (!mounted) return;
    setState(() => _title = links.linkedGoalTitle ?? links.linkedDebtTitle);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final goal = widget.item.linkedGoalId;
    final kind = goal != null ? l10n.goalsTabLabel : l10n.debtsTabLabel;
    return DetailRow(
      icon: Icons.link,
      label: l10n.linkedTo,
      value: _title ?? '$kind #${goal ?? widget.item.linkedDebtId}',
    );
  }
}
