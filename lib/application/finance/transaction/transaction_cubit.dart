import 'dart:async';

import 'package:agenda/application/finance/transaction/transaction_state.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Owns the list of financial transactions.
///
/// Subscribes to TransactionRepository.watchChanges() — reloads automatically
/// whenever the Isar collection changes (T-03-03-05).
///
/// Factory (not singleton) — a fresh instance per screen.
@injectable
class TransactionCubit extends Cubit<TransactionState> {
  TransactionCubit(this._repository, this._categoryRepository)
      : super(const TransactionInitial());

  final TransactionRepository _repository;
  final TransactionCategoryRepository _categoryRepository;
  StreamSubscription<void>? _watchSubscription;

  /// Categories used to resolve each transaction's categoryId to a label.
  List<TransactionCategory> _categories = const [];

  /// Subscribes to collection changes and loads the initial list.
  ///
  /// Call once from the transaction list screen's initState.
  Future<void> start() async {
    // Categories are seeded at migration time and change infrequently, and
    // TransactionCategoryRepository is explicitly non-reactive (see its
    // interface doc) — so one load per cubit lifetime is correct and
    // _reload() must not re-query them on every transaction change.
    final catResult = await _categoryRepository.getAll();
    if (catResult is Success<List<TransactionCategory>>) {
      _categories = catResult.value;
    }
    // On Err, _categories stays empty: a category-lookup failure degrades to
    // the '#<id>' fallback and must never blank the transaction list.

    // The list opens as a page many times; keep one subscription.
    await _watchSubscription?.cancel();
    _watchSubscription = _repository.watchChanges().listen((_) async {
      await _reload();
    });
    await _reload();
  }

  /// Creates a new transaction.
  ///
  /// The watchChanges() stream fires automatically after the write,
  /// triggering _reload() via the listener.
  Future<void> createTransaction(Transaction transaction) async {
    final result = await _repository.createTransaction(transaction);
    if (result is Err<Transaction>) {
      emit(TransactionError(result.failure));
    }
    // watchChanges() fires reload automatically
  }

  /// Updates an existing transaction.
  Future<void> updateTransaction(Transaction transaction) async {
    final result = await _repository.updateTransaction(transaction);
    if (result is Err<Transaction>) {
      emit(TransactionError(result.failure));
    }
    // watchChanges() fires reload automatically
  }

  /// Soft-deletes a transaction by id.
  ///
  /// The watchChanges() stream fires automatically after the write.
  Future<void> softDelete(int id) async {
    final result = await _repository.softDelete(id);
    if (result is Err<Transaction>) {
      emit(TransactionError(result.failure));
    }
    // watchChanges() fires reload automatically
  }

  /// Restores a soft-deleted transaction by clearing its deletedAt field.
  ///
  /// Used by the undo snackbar action after a swipe-to-delete.
  Future<void> restoreTransaction(int id) async {
    final getResult = await _repository.getTransaction(id);
    final Transaction tx;
    switch (getResult) {
      case Err<Transaction>():
        // Transaction not found — silently ignore (already
        // permanently deleted).
        return;
      case Success<Transaction>(:final value):
        tx = value;
    }
    // Clear deletedAt to restore the transaction.
    final restored = tx.copyWith(deletedAt: null, updatedAt: DateTime.now());
    final result = await _repository.updateTransaction(restored);
    if (result is Err<Transaction>) {
      emit(TransactionError(result.failure));
    }
    // watchChanges() fires reload automatically
  }

  // --- Private ---

  Future<void> _reload() async {
    if (isClosed) return;

    final result = await _repository.getTransactions();

    if (isClosed) return;

    switch (result) {
      case Success<List<Transaction>>(:final value):
        emit(TransactionLoaded(transactions: value, categories: _categories));
      case Err<List<Transaction>>(:final failure):
        emit(TransactionError(failure));
    }
  }

  @override
  Future<void> close() async {
    await _watchSubscription?.cancel();
    return super.close();
  }
}
