import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/core/failures/failure.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/budget/budget_repository.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment_repository.dart';
import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Items extends Mock implements ItemRepository {}

class _Budgets extends Mock implements BudgetRepository {}

class _Goals extends Mock implements GoalRepository {}

class _Debts extends Mock implements DebtRepository {}

class _Payments extends Mock implements RecurringPaymentRepository {}

void main() {
  final now = DateTime(2026, 3, 10, 9);
  late SharedPreferences prefs;
  late _Items items;
  late _Goals goals;
  late FeatureIntroCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    items = _Items();
    goals = _Goals();
    final budgets = _Budgets();
    final debts = _Debts();
    final payments = _Payments();
    when(
      () => items.getItemsByType(ItemType.task),
    ).thenAnswer((_) async => const Success([]));
    when(
      () => items.getItemsByType(ItemType.project),
    ).thenAnswer((_) async => const Success([]));
    when(goals.getActiveGoals).thenAnswer((_) async => const Success([]));
    when(debts.getDebts).thenAnswer((_) async => const Success([]));
    when(payments.getPayments).thenAnswer((_) async => const Success([]));
    when(
      () => budgets.getForMonth(any(), any()),
    ).thenAnswer((_) async => const Success([]));
    cubit = FeatureIntroCubit(prefs, items, budgets, goals, debts, payments);
  });

  tearDown(() => cubit.close());

  test('one introduction every seven days', () async {
    expect(cubit.isDue(now), isTrue);
    await cubit.markIntroduced(AppFeature.calendar, now);
    expect(cubit.isDue(now.add(const Duration(days: 6, hours: 23))), isFalse);
    expect(cubit.isDue(now.add(const Duration(days: 7))), isTrue);
    expect(cubit.isDue(now.subtract(const Duration(days: 30))), isFalse);
    expect(await cubit.next(now), AppFeature.recurringTask);
  });

  test('switched off, nothing is due and the choice is kept', () async {
    await cubit.setEnabled(enabled: false);
    expect(cubit.isDue(now), isFalse);
    expect(prefs.getBool('feature_intro_enabled'), isFalse);
  });

  test('what the user already does is not introduced', () async {
    await cubit.markOpened(AppFeature.calendar);
    await cubit.markOpened(AppFeature.calendar);
    expect(prefs.getStringList('features_opened'), ['calendar']);
    when(() => items.getItemsByType(ItemType.task)).thenAnswer(
      (_) async => Success([
        Item(
          id: 1,
          type: ItemType.task,
          title: 'Treino',
          recurrenceRule: 'FREQ=DAILY',
          createdAt: now,
          updatedAt: now,
        ),
      ]),
    );
    expect(await cubit.next(now), AppFeature.planner);
  });

  test('a failed read or an unknown stored name does no harm', () async {
    await prefs.setStringList('features_introduced', ['gone', 'calendar']);
    when(goals.getActiveGoals).thenAnswer(
      (_) async => const Err(DatabaseFailure('closed')),
    );
    expect(await cubit.next(now), AppFeature.recurringTask);
  });
}
