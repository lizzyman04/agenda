import 'dart:async';

import 'package:agenda/application/tasks/day_planner/day_planner_state.dart';
import 'package:agenda/application/tasks/today/today_cubit.dart';
import 'package:agenda/application/tasks/today/today_state.dart';
import 'package:agenda/core/failures/failure.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockItems extends Mock implements ItemRepository {}

Item _item(int id, {DateTime? due}) => Item(
  id: id,
  type: ItemType.task,
  title: 'Task $id',
  dueDate: due,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

void main() {
  late _MockItems items;
  late StreamController<void> changes;
  late DateTime now;
  late TodayCubit cubit;

  void answer(AsyncResult<List<Item>> Function() result) => when(
    () => items.filterItems(
      dueDateFrom: any(named: 'dueDateFrom'),
      dueDateTo: any(named: 'dueDateTo'),
      showCompleted: any(named: 'showCompleted'),
    ),
  ).thenAnswer((_) => result());

  setUp(() {
    items = _MockItems();
    changes = StreamController<void>.broadcast();
    now = DateTime(2026, 3, 10, 15);
    when(() => items.watchChanges()).thenAnswer((_) => changes.stream);
    answer(() async => Success([_item(1, due: DateTime(2026, 3, 10))]));
    cubit = TodayCubit(items, clock: () => now);
  });

  tearDown(() async {
    await cubit.close();
    await changes.close();
  });

  TodayLoaded loaded() => cubit.state as TodayLoaded;

  test('loads the day once per task and always asks for a closed range', () async {
    await cubit.start();

    expect(loaded().plan.total, 1);
    final from =
        verify(
          () => items.filterItems(
            dueDateFrom: captureAny(named: 'dueDateFrom'),
            dueDateTo: any(named: 'dueDateTo'),
            showCompleted: any(named: 'showCompleted'),
          ),
        ).captured;
    expect(from, hasLength(2));
    expect(from, everyElement(isNotNull));
  });

  test('reloads on changes, and one start does not double them', () async {
    await cubit.start();
    await cubit.start();
    clearInteractions(items);
    changes.add(null);
    await pumpEventQueue();

    verify(
      () => items.filterItems(
        dueDateFrom: any(named: 'dueDateFrom'),
        dueDateTo: any(named: 'dueDateTo'),
        showCompleted: any(named: 'showCompleted'),
      ),
    ).called(2);
  });

  test('a planned task with no due date is fetched and shown', () async {
    when(() => items.getItem(9)).thenAnswer((_) async => Success(_item(9)));
    await cubit.start();
    await cubit.usePlan(DayPlannerState(bigTask: _item(9)));

    expect(loaded().plan.big?.id, 9);
  });

  test('a planned task that no longer exists is left out', () async {
    when(
      () => items.getItem(9),
    ).thenAnswer((_) async => const Err(DatabaseFailure('missing')));
    await cubit.usePlan(DayPlannerState(bigTask: _item(9)));

    expect(loaded().plan.big, isNull);
    expect(loaded().plan.total, 1);
  });

  test('moves on to the new day', () async {
    await cubit.start();
    now = DateTime(2026, 3, 9);
    await cubit.reload();

    expect(loaded().day, now);
    expect(loaded().plan.total, 0, reason: 'due the day after');
  });

  test('a failed read is an error, not an empty day', () async {
    answer(() async => const Err(DatabaseFailure('broken')));
    await cubit.start();

    expect(cubit.state, isA<TodayError>());
  });
}
