import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Goals extends Mock implements GoalRepository {}

class _Transactions extends Mock implements TransactionRepository {}

void main() {
  test('the list adds up the transactions linked to each goal', () async {
    final now = DateTime(2026, 12);
    final goals = _Goals();
    final transactions = _Transactions();
    when(goals.watchChanges).thenAnswer((_) => const Stream.empty());
    when(transactions.watchChanges).thenAnswer((_) => const Stream.empty());
    when(goals.getActiveGoals).thenAnswer(
      (_) async => Success([
        SavingsGoal(
          id: 3,
          title: 'Viagem',
          targetAmountCents: 1000,
          contributions: const [],
          isCompleted: false,
          createdAt: now,
          updatedAt: now,
        ),
      ]),
    );
    when(() => transactions.getByLinkedGoal(3)).thenAnswer(
      (_) async => Success([
        for (final cents in [200, 300])
          Transaction(
            id: cents,
            type: TransactionType.expense,
            amountCents: cents,
            categoryId: 1,
            date: now,
            createdAt: now,
            updatedAt: now,
          ),
      ]),
    );
    final cubit = GoalListCubit(goals, transactions);
    addTearDown(cubit.close);
    await cubit.start();
    expect((cubit.state as GoalListLoaded).taggedCents, {3: 500});
  });
}
