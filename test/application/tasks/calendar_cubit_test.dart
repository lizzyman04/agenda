import 'dart:async';

import 'package:agenda/application/tasks/calendar/calendar_cubit.dart';
import 'package:agenda/core/failures/failure.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/infrastructure/tasks/recurrence_engine_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Items extends Mock implements ItemRepository {}

void main() {
  late _Items items;
  late StreamController<void> changes;
  late DateTime now;
  late CalendarCubit cubit;

  Item due(DateTime day) => Item(
    id: 1,
    type: ItemType.task,
    title: 'Dentist',
    dueDate: day,
    createdAt: day,
    updatedAt: day,
  );

  void answer(AsyncResult<List<Item>> Function() result) => when(
    () => items.getCalendarItems(
      from: any(named: 'from'),
      toExclusive: any(named: 'toExclusive'),
    ),
  ).thenAnswer((_) => result());

  setUpAll(() => registerFallbackValue(DateTime(2026)));

  setUp(() {
    items = _Items();
    changes = StreamController<void>.broadcast();
    now = DateTime(2026, 12, 30, 9);
    when(() => items.watchChanges()).thenAnswer((_) => changes.stream);
    answer(() async => Success([due(DateTime(2026, 12, 30))]));
    cubit = CalendarCubit(
      items,
      const RecurrenceEngineImpl(),
      clock: () => now,
    );
  });

  tearDown(() async {
    await cubit.close();
    await changes.close();
  });

  test('starts on this week and follows changes', () async {
    await cubit.start();
    expect(cubit.state.view, CalendarView.week);
    expect(cubit.state.loading, isFalse);
    expect(cubit.state.on(DateTime(2026, 12, 30)), hasLength(1));

    answer(() async => const Success([]));
    changes.add(null);
    await pumpEventQueue();
    expect(cubit.state.entries, isEmpty);
  });

  test('stepping reads the next span and today comes back', () async {
    await cubit.start();
    await cubit.step(1);
    expect(cubit.state.day, DateTime(2027, 1, 6));
    expect(cubit.state.showsToday, isFalse);
    verify(
      () => items.getCalendarItems(
        from: DateTime(2027, 1, 4),
        toExclusive: DateTime(2027, 1, 11),
      ),
    ).called(1);
    await cubit.goToToday();
    expect(cubit.state.showsToday, isTrue);
  });

  test('a month does not count today when only its grid has it', () async {
    // The grid of January 2027 starts on 2026-12-28.
    await cubit.show(CalendarView.month, day: DateTime(2027));
    expect(cubit.state.showsToday, isFalse);
  });

  test('left on today it moves on with the date, else it stays', () async {
    await cubit.show(CalendarView.day);
    now = DateTime(2026, 12, 31, 7);
    await cubit.reload();
    expect(cubit.state.day, DateTime(2026, 12, 31));

    await cubit.step(5);
    now = DateTime(2027, 1, 1, 7);
    await cubit.reload();
    expect(cubit.state.day, DateTime(2027, 1, 5));
  });

  test('a slow answer for a span already left is dropped', () async {
    final slow = Completer<Result<List<Item>>>();
    answer(() => slow.future);
    final first = cubit.show(CalendarView.day);
    answer(() async => const Success([]));
    await cubit.step(1);
    slow.complete(Success([due(DateTime(2026, 12, 30))]));
    await first;
    expect(cubit.state.day, DateTime(2026, 12, 31));
    expect(cubit.state.entries, isEmpty);
  });

  test('a failed read is told', () async {
    answer(() async => const Err(DatabaseFailure('x')));
    await cubit.start();
    expect(cubit.state.failed, isTrue);
    expect(cubit.state.loading, isFalse);
  });
}
