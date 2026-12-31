import 'dart:async';

import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/screens/recurring_detail_screen.dart';
import 'package:agenda/presentation/finance/screens/recurring_payment_form_screen.dart';
import 'package:agenda/presentation/finance/widgets/finance_empty_state.dart';
import 'package:agenda/presentation/finance/widgets/finance_list.dart';
import 'package:agenda/presentation/finance/widgets/recurring/recurring_payment_card.dart';
import 'package:agenda/presentation/finance/widgets/recurring/recurring_summary.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Displays the list of recurring payments, paused ones included.
///
/// Each payment shows title, amount, cycle, next due date, and an isActive
/// SwitchListTile. A swipe deletes, with undo. The FAB opens
/// [RecurringPaymentFormScreen].
///
/// Paused payments are listed here rather than hidden because this screen
/// renders the only control that can resume one.
class RecurringPaymentScreen extends StatefulWidget {
  const RecurringPaymentScreen({super.key});

  @override
  State<RecurringPaymentScreen> createState() =>
      _RecurringPaymentScreenState();
}

class _RecurringPaymentScreenState
    extends State<RecurringPaymentScreen> {
  @override
  void initState() {
    super.initState();
    context.read<RecurringPaymentCubit>().start();
  }

  // RecurringPaymentCubit is provided above MaterialApp; route inherits it.
  void _open(Widget page) => unawaited(
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)),
  );

  void _openForm() => _open(const RecurringPaymentFormScreen());

  void _delete(BuildContext context, RecurringPayment payment) {
    // Read before the row goes away: the undo outlives its context.
    final cubit = context.read<RecurringPaymentCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    unawaited(cubit.softDelete(payment.id));
    offerUndo(
      messenger,
      l10n,
      l10n.recurringDeleted,
      () => cubit.restorePayment(payment.id),
    );
  }

  Future<void> _toggle(RecurringPayment payment) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).errorSaveFailed;
    final saved = await context.read<RecurringPaymentCubit>().updatePayment(
      payment.copyWith(isActive: !payment.isActive),
    );
    if (!saved) messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  Widget _row(RecurringPayment payment, Locale locale) => RecurringPaymentCard(
    payment: payment,
    locale: locale,
    onTap: () => _open(RecurringDetailScreen(paymentId: payment.id)),
    onToggleActive: () => unawaited(_toggle(payment)),
    onDelete: () => _delete(context, payment),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);

    return BlocBuilder<RecurringPaymentCubit, RecurringPaymentState>(
      builder: (context, state) {
        return switch (state) {
          RecurringPaymentInitial() || RecurringPaymentLoading() =>
            const Center(child: CircularProgressIndicator()),
          RecurringPaymentError() =>
            Center(child: Text(l10n.errorLoadFailed)),
          RecurringPaymentLoaded(:final payments) when payments.isEmpty =>
            FinanceEmptyState(
              icon: Icons.repeat_outlined,
              heading: l10n.emptyRecurring,
              body: l10n.emptyRecurringBody,
              ctaLabel: l10n.addRecurring,
              onCta: _openForm,
            ),
          RecurringPaymentLoaded(:final payments) => FinanceList(
            addLabel: l10n.addRecurring,
            onAdd: _openForm,
            children: [
              RecurringSummary(payments: payments),
              for (final (heading, rows) in [
                (l10n.recurringIncomes, payments.where((p) => p.isIncome)),
                (l10n.recurringExpenses, payments.where((p) => !p.isIncome)),
              ])
                if (rows.isNotEmpty) ...[
                  FormHeading(heading),
                  DetailCard(children: [for (final p in rows) _row(p, locale)]),
                ],
            ],
          ),
        };
      },
    );
  }
}
