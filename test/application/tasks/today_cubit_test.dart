import 'dart:async';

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

  test('loads each task once and asks for closed ranges', () async {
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

  test('candidates are open, unplaced, single tasks', () async {
    final project = _item(2).copyWith(type: ItemType.project);
    final daily = _item(3).copyWith(recurrenceRule: 'FREQ=DAILY');
    final later = _item(4, due: DateTime(2026, 4));
    await cubit.start();
    answer(
      () async => Success([
        _item(1, due: DateTime(2026, 3, 10)),
        project,
        daily,
        later,
        _item(5),
      ]),
    );

    final found = await cubit.candidates();

    expect(found.map((i) => i.id), [4, 5]);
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
