import 'package:agenda/app.dart';
import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/failures/failure.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/budget/budget.dart';
import 'package:agenda/domain/finance/budget/budget_repository.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/goal/savings_goal_contribution.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/domain/finance/wallet/wallet_repository.dart';
import 'package:agenda/domain/notifications/local_notification_gateway.dart';
import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/screens/finance_overview_screen.dart';
import 'package:agenda/presentation/finance/screens/finance_section_screen.dart';
import 'package:agenda/presentation/finance/screens/transaction_form_screen.dart';
import 'package:agenda/presentation/lock/screens/lock_screen.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/tasks/form/screens/task_form_screen.dart';
import 'package:agenda/presentation/tasks/tasks_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'infrastructure/notifications/fake_notification_gateway.dart';
import 'support/lock_fakes.dart';

/// Stub repository that never touches Isar.
///
/// Used in widget tests so the full app shell can render without requiring
/// the native Isar binary (libisar.so) which is unavailable in VM test mode.
class _StubItemRepository implements ItemRepository {
  @override
  AsyncResult<Item> createItem(Item item) async =>
      Success(item.copyWith(id: 1));

  @override
  AsyncResult<Item> getItem(int id) async => const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<List<Item>> getItemsByType(ItemType type) async =>
      const Success([]);

  @override
  AsyncResult<List<Item>> getSubtasks(int projectId) async => const Success([]);

  @override
  AsyncResult<Item> updateItem(Item item) async => Success(item);

