import 'dart:async';

import 'package:agenda/application/finance/dashboard/dashboard_aggregator.dart';
import 'package:agenda/application/finance/dashboard/home_dashboard_state.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/recurring/month_estimate.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Orchestrates finance dashboard reloads: fetches repository data, then
/// delegates D-07/D-08/D-09 aggregation math to `dashboard_aggregator.dart`.
///
/// Reloads when transactions, goals or debts change: net worth reads all
/// three. No N+1 Isar queries (T-03-03-01).
///
/// Factory (not singleton) — one per home dashboard screen.
@injectable
class HomeDashboardCubit extends Cubit<HomeDashboardState> {
  HomeDashboardCubit(
    this._transactionRepository,
    this._goalRepository,
    this._debtRepository,
    this._categoryRepository,
    this._recurringRepository,
  ) : super(const HomeDashboardInitial());

  final TransactionRepository _transactionRepository;
  final GoalRepository _goalRepository;
  final DebtRepository _debtRepository;
  final TransactionCategoryRepository _categoryRepository;
  final RecurringPaymentRepository _recurringRepository;

  final List<StreamSubscription<void>> _watchSubs = [];
  int _lastReload = 0;
  DateTime _selectedMonth = DateTime.now();

  /// Subscribes to changes and loads the initial dashboard data.
  ///
  /// Idempotent — rebuilding the dashboard tab only reloads, it never opens
  /// more watch subscriptions that would leak the first ones.
  Future<void> start() async {
    if (_watchSubs.isEmpty) {
      for (final changes in [
        _transactionRepository.watchChanges(),
        _goalRepository.watchChanges(),
        _debtRepository.watchChanges(),
        _recurringRepository.watchChanges(),
      ]) {
        _watchSubs.add(changes.listen((_) async => _reload()));
      }
    }
    await _reload();
  }

  /// Switches the chart to [month] and re-computes categorySpend (D-10).
  Future<void> selectMonth(DateTime month) async {
    _selectedMonth = DateTime(month.year, month.month);
    await _reload();
  }

  /// Loads repository data, delegates aggregation to dashboard_aggregator.dart
  /// (D-07/D-08/D-09), then emits [HomeDashboardLoaded].
  Future<void> _reload() async {
    if (isClosed) return;
    final reload = ++_lastReload;

    // Uncapped on purpose. Everything this cubit produces is a
    // TOTAL, never a display list, so it must see every non-deleted row.
    // The capped read (getTransactions) keeps only the newest 500 — summing
    // that yields a silently WRONG balance rather than an obviously missing
    // one, which is exactly how the original defect stayed invisible.
    // Do not "optimise" this back to the capped query.
    final txResult =
        await _transactionRepository.getAllTransactionsForAggregates();
    if (isClosed) return;
    final allTx = _unwrap(txResult);
    if (allTx == null) return;

    final balance = computeBalance(allTx);

    // Active goals; tagged-tx amounts are computed from allTx (no N+1)
    final goalsResult = await _goalRepository.getActiveGoals();
    if (isClosed) return;
    final goals = _unwrap(goalsResult);
    if (goals == null) return;

    final taggedByGoal = computeTaggedByGoal(allTx);
    final goalsSavedTotal = computeGoalsSavedTotal(goals, taggedByGoal);

    final debtsResult = await _debtRepository.getDebts();
    if (isClosed) return;
    final debts = _unwrap(debtsResult);
    if (debts == null) return;

    final debtTotal = computeDebtTotal(debts);
    final netWorth = computeNetWorth(
      balanceCents: balance,
      goalsSavedTotalCents: goalsSavedTotal,
      debtTotalCents: debtTotal,
    );

    final categorySpend = computeCategorySpend(
      allTx,
      year: _selectedMonth.year,
      month: _selectedMonth.month,
    );

    final recurring = _unwrap(await _recurringRepository.getPayments());
    if (isClosed || recurring == null) return;

    // Category labels for chart display
    final catResult = await _categoryRepository.getAll();
    if (isClosed) return;
    final categories = _unwrap(catResult);
    if (categories == null) return;

    // A newer reload is running and has read fresher data.
    if (reload != _lastReload) return;

    emit(HomeDashboardLoaded(
      balanceCents: balance,
      netWorthCents: netWorth,
      estimate: estimateMonth(recurring, DateTime.now()),
      selectedMonth: _selectedMonth,
      categorySpend: categorySpend,
      categories: categories,
    ));
  }

  /// Unwraps a list [result], emitting [HomeDashboardError] and returning
  /// null when it failed — callers `return` on null.
  ///
  /// The shared error path of the reads in `_reload`.
  List<T>? _unwrap<T>(Result<List<T>> result) {
    switch (result) {
      case Err<List<T>>(:final failure):
        emit(HomeDashboardError(failure));
        return null;
      case Success<List<T>>(:final value):
        return value;
    }
  }

  @override
  Future<void> close() async {
    for (final sub in _watchSubs) {
      await sub.cancel();
    }
    return super.close();
  }
}
