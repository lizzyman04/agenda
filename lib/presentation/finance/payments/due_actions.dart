import 'package:agenda/application/finance/payment/payment_recorder.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/finance/recurring/ask_later.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/payment_apply.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

/// Records that all that was open of [payment] came in or went out today,
/// with undo.
Future<void> confirmDue(BuildContext context, RecurringPayment payment) async {
  final reload = context.read<RecurringPaymentCubit>().start;
  final walletId = context.read<WalletCubit>().state.lastUsedId;
  final categories = await categoriesOf(
    payment.isIncome ? TransactionType.income : TransactionType.expense,
  );
  if (!context.mounted) return;
  await applyPayment(
    context,
    AppLocalizations.of(context).paymentRecorded,
    () => getIt<PaymentRecorder>().payRecurring(payment.id, (
      amountCents: payment.remainingCents,
      date: dayFromToday(),
      categoryId: categoryFor(payment, categories) ?? otherIn(categories),
      walletId: walletId,
    )),
    reload,
  );
}

/// Asks about [payment] again later, and says when.
Future<void> putOffDue(BuildContext context, RecurringPayment payment) {
  final l10n = AppLocalizations.of(context);
  final now = DateTime.now();
  final again = askLater(now);
  return applyPayment(
    context,
    again.day == now.day
        ? l10n.dueAskAgainAt(DateFormat.Hm(l10n.localeName).format(again))
        : l10n.dueAskTomorrow,
    () => getIt<PaymentRecorder>().notYet(payment.id, now),
    context.read<RecurringPaymentCubit>().start,
  );
}
