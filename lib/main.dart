import 'package:agenda/app.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/config/startup/app_lock_startup.dart';
import 'package:agenda/config/startup/notification_startup.dart';
import 'package:agenda/data/database/isar_service.dart';
import 'package:agenda/data/finance/budget/budget_model.dart';
import 'package:agenda/data/finance/category/transaction_category_model.dart';
import 'package:agenda/data/finance/debt/debt_model.dart';
import 'package:agenda/data/finance/goal/savings_goal_model.dart';
import 'package:agenda/data/finance/recurring/recurring_payment_model.dart';
import 'package:agenda/data/finance/transaction/transaction_model.dart';
import 'package:agenda/data/finance/wallet/wallet_model.dart';
import 'package:agenda/data/tasks/item_model.dart';
import 'package:flutter/material.dart';

/// Application entry point.
///
/// Execution order (D-17):
/// 1. WidgetsFlutterBinding.ensureInitialized — required for
///    async work before runApp.
/// 2. configureDependencies — builds the GetIt graph; pre-resolves
///    async singletons (SharedPreferences). Must complete before
///    runApp so all call sites resolve.
/// 3. IsarService.open — opens the Isar database with all Phase 2+3 schemas.
/// 4. startNotifications — sets the local timezone and prepares the
///    notification channels. Never prompts and never throws.
/// 5. startAppLock — wipes stale secure-storage entries on the first launch
///    of a fresh install (iOS Keychain survives uninstall) and, when a PIN
///    is configured, turns on the native window shield. Never throws.
/// 6. runApp — starts the widget tree.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await IsarService.instance.open([
    ItemModelSchema,
    TransactionModelSchema,
    TransactionCategoryModelSchema,
    BudgetModelSchema,
    SavingsGoalModelSchema,
    DebtModelSchema,
    RecurringPaymentModelSchema,
    WalletModelSchema,
  ]);
  await startNotifications();
  await startAppLock();
  runApp(const AgendaApp());
}
