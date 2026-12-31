import 'package:agenda/application/finance/budget/budget_cubit.dart';
import 'package:agenda/application/finance/dashboard/home_dashboard_cubit.dart';
import 'package:agenda/application/finance/debt/debt_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/transaction/transaction_cubit.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/notifications/auto_start_cubit.dart';
import 'package:agenda/application/notifications/reminder_access_cubit.dart';
import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/application/shared/appearance/appearance_cubit.dart';
import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/application/shared/hide_amounts/hide_amounts_cubit.dart';
import 'package:agenda/application/shared/locale/locale_cubit.dart';
import 'package:agenda/application/shared/locale/locale_state.dart';
import 'package:agenda/application/tasks/calendar/calendar_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/today/today_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/domain/notifications/notification_reconciler.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/lock/widgets/lock_gate.dart';
import 'package:agenda/presentation/onboarding/widgets/onboarding_gate.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/shell/app_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AgendaApp extends StatelessWidget {
  const AgendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Finance cubits are provided ABOVE MaterialApp (above the
    // Navigator) so that every pushed route inherits them. Providers
    // placed in MaterialApp.home sit below the Navigator and are NOT
    // visible to pushed routes — re-providing them per-route via
    // BlocProvider.value duplicated a single instance across two live
    // InheritedProviders and triggered a `_dependents.isEmpty`
    // framework assertion.
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocaleCubit>(create: (_) => getIt<LocaleCubit>()),
        BlocProvider<AppearanceCubit>(
          create: (_) => getIt<AppearanceCubit>(),
        ),
        BlocProvider<HideAmountsCubit>(
          create: (_) => getIt<HideAmountsCubit>(),
        ),
        BlocProvider<DailyQuoteCubit>(create: (_) => getIt<DailyQuoteCubit>()),
        BlocProvider<FeatureIntroCubit>(
          create: (_) => getIt<FeatureIntroCubit>(),
        ),
        BlocProvider<AutoStartCubit>(
          create: (_) => getIt<AutoStartCubit>()..start().ignore(),
        ),
        BlocProvider<ReminderAccessCubit>(
          create: (_) => getIt<ReminderAccessCubit>(),
        ),
        BlocProvider<CurrencyCubit>(create: (_) => getIt<CurrencyCubit>()),
        // `.value`: the app-wide lock singleton must never be closed by a
        // provider. Its state is seeded synchronously, so the first frame
        // already knows whether to lock (SC-1).
        BlocProvider<AppLockCubit>.value(value: getIt<AppLockCubit>()),
        BlocProvider<TransactionCubit>(
          create: (_) => getIt<TransactionCubit>(),
        ),
        BlocProvider<BudgetCubit>(create: (_) => getIt<BudgetCubit>()),
        BlocProvider<GoalListCubit>(create: (_) => getIt<GoalListCubit>()),
        BlocProvider<WalletCubit>(create: (_) => getIt<WalletCubit>()),
        BlocProvider<DebtCubit>(create: (_) => getIt<DebtCubit>()),
        BlocProvider<RecurringPaymentCubit>(
          create: (_) => getIt<RecurringPaymentCubit>(),
        ),
        BlocProvider<HomeDashboardCubit>(
          create: (_) => getIt<HomeDashboardCubit>(),
        ),
      ],
      // A language change refreshes the text of already-scheduled
      // notifications (Pitfall 9).
      child: BlocListener<LocaleCubit, LocaleState>(
        listenWhen: (previous, current) => previous.locale != current.locale,
        listener:
            (context, state) => getIt<NotificationReconciler>()
                .requestReconcile(ReconcileReason.localeChange),
        child: BlocBuilder<LocaleCubit, LocaleState>(
          builder: (context, localeState) {
            return MaterialApp(
              title: 'AGENDA',
              locale: localeState.locale,
              supportedLocales: LocaleCubit.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              theme: AgendaTheme.light,
              darkTheme: AgendaTheme.dark,
              themeMode: context.watch<AppearanceCubit>().state,
              // The lock layer sits above the app Navigator, so no route,
              // dialog or sheet can draw over it (DATA-05).
              builder:
                  (context, child) => AmountVisibility(
                    hidden: context.watch<HideAmountsCubit>().state,
                    currencySymbol: context.watch<CurrencyCubit>().state.symbol,
                    currencyAfter: context.watch<CurrencyCubit>().state.after,
                    onToggle: context.read<HideAmountsCubit>().toggle,
                    child: LockGate(child: child!),
                  ),
              // The task cubits are created only after the privacy
              // statement is accepted (UX-03), so no Isar-backed cubit
              // starts under the first-launch screen.
              home: OnboardingGate(
                child: MultiBlocProvider(
                  providers: [
                    BlocProvider<TaskListCubit>(
                      create: (_) => getIt<TaskListCubit>(),
                    ),
                    BlocProvider<CalendarCubit>(
                      create: (_) => getIt<CalendarCubit>(),
                    ),
                    BlocProvider<TodayCubit>(
                      create: (_) => getIt<TodayCubit>(),
                    ),
                  ],
                  child: const AppShell(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
