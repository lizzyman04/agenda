import 'package:agenda/domain/finance/debt/debt.dart' hide clearField;
import 'package:agenda/domain/finance/goal/savings_goal.dart' hide clearField;
import 'package:agenda/domain/tasks/priority.dart';

/// Active goals/debts to choose from, plus titles for whatever is linked.
class FinanceLinksSnapshot {
  const FinanceLinksSnapshot({
    this.activeGoals = const [],
    this.activeDebts = const [],
    this.linkedGoalTitle,
    this.linkedDebtTitle,
  });

  final List<SavingsGoal> activeGoals;
  final List<Debt> activeDebts;
  final String? linkedGoalTitle;
  final String? linkedDebtTitle;
}

/// Field values a GTD walkthrough maps onto the form. `null` text fields
/// mean "leave alone".
typedef GtdFormValues =
    ({
      String title,
      String? description,
      Priority priority,
      bool isUrgent,
      bool isImportant,
      bool isNextAction,
      DateTime? dueDate,
      String? waitingFor,
      String? gtdContext,
    });
