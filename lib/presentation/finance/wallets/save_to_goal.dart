import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/application/finance/wallet/money_mover.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/goal/savings_goal_contribution.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/presentation/finance/payments/payment_apply.dart';

/// Takes money from a wallet into the goal [goalId].
Future<PaymentUndo?> saveToGoal(
  int goalId,
  String title,
  int? walletId,
  int amountCents,
  DateTime date,
) async {
  final categories = await categoriesOf(TransactionType.expense);
  final categoryId = otherIn(categories) ?? categories.firstOrNull?.id;
  if (categoryId == null) return null;
  return getIt<MoneyMover>().toGoal(
    goalId: goalId,
    title: title,
    walletId: walletId,
    amountCents: amountCents,
    date: date,
    categoryId: categoryId,
  );
}

/// The same for a [contribution] typed on the page of [goal].
Future<PaymentUndo?> saveContribution(
  SavingsGoal goal,
  SavingsGoalContribution contribution,
  int walletId,
) => saveToGoal(
  goal.id,
  contribution.note ?? goal.title,
  walletId,
  contribution.amountCents,
  contribution.date,
);
