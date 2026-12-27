import 'package:agenda/application/finance/budget/budget_cubit.dart';
import 'package:agenda/application/finance/budget/budget_state.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/budget/budget_limit_sheet.dart';
import 'package:agenda/presentation/finance/widgets/budget/budget_progress_bar.dart';
import 'package:agenda/presentation/finance/widgets/budget/budget_total.dart';
import 'package:agenda/presentation/finance/widgets/finance_empty_state.dart';
import 'package:agenda/presentation/finance/widgets/finance_list.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// This month's limits by category. A tap sets, changes or removes one.
class BudgetOverviewScreen extends StatefulWidget {
  const BudgetOverviewScreen({super.key});

  @override
  State<BudgetOverviewScreen> createState() => _BudgetOverviewScreenState();
}

class _BudgetOverviewScreenState extends State<BudgetOverviewScreen> {
  @override
  void initState() {
    super.initState();
    context.read<BudgetCubit>().start();
  }

  Future<void> _openLimitSheet(int id, String name, int limitCents) async {
    final cubit = context.read<BudgetCubit>();

    // Saved only once the sheet has closed.
    final picked = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => BudgetLimitSheet(
        categoryName: name,
        existingLimitCents: limitCents,
      ),
    );

    if (picked == null) return;
    final now = DateTime.now();
    if (picked == 0) {
      await cubit.removeLimit(id, now.month, now.year);
    } else {
      await cubit.setLimit(id, now.month, now.year, picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);

    return BlocBuilder<BudgetCubit, BudgetState>(
      builder: (context, state) {
        return switch (state) {
          BudgetInitial() || BudgetLoading() =>
            const Center(child: CircularProgressIndicator()),
          BudgetError() =>
            Center(child: Text(l10n.errorLoadFailed)),
          BudgetLoaded(: final categories)
              when categories.isEmpty =>
            FinanceEmptyState(
              icon: Icons.donut_large_outlined,
              heading: l10n.emptyBudgets,
              body: l10n.emptyBudgetsBody,
              ctaLabel: l10n.setBudgetLimit,
              onCta: () {}, // No categories yet — inform user
            ),
          BudgetLoaded(:final budgets, :final categories) => _buildList(
            budgets,
            categories,
            l10n,
            locale,
          ),
        };
      },
    );
  }

  Widget _buildList(
    Map<int, ({int limitCents, int spentCents})> budgets,
    List<TransactionCategory> categories,
    AppLocalizations l10n,
    Locale locale,
  ) {
    String name(TransactionCategory c) => c.nameIn(locale.languageCode);
    final limited = [
      for (final c in categories)
        if ((budgets[c.id]?.limitCents ?? 0) > 0) (c, budgets[c.id]!),
    ];
    final free = [
      for (final c in categories)
        if ((budgets[c.id]?.limitCents ?? 0) == 0) c,
    ];
    return FinanceList(
      children: [
        BudgetTotal(
          spentCents: budgets.values.fold(0, (sum, b) => sum + b.spentCents),
          limitCents: budgets.values.fold(0, (sum, b) => sum + b.limitCents),
        ),
        const SizedBox(height: 10),
        if (limited.isNotEmpty)
          DetailCard(
            children: [
              for (final (category, budget) in limited)
                BudgetProgressBar(
                  categoryName: name(category),
                  spentCents: budget.spentCents,
                  limitCents: budget.limitCents,
                  locale: locale,
                  onTap:
                      () => _openLimitSheet(
                        category.id,
                        name(category),
                        budget.limitCents,
                      ),
                ),
            ],
          ),
        if (free.isNotEmpty) ...[
          TaskGroupTitle(l10n.budgetNoLimit),
          DetailCard(
            children: [
              for (final category in free)
                ListTile(
                  minTileHeight: 60,
                  title: Text(name(category)),
                  trailing: Text(
                    l10n.setBudgetLimit,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  onTap:
                      () => _openLimitSheet(category.id, name(category), 0),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
