import 'dart:async';

import 'package:agenda/application/finance/dashboard/home_dashboard_cubit.dart';
import 'package:agenda/application/finance/dashboard/home_dashboard_state.dart';
import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/application/tasks/today/today_cubit.dart';
import 'package:agenda/application/tasks/today/today_state.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/screens/finance_section_screen.dart';
import 'package:agenda/presentation/notifications/widgets/reminder_access_card.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/today/widgets/due_card.dart';
import 'package:agenda/presentation/today/widgets/money_strip.dart';
import 'package:agenda/presentation/today/widgets/near_goals.dart';
import 'package:agenda/presentation/today/widgets/today_board.dart';
import 'package:agenda/presentation/today/widgets/today_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The Hoje tab: the day's tasks, the balance and what is due (UX-05).
class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    unawaited(context.read<TodayCubit>().start());
    unawaited(context.read<HomeDashboardCubit>().start());
    unawaited(context.read<RecurringPaymentCubit>().start());
    unawaited(context.read<GoalListCubit>().start());
    unawaited(context.read<WalletCubit>().start());
    // The app may come back on another day.
    _lifecycle = AppLifecycleListener(
      onResume: () => unawaited(context.read<TodayCubit>().reload()),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<TodayCubit>().state;
    final money = context.watch<HomeDashboardCubit>().state;
    final payments = context.watch<RecurringPaymentCubit>().state;
    final day = state is TodayLoaded ? state.day : DateTime.now();
    final entries =
        payments is RecurringPaymentLoaded
            ? payments.payments
            : const <RecurringPayment>[];
    final due = MoneyStrip.dueBy(day, entries);
    final asks = [
      for (final p in due)
        if (p.asksAt(day)) p,
    ];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
          children: [
            TodayHeader(
              day: day,
              plan: state is TodayLoaded ? state.plan : null,
            ),
            const ReminderAccessCard(),
            const SizedBox(height: 12),
            MoneyStrip(
              balanceCents:
                  money is HomeDashboardLoaded ? money.balanceCents : null,
              due: [
                for (final p in due)
                  if (!asks.contains(p)) p,
              ],
              today: day,
              below:
                  (ink) =>
                      NearGoals(today: day, payments: entries, ink: ink),
              onBalance: () => appTab.value = AppTab.finance,
              onDue:
                  () => FinanceSectionScreen.open(
                    Navigator.of(context),
                    FinanceSection.recurring,
                  ),
            ),
            for (final p in asks)
              DueCard(key: ValueKey(p.id), payment: p, today: day),
            const SizedBox(height: 8),
            switch (state) {
              TodayLoading() => const Padding(
                padding: EdgeInsets.all(48),
                child: Center(child: CircularProgressIndicator()),
              ),
              TodayError() => Padding(
                padding: const EdgeInsets.all(8),
                child: Text(l10n.errorLoadFailed),
              ),
              TodayLoaded(:final plan) => TodayBoard(
                plan: plan,
                onOpen: (item) => openItem(context, item),
                onToggle: (item) => toggleTask(context, item),
                onAdd: (size) => unawaited(fillSlot(context, size)),
              ),
            },
          ],
        ),
      ),
    );
  }
}