  @override
  AsyncResult<Item> softDelete(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<Item> restoreItem(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<List<Item>> searchByTitle(String query) async =>
      const Success([]);

  @override
  AsyncResult<List<Item>> filterItems({
    ItemType? type,
    EisenhowerQuadrant? quadrant,
    String? gtdContext,
    DateTime? dueDateFrom,
    DateTime? dueDateTo,
    int? parentId,
    bool showCompleted = false,
  }) async => const Success([]);

  @override
  AsyncResult<List<Item>> getRemindableItems({
    required DateTime from,
    required int limit,
  }) async => const Success(<Item>[]);

  @override
  AsyncResult<List<Item>> getItemsDueInWindow({
    required DateTime from,
    required DateTime toExclusive,
  }) async => const Success(<Item>[]);

  @override
  AsyncResult<List<Item>> getCalendarItems({
    required DateTime from,
    required DateTime toExclusive,
  }) async => const Success(<Item>[]);

  @override
  AsyncResult<(int, int)> getSubtaskCounts(int projectId) async =>
      const Success((0, 0));

  @override
  Stream<void> watchChanges() => const Stream.empty();

  @override
  AsyncResult<List<String>> getDistinctGtdContexts() async => const Success([]);
}

/// Stub finance repositories that never touch Isar.
///
/// The home shell uses an [IndexedStack], so every tab, the finance overview
/// included, mounts eagerly on first frame. Each finance
/// cubit calls into its repository on `start()`, which would otherwise hit the
/// uninitialised `IsarService` in VM test mode. List/stream reads return empty
/// so the dashboard settles into a loaded (empty) state; single-entity writes
/// return a stub error since they are never invoked during a smoke render.
class _StubTransactionRepository implements TransactionRepository {
  @override
  AsyncResult<Transaction> createTransaction(Transaction transaction) async =>
      const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<Transaction> getTransaction(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<List<Transaction>> getTransactions() async => const Success([]);

  @override
  AsyncResult<List<Transaction>> getAllTransactionsForAggregates() async =>
      const Success([]);

  @override
  AsyncResult<List<Transaction>> getByMonth(int month, int year) async =>
      const Success([]);

  @override
  AsyncResult<List<Transaction>> getByLinkedGoal(int goalId) async =>
      const Success([]);

  @override
  AsyncResult<Transaction> updateTransaction(Transaction transaction) async =>
      Success(transaction);

  @override
  AsyncResult<Transaction> softDelete(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  Stream<void> watchChanges() => const Stream.empty();
}

class _StubBudgetRepository implements BudgetRepository {
  @override
  AsyncResult<Budget?> getForCategory(
    int categoryId,
    int month,
    int year,
  ) async => const Success(null);

  @override
  AsyncResult<List<Budget>> getForMonth(int month, int year) async =>
      const Success([]);

  @override
  AsyncResult<Budget> setLimit(
    int categoryId,
    int month,
    int year,
    int limitCents,
  ) async => const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<void> delete(int categoryId, int month, int year) async =>
      const Success(null);

  @override
  Stream<void> watchChanges() => const Stream.empty();
}

class _StubWalletRepository implements WalletRepository {
  @override
  AsyncResult<List<Wallet>> getWallets() async => const Success([]);

  @override
  AsyncResult<Wallet> saveWallet(Wallet wallet) async => Success(wallet);

  @override
  Stream<void> watchChanges() => const Stream.empty();
}

class _StubGoalRepository implements GoalRepository {
  @override
  AsyncResult<SavingsGoal> createGoal(SavingsGoal goal) async => Success(goal);

  @override
  AsyncResult<SavingsGoal> getGoal(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<List<SavingsGoal>> getActiveGoals() async => const Success([]);

  @override
  AsyncResult<SavingsGoal> updateGoal(SavingsGoal goal) async => Success(goal);

  @override
  AsyncResult<SavingsGoal> addContribution(
    int goalId,
    SavingsGoalContribution contribution,
  ) async => const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<SavingsGoal> softDelete(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  Stream<void> watchChanges() => const Stream.empty();
}

class _StubDebtRepository implements DebtRepository {
  @override
  AsyncResult<Debt> createDebt(Debt debt) async => Success(debt);

  @override
  AsyncResult<Debt> getDebt(int id) async => const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<List<Debt>> getDebts() async => const Success([]);

  @override
  AsyncResult<Debt> updateDebt(Debt debt) async => Success(debt);

  @override
  AsyncResult<Debt> togglePaid(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<Debt> softDelete(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  Stream<void> watchChanges() => const Stream.empty();
}

class _StubRecurringPaymentRepository implements RecurringPaymentRepository {
  @override
  AsyncResult<RecurringPayment> createPayment(
    RecurringPayment payment,
  ) async => Success(payment);

  @override
  AsyncResult<RecurringPayment> getPayment(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  AsyncResult<List<RecurringPayment>> getPayments() async => const Success([]);

  @override
  AsyncResult<RecurringPayment> updatePayment(
    RecurringPayment payment,
  ) async => Success(payment);

  @override
  AsyncResult<RecurringPayment> softDelete(int id) async =>
      const Err(DatabaseFailure('stub'));

  @override
  Stream<void> watchChanges() => const Stream.empty();
}

class _StubTransactionCategoryRepository
    implements TransactionCategoryRepository {
  @override
  AsyncResult<List<TransactionCategory>> getAll() async => const Success([]);

  @override
  AsyncResult<List<TransactionCategory>> getByType(
    TransactionType type,
  ) async => const Success([]);

  @override
  AsyncResult<TransactionCategory> create(TransactionCategory category) async =>
      Success(category);

  @override
  AsyncResult<TransactionCategory> update(TransactionCategory category) async =>
      Success(category);

  @override
  AsyncResult<void> delete(int id) async => const Success(null);
}

void main() {
  setUp(() async {
    appTab.value = AppTab.today;
    tasksView.value = TasksView.list;
    // The privacy statement was already accepted, so the shell is the
    // first frame (Pitfall 1). First-launch tests clear this flag.
    SharedPreferences.setMockInitialValues({
      'privacy_statement_shown': true,
      'tour_shown': true,
      'feature_intro_enabled': false,
    });
    await configureDependencies();
    // The home shell mounts every tab eagerly (IndexedStack), including the
    // finance overview, so each cubit resolves its repo on
    // start. Swap every Isar-backed repo for a stub that returns empty data
    // instead of hitting libisar.so (unavailable in VM tests).
    getIt
      ..unregister<ItemRepository>()
      ..registerLazySingleton<ItemRepository>(_StubItemRepository.new)
      ..unregister<TransactionRepository>()
      ..registerLazySingleton<TransactionRepository>(
        _StubTransactionRepository.new,
      )
      ..unregister<BudgetRepository>()
      ..registerLazySingleton<BudgetRepository>(_StubBudgetRepository.new)
      ..unregister<WalletRepository>()
      ..registerLazySingleton<WalletRepository>(_StubWalletRepository.new)
      ..unregister<GoalRepository>()
      ..registerLazySingleton<GoalRepository>(_StubGoalRepository.new)
      ..unregister<DebtRepository>()
      ..registerLazySingleton<DebtRepository>(_StubDebtRepository.new)
      ..unregister<RecurringPaymentRepository>()
      ..registerLazySingleton<RecurringPaymentRepository>(
        _StubRecurringPaymentRepository.new,
      )
      ..unregister<TransactionCategoryRepository>()
      ..registerLazySingleton<TransactionCategoryRepository>(
        _StubTransactionCategoryRepository.new,
      )
      // The shell mounts the notification tap listener, which resolves the
      // gateway; the real one needs the platform plugin.
      ..unregister<LocalNotificationGateway>()
      ..registerLazySingleton<LocalNotificationGateway>(
        FakeNotificationGateway.new,
      );
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('App renders bottom navigation shell', (tester) async {
    await tester.pumpWidget(const AgendaApp());
    // The Phase 2 home shell replaced the old single-screen layout.
    // Verify the bottom NavigationBar is present.
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  group('Three tabs (UX-06)', () {
    final l10n = lookupAppLocalizations(const Locale('pt', 'BR'));

    // The page builds its rows as it scrolls.
    Future<void> scrollFinanceTo(WidgetTester tester, Finder row) =>
        tester.scrollUntilVisible(
          row,
          150,
          scrollable:
              find
                  .descendant(
                    of: find.byType(FinanceOverviewScreen),
                    matching: find.byType(Scrollable),
                  )
                  .first,
        );

    testWidgets('opens on Hoje and switches to Tarefas and Finanças', (
      tester,
    ) async {
      await tester.pumpWidget(const AgendaApp());
      await tester.pumpAndSettle();
      expect(find.byType(NavigationDestination), findsNWidgets(3));
      expect(find.text(l10n.todayEmptyTitle), findsOneWidget);

      await tester.tap(find.text(l10n.navTasks));
      await tester.pumpAndSettle();
      expect(find.byType(ViewSwitcher<TasksView>), findsOneWidget);
      expect(find.text(l10n.todayEmptyTitle), findsNothing);

      await tester.tap(find.text(l10n.financeTabLabel));
      await tester.pumpAndSettle();
      await scrollFinanceTo(tester, find.text(l10n.debtsTabLabel));
      expect(find.text(l10n.debtsTabLabel), findsOneWidget);
    });

    testWidgets('every task view and finance section opens', (tester) async {
      await tester.pumpWidget(const AgendaApp());
      appTab.value = AppTab.tasks;
      await tester.pumpAndSettle();
      for (final label in [
        l10n.navEisenhower,
        l10n.tasksViewPlanner,
        l10n.navGtd,
        l10n.tasksViewList,
      ]) {
        await tester.tap(find.text(label).first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: label);
      }

      appTab.value = AppTab.finance;
      await tester.pumpAndSettle();
      for (final section in FinanceSection.values) {
        final row = find.widgetWithText(ListTile, section.title(l10n));
        await scrollFinanceTo(tester, row);
        await tester.pumpAndSettle();
        await tester.tap(row);
        await tester.pumpAndSettle();
        expect(find.byType(FinanceSectionScreen), findsOneWidget);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
      }
      expect(find.byType(FinanceSectionScreen), findsNothing);
    });

    testWidgets('the add button adds a task, or a transaction on Finanças', (
      tester,
    ) async {
      await tester.pumpWidget(const AgendaApp());
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(l10n.navAddTask));
      await tester.pumpAndSettle();
      expect(find.byType(TaskFormScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      appTab.value = AppTab.finance;
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(l10n.addTransaction));
      await tester.pumpAndSettle();
      expect(find.byType(TransactionFormScreen), findsOneWidget);
    });

    testWidgets('hidden amounts stay hidden from the first frame', (
      tester,
    ) async {
      await getIt<SharedPreferences>().setBool('hide_amounts', true);
      await tester.pumpWidget(const AgendaApp());
      await tester.pumpAndSettle();
      expect(find.text('MT •••••'), findsOneWidget);
      expect(find.textContaining('0,00'), findsNothing);

      await tester.tap(find.byTooltip(l10n.showAmounts));
      await tester.pumpAndSettle();
      expect(find.text('MT 0,00'), findsOneWidget);
      expect(getIt<SharedPreferences>().getBool('hide_amounts'), isFalse);
    });

    testWidgets('amounts use the stored currency everywhere', (tester) async {
      await getIt<SharedPreferences>().setString('currency', 'EUR');
      await tester.pumpWidget(const AgendaApp());
      await tester.pumpAndSettle();
      expect(find.text('€ 0,00'), findsOneWidget);
      appTab.value = AppTab.finance;
      await tester.pumpAndSettle();
      expect(find.text('€ 0,00'), findsWidgets);
      expect(find.textContaining('MT'), findsNothing);
    });

    testWidgets('system back returns to Hoje first', (tester) async {
      await tester.pumpWidget(const AgendaApp());
      appTab.value = AppTab.finance;
      await tester.pumpAndSettle();

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(appTab.value, AppTab.today);
    });
  });

  group('First launch (UX-03)', () {
    final l10n = lookupAppLocalizations(const Locale('pt', 'BR'));

    testWidgets('shows the privacy statement, then the shell on Começar', (
      tester,
    ) async {
      // Override the setUp seed: a fresh install has no stored flag.
      await getIt<SharedPreferences>().clear();

      await tester.pumpWidget(const AgendaApp());
      expect(find.text(l10n.privacyStatement), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);

      await tester.tap(find.text(l10n.privacyGetStarted));
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsNothing, reason: 'the tour');
      await tester.tap(find.text(l10n.tourSkip));
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.text(l10n.privacyStatement), findsNothing);
      expect(
        getIt<SharedPreferences>().getBool('privacy_statement_shown'),
        isTrue,
      );
    });

    testWidgets('a later launch skips the statement', (tester) async {
      await tester.pumpWidget(const AgendaApp());
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.text(l10n.privacyStatement), findsNothing);
    });
  });

  group('Cold start with a PIN (SC-1, DATA-05)', () {
    testWidgets('the first frame is the lock screen, not the shell', (
      tester,
    ) async {
      // Same seed as {'privacy_statement_shown': true, 'pin_configured':
      // true}; AppLockCubit is lazy, so it reads the flag on first use.
      await getIt<SharedPreferences>().setBool('pin_configured', true);
      FlutterSecureStorage.setMockInitialValues({});

      await tester.pumpWidget(const AgendaApp());

      expect(find.byType(LockScreen), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
    });
  });

  // End-to-end smoke: the real AgendaApp tree, no stand-ins
  // for the gate, the lock or Settings.
  group('Phase 5 full-app smoke', () {
    final l10n = lookupAppLocalizations(const Locale('pt', 'BR'));

    testWidgets('first launch: statement -> Começar -> shell -> Settings', (
      tester,
    ) async {
      // A fresh install: no stored flag, nothing in secure storage.
      await getIt<SharedPreferences>().clear();
      FlutterSecureStorage.setMockInitialValues({});

      await tester.pumpWidget(const AgendaApp());
      expect(find.text(l10n.privacyStatement), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);

      await tester.tap(find.text(l10n.privacyGetStarted));
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsNothing, reason: 'the tour');
      await tester.tap(find.text(l10n.tourSkip));
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsOneWidget);

      // Settings reads biometric availability through local_auth, which has
      // no plugin here: it must resolve to unavailable, not throw.
      await tester.tap(find.byIcon(Icons.settings_outlined));
      await tester.pumpAndSettle();

      expect(
        find.widgetWithText(AppBar, l10n.settingsTitle),
        findsOneWidget,
      );
      final headers =
          tester
              .widgetList<TaskGroupTitle>(
                find.byType(TaskGroupTitle, skipOffstage: false),
              )
              .map((h) => h.text)
              .toList();
      expect(headers, [
        l10n.settingsSectionGeneral,
        l10n.settingsSectionSecurity,
        l10n.settingsSectionNotifications,
        l10n.settingsSectionData,
        l10n.settingsSectionAbout,
      ]);

      // PIN off: Security holds the switch and nothing else.
      expect(
        find.widgetWithText(SwitchListTile, l10n.lockPinToggle),
        findsOneWidget,
      );
      expect(find.text(l10n.lockChangePin), findsNothing);
      expect(find.text(l10n.lockTimeoutLabel), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('cold start with a real PIN record: 1234 reveals the shell', (
      tester,
    ) async {
      // {'privacy_statement_shown': true, 'pin_configured': true} plus a
      // real PBKDF2 record for 1234 (hashing runs in an isolate).
      await getIt<SharedPreferences>().setBool('pin_configured', true);
      await tester.runAsync(() => seedPinRecord('1234'));

      await tester.pumpWidget(const AgendaApp());
      expect(find.byType(LockScreen), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);

      // Let the attempt state load, type the PIN, then let the verification
      // isolate finish.
      await settleRealAsync(tester, () => false, maxRounds: 3);
      for (final d in ['1', '2', '3', '4']) {
        await tester.tap(find.text(d));
        await tester.pump();
      }
      final appLock = getIt<AppLockCubit>();
      await settleRealAsync(tester, () => !appLock.state.locked);
      await tester.pumpAndSettle();

      expect(appLock.state.locked, isFalse);
      expect(find.byType(LockScreen), findsNothing);
      expect(find.byType(NavigationBar), findsOneWidget);
    });
  });
}
