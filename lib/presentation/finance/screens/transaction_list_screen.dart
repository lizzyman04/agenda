import 'dart:async';
import 'dart:collection';

import 'package:agenda/application/finance/transaction/transaction_cubit.dart';
import 'package:agenda/application/finance/transaction/transaction_state.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/screens/transaction_form_screen.dart';
import 'package:agenda/presentation/finance/widgets/finance_empty_state.dart';
import 'package:agenda/presentation/finance/widgets/finance_list.dart';
import 'package:agenda/presentation/finance/widgets/transaction/transaction_day.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Every transaction, by day and newest first. A swipe deletes, with undo.
class TransactionListScreen extends StatefulWidget {
  const TransactionListScreen({super.key});

  @override
  State<TransactionListScreen> createState() => _TransactionListScreenState();
}

class _TransactionListScreenState extends State<TransactionListScreen> {
  /// Null shows both types.
  TransactionType? _type;

  @override
  void initState() {
    super.initState();
    context.read<TransactionCubit>().start();
  }

  void _openForm({Transaction? transaction}) {
    // TransactionCubit is provided above MaterialApp, so the pushed route
    // inherits it directly — no per-route BlocProvider.value needed.
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TransactionFormScreen(transaction: transaction),
      ),
    );
  }

  void _handleDelete(Transaction tx) {
    final cubit = context.read<TransactionCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    unawaited(cubit.softDelete(tx.id));
    offerUndo(
      messenger,
      l10n,
      l10n.transactionDeleted,
      () => cubit.restoreTransaction(tx.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<TransactionCubit, TransactionState>(
      builder: (context, state) {
        return switch (state) {
          TransactionInitial() || TransactionLoading() =>
            const Center(child: CircularProgressIndicator()),
          TransactionError() =>
            Center(child: Text(l10n.errorLoadFailed)),
          TransactionLoaded(:final transactions)
              when transactions.isEmpty =>
            FinanceEmptyState(
              icon: Icons.receipt_long_outlined,
              heading: l10n.emptyTransactions,
              body: l10n.emptyTransactionsBody,
              ctaLabel: l10n.addTransaction,
              onCta: _openForm,
            ),
          TransactionLoaded(:final transactions, :final categories) =>
            _buildList(transactions, categories, l10n),
        };
      },
    );
  }

  Widget _buildList(
    List<Transaction> transactions,
    List<TransactionCategory> categories,
    AppLocalizations l10n,
  ) {
    final categoryById = {for (final c in categories) c.id: c};
    final days = SplayTreeMap<DateTime, List<Transaction>>(
      (a, b) => b.compareTo(a),
    );
    for (final tx in transactions) {
      if (_type != null && tx.type != _type) continue;
      days.putIfAbsent(DateUtils.dateOnly(tx.date), () => []).add(tx);
    }
    return FinanceList(
      addLabel: l10n.addTransaction,
      onAdd: _openForm,
      children: [
        ViewSwitcher<TransactionType?>(
          options: {
            null: l10n.transactionsAll,
            TransactionType.income: l10n.transactionsIncome,
            TransactionType.expense: l10n.transactionsExpenses,
          },
          selected: _type,
          onSelected: (type) => setState(() => _type = type),
        ),
        if (days.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              l10n.transactionsNoneOfType,
              textAlign: TextAlign.center,
            ),
          ),
        for (final MapEntry(key: day, value: list) in days.entries)
          TransactionDay(
            day: day,
            transactions: list,
            categories: categoryById,
            onDelete: _handleDelete,
            onOpen: (tx) => _openForm(transaction: tx),
          ),
      ],
    );
  }
}
