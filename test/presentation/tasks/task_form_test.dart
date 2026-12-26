import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/screens/task_form_screen.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTaskListCubit extends MockCubit<TaskListState>
    implements TaskListCubit {}

// Finance-link repositories the TaskFormScreen resolves via getIt in initState
// (added in phase 03). The form only reads active goals/debts, so empty stubs
// are sufficient for these task-form tests.
class MockGoalRepository extends Mock implements GoalRepository {}

class MockDebtRepository extends Mock implements DebtRepository {}

// Required so mocktail can register the Item fallback value
class FakeItem extends Fake implements Item {}

Widget _buildTestWidget(TaskListCubit cubit, {Item? item}) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: BlocProvider<TaskListCubit>.value(
      value: cubit,
      child: TaskFormScreen(item: item),
    ),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeItem());
  });

  group('TaskFormScreen', () {
    late MockTaskListCubit cubit;
    late MockGoalRepository goalRepo;
    late MockDebtRepository debtRepo;

    setUp(() {
      cubit = MockTaskListCubit();
      when(() => cubit.state).thenReturn(
        const TaskListLoaded(items: []),
      );
      whenListen(
        cubit,
        Stream<TaskListState>.fromIterable([
          const TaskListLoaded(items: []),
        ]),
        initialState:
            const TaskListLoaded(items: []),
      );

      // TaskFormScreen.initState resolves these via getIt to load finance
      // links; stub them to empty so the widget mounts without a real DI graph.
      goalRepo = MockGoalRepository();
      debtRepo = MockDebtRepository();
      when(goalRepo.getActiveGoals)
          .thenAnswer((_) async => const Success(<SavingsGoal>[]));
      when(debtRepo.getDebts)
          .thenAnswer((_) async => const Success(<Debt>[]));
      getIt
        ..registerSingleton<GoalRepository>(goalRepo)
        ..registerSingleton<DebtRepository>(debtRepo);
    });

    tearDown(() async {
      await getIt.reset();
    });

    testWidgets('title field is present', (tester) async {
      await tester.pumpWidget(_buildTestWidget(cubit));
      await tester.pump();

      // Title field label from l10n.fieldTitle
      expect(find.text('Title'), findsOneWidget);
    });

    testWidgets('submitting with empty title shows validation error',
        (tester) async {
      await tester.pumpWidget(_buildTestWidget(cubit));
      await tester.pump();

      // Tap the Save button with an empty title field
      await tester.tap(find.text('Save'));
      await tester.pump();

      // Validation error from l10n.fieldTitleRequired
      expect(find.text('Title is required'), findsOneWidget);
    });

    testWidgets('submitting with valid title calls cubit.createItem',
        (tester) async {
      when(() => cubit.createItem(any())).thenAnswer((_) async => true);

      await tester.pumpWidget(_buildTestWidget(cubit));
      await tester.pump();

      // Enter a valid title
      await tester.enterText(find.byType(TextFormField).first, 'My new task');
      await tester.pump();

      // Tap Save
      await tester.tap(find.text('Save'));
      await tester.pump();

      // createItem should have been called once
      verify(() => cubit.createItem(any())).called(1);
    });

    Future<void> pumpTall(WidgetTester tester, {Item? item}) async {
      tester.view.physicalSize = const Size(375, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      when(() => cubit.createItem(any())).thenAnswer((_) async => true);
      when(() => cubit.updateItem(any())).thenAnswer((_) async => true);
      await tester.pumpWidget(_buildTestWidget(cubit, item: item));
      await tester.pumpAndSettle();
    }

    Future<void> tap(WidgetTester tester, String text) async {
      await tester.tap(find.text(text).last);
      await tester.pumpAndSettle();
    }

    testWidgets('saves size, date, matrix, recurrence and context', (
      tester,
    ) async {
      await pumpTall(tester);
      await tester.enterText(find.byType(TextFormField).first, 'Water');
      for (final text in [
        'Big',
        'Tomorrow',
        'Urgent',
        'Important',
        'More options',
        'Monthly',
      ]) {
        await tap(tester, text);
      }
      expect(find.text('Goes to: Do Now'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'GTD Context'),
        '@home',
      );
      await tap(tester, 'Save');

      final saved =
          verify(() => cubit.createItem(captureAny())).captured.single as Item;
      final now = DateTime.now();
      final tomorrow = DateTime(now.year, now.month, now.day + 1);
      expect(saved.sizeCategory, SizeCategory.big);
      expect(saved.dueDate, tomorrow);
      expect(saved.isUrgent && saved.isImportant, isTrue);
      expect(saved.recurrenceRule, 'FREQ=MONTHLY;BYMONTHDAY=${tomorrow.day}');
      expect(saved.gtdContext, '@home');
    });

    testWidgets('removing the finance link saves without it', (tester) async {
      await pumpTall(
        tester,
        item: Item(
          id: 6,
          type: ItemType.task,
          title: 'Pay',
          linkedGoalId: 3,
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        ),
      );
      await tap(tester, 'More options');
      await tap(tester, 'Link to finances');
      await tester.tap(find.byIcon(Icons.link_off));
      await tester.pumpAndSettle();
      await tap(tester, 'Save');

      final saved =
          verify(() => cubit.updateItem(captureAny())).captured.single as Item;
      expect(saved.linkedGoalId, isNull);
    });

    testWidgets('an edited subtask stays a subtask', (tester) async {
      await pumpTall(
        tester,
        item: Item(
          id: 5,
          type: ItemType.subtask,
          parentId: 9,
          title: 'Measure',
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        ),
      );
      expect(find.text('Project'), findsNothing);
      await tap(tester, 'Save');

      final saved =
          verify(() => cubit.updateItem(captureAny())).captured.single as Item;
      expect(saved.type, ItemType.subtask);
      expect(saved.parentId, 9);
    });

    testWidgets('the guide saves an idea and does not ask to discard it', (
      tester,
    ) async {
      await pumpTall(tester);
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));
      await tap(tester, l10n.gtdGuide);
      await tester.enterText(find.byType(TextField).last, 'A podcast');
      for (final text in [
        l10n.gtdNext,
        l10n.gtdAnswerNo,
        l10n.gtdQ2bIdea,
        l10n.gtdReviewSave,
      ]) {
        await tap(tester, text);
      }

      final saved =
          verify(() => cubit.createItem(captureAny())).captured.single as Item;
      expect(saved.title, 'A podcast');
      expect(saved.isNextAction, isFalse);
      expect(find.text(l10n.gtdCancelTitle), findsNothing);
    });
  });
}
