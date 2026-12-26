import 'dart:async';

import 'package:agenda/application/finance/goal/goal_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/goal_form_logic.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_form_page.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';

/// Creates or edits a savings goal. The date is optional.
class GoalFormScreen extends StatefulWidget {
  const GoalFormScreen({super.key, this.goal});

  final SavingsGoal? goal;

  @override
  State<GoalFormScreen> createState() => _GoalFormScreenState();
}

class _GoalFormScreenState extends State<GoalFormScreen> {
  final GoalCubit _cubit = getIt<GoalCubit>();
  late final TextEditingController _title;
  late final TextEditingController _target;
  DateTime? _deadline;

  @override
  void initState() {
    super.initState();
    final goal = widget.goal;
    _title = TextEditingController(text: goal?.title);
    _target = TextEditingController(
      text: formatCentsForInput(goal?.targetAmountCents ?? 0),
    );
    _deadline = goal?.deadline;
  }

  @override
  void dispose() {
    _title.dispose();
    _target.dispose();
    unawaited(_cubit.close());
    super.dispose();
  }

  Future<bool> _save() {
    final original = widget.goal;
    final goal = buildGoalToSave(
      isEditing: original != null,
      original: original,
      title: _title.text.trim(),
      targetAmountCents: parseAmountCentsOrNull(_target.text)!,
      deadline: _deadline,
      now: DateTime.now(),
    );
    return original == null ? _cubit.createGoal(goal) : _cubit.updateGoal(goal);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FinanceFormPage(
      title: widget.goal == null ? l10n.addGoal : l10n.editGoal,
      saveLabel: l10n.saveGoal,
      onSave: _save,
      children: [
        FormInput(
          controller: _title,
          label: l10n.fieldTitle,
          autofocus: widget.goal == null,
          validator: requiredText(l10n.errorTitleRequired),
        ),
        const SizedBox(height: 12),
        AmountField(controller: _target),
        DatePills(
          heading: l10n.fieldDueDate,
          presets: [
            (dayFromToday(months: 3), l10n.inMonths(3)),
            (dayFromToday(months: 6), l10n.inMonths(6)),
            (dayFromToday(months: 12), l10n.inOneYear),
          ],
          date: _deadline,
          first: dayFromToday(),
          last: DateTime(2100),
          onChanged: (date) => setState(() => _deadline = date),
          onCleared: () => setState(() => _deadline = null),
        ),
      ],
    );
  }
}
