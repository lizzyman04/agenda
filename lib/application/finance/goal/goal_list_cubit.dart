import 'dart:async';

import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Manages the list of all active savings goals.
///
/// Subscribes to GoalRepository.watchChanges() — reloads automatically
/// whenever the SavingsGoalModel collection changes.
///
/// Factory (not singleton) — a fresh instance per goal list screen.
@injectable
class GoalListCubit extends Cubit<GoalListState> {
  GoalListCubit(this._goalRepository, this._transactionRepository)
    : super(const GoalListInitial());

  final GoalRepository _goalRepository;
  final TransactionRepository _transactionRepository;
  StreamSubscription<void>? _watchSubscription;
  StreamSubscription<void>? _transactionSubscription;

  /// Subscribes to collection changes and loads the initial list.
  Future<void> start() async {
    // The list opens as a page many times; keep one subscription.
    await _watchSubscription?.cancel();
    await _transactionSubscription?.cancel();
    _transactionSubscription = _transactionRepository.watchChanges().listen(
      (_) => unawaited(_reload()),
    );
    _watchSubscription = _goalRepository.watchChanges().listen((_) async {
      await _reload();
    });
    await _reload();
  }

  // --- Private ---

  Future<void> _reload() async {
    if (isClosed) return;

    final result = await _goalRepository.getActiveGoals();

    if (isClosed) return;

    switch (result) {
      case Success<List<SavingsGoal>>(:final value):
        final tagged = await _taggedCents(value);
        if (isClosed) return;
        emit(GoalListLoaded(goals: value, taggedCents: tagged));
      case Err<List<SavingsGoal>>(:final failure):
        emit(GoalListError(failure));
    }
  }

  /// Zero for a goal whose transactions cannot be read, so the list still
  /// opens.
  Future<Map<int, int>> _taggedCents(List<SavingsGoal> goals) async => {
    for (final goal in goals)
      goal.id: switch (await _transactionRepository.getByLinkedGoal(goal.id)) {
        Success<List<Transaction>>(:final value) => value.fold(
          0,
          (sum, tx) => sum + tx.amountCents,
        ),
        Err<List<Transaction>>() => 0,
      },
  };

  @override
  Future<void> close() async {
    await _watchSubscription?.cancel();
    await _transactionSubscription?.cancel();
    return super.close();
  }
}
