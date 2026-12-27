import 'dart:async';

import 'package:agenda/application/finance/debt/debt_state.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Owns the list of debts (to pay and to receive).
///
/// Subscribes to DebtRepository.watchChanges() — reloads automatically
/// whenever the DebtModel collection changes.
///
/// Factory (not singleton) — a fresh instance per debt screen.
@injectable
class DebtCubit extends Cubit<DebtState> {
  DebtCubit(this._repository, this._transactions) : super(const DebtInitial());

  final DebtRepository _repository;
  final TransactionRepository _transactions;
  StreamSubscription<void>? _watchSubscription;

  /// Subscribes to collection changes and loads the initial list.
  Future<void> start() async {
    // The list opens as a page many times; keep one subscription.
    await _watchSubscription?.cancel();
    _watchSubscription = _repository.watchChanges().listen((_) async {
      await _reload();
    });
    await _reload();
  }

  /// Creates a new debt.
  Future<bool> createDebt(Debt debt) async =>
      await _repository.createDebt(debt) is Success<Debt>;

  /// Updates an existing debt.
  Future<bool> updateDebt(Debt debt) async =>
      await _repository.updateDebt(debt) is Success<Debt>;

  /// Toggles the paid status for the debt with [id].
  ///
  /// Opening it again takes back the last payment, and its transaction.
  ///
  /// After toggling, triggers a reload to reflect the updated state.
  Future<void> togglePaid(int id) async {
    final paid = switch (state) {
      DebtLoaded(:final debts) => debts.where((d) => d.id == id && d.isPaid),
      _ => const <Debt>[],
    };
    final linked = paid.firstOrNull?.payments.lastOrNull?.transactionId;
    final result = await _repository.togglePaid(id);
    if (result is Err<Debt>) {
      emit(DebtError(result.failure));
      return;
    }
    if (linked != null) await _transactions.softDelete(linked);
    // Explicitly reload to get fresh list state
    await _reload();
  }

  /// Soft-deletes a debt by id.
  Future<void> softDelete(int id) async {
    final result = await _repository.softDelete(id);
    if (result is Err<Debt>) {
      emit(DebtError(result.failure));
    }
    // watchChanges() fires reload automatically
  }

  /// Restores a soft-deleted debt by clearing its deletedAt field.
  ///
  /// Used by the undo snackbar action after a swipe-to-delete. Mirrors
  /// TransactionCubit.restoreTransaction: no repository-level restore
  /// method exists, so the restore is composed from getDebt + updateDebt.
  Future<void> restoreDebt(int id) async {
    final getResult = await _repository.getDebt(id);
    final Debt debt;
    switch (getResult) {
      case Err<Debt>():
        // Debt not found — silently ignore (already permanently deleted).
        return;
      case Success<Debt>(:final value):
        debt = value;
    }
    // Debt.copyWith defaults deletedAt to the clearField sentinel, so an
    // explicit null genuinely clears the tombstone instead of reading as
    // "not provided".
    final restored = debt.copyWith(deletedAt: null, updatedAt: DateTime.now());
    final result = await _repository.updateDebt(restored);

    // The cubit can be closed while the two awaits above are in flight —
    // the undo snackbar outlives the screen that owns this cubit.
    if (isClosed) return;

    if (result is Err<Debt>) {
      emit(DebtError(result.failure));
      return;
    }
    // Explicitly reload, matching togglePaid — this cubit does not trust
    // watchChanges() alone for state the user is waiting to see.
    await _reload();
  }

  // --- Private ---

  Future<void> _reload() async {
    if (isClosed) return;

    final result = await _repository.getDebts();

    if (isClosed) return;

    switch (result) {
      case Success<List<Debt>>(:final value):
        emit(DebtLoaded(debts: value));
      case Err<List<Debt>>(:final failure):
        emit(DebtError(failure));
    }
  }

  @override
  Future<void> close() async {
    await _watchSubscription?.cancel();
    return super.close();
  }
}
