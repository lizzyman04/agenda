import 'dart:async';

import 'package:agenda/application/finance/dashboard/home_dashboard_cubit.dart';
import 'package:agenda/application/finance/dashboard/home_dashboard_state.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/application/tasks/day_planner/day_planner_cubit.dart';
import 'package:agenda/application/tasks/day_planner/day_planner_state.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/today/today_cubit.dart';
import 'package:agenda/application/tasks/today/today_state.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/screens/finance_section_screen.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/today/widgets/moment_quote.dart';
import 'package:agenda/presentation/today/widgets/money_strip.dart';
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
    // The app may come back on another day.
    _lifecycle = AppLifecycleListener(
      onResume: () {
        unawaited(context.read<TodayCubit>().reload());
        // The quote follows the hour.
        setState(() {});
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _toggle(Item item) {
    final tasks = context.read<TaskListCubit>();
    unawaited(
      item.isCompleted
          ? tasks.updateItem(
            item.copyWith(isCompleted: false, completedAt: null),
          )
          : tasks.completeItem(item),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<TodayCubit>().state;
    final money = context.watch<HomeDashboardCubit>().state;
    final payments = context.watch<RecurringPaymentCubit>().state;
    final day = state is TodayLoaded ? state.day : DateTime.now();
    return BlocListener<DayPlannerCubit, DayPlannerState>(
      listener:
          (context, plan) =>
              unawaited(context.read<TodayCubit>().usePlan(plan)),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
            children: [
              TodayHeader(
                day: day,
                plan: state is TodayLoaded ? state.plan : null,
              ),
              MomentQuote(now: DateTime.now()),
              const SizedBox(height: 12),
              MoneyStrip(
                balanceCents:
                    money is HomeDashboardLoaded ? money.balanceCents : null,
                due: MoneyStrip.dueBy(
                  day,
                  payments is RecurringPaymentLoaded
                      ? payments.payments
                      : const [],
                ),
                today: day,
                onBalance: () => appTab.value = AppTab.finance,
                onDue:
                    () => FinanceSectionScreen.open(
                      Navigator.of(context),
                      FinanceSection.recurring,
                    ),
              ),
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
                  onToggle: _toggle,
                  onAdd:
                      (size) =>
                          openTaskForm(context, draft: todayDraft(size: size)),
                ),
              },
            ],
          ),
        ),
      ),
    );
  }
}
