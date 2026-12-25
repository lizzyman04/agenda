import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/domain/tasks/today_plan.dart';
import 'package:flutter_test/flutter_test.dart';

final _day = DateTime(2026, 3, 10, 15);

Item _item(
  int id, {
  SizeCategory size = SizeCategory.small,
  DateTime? due,
  DateTime? doneAt,
  int? time,
  ItemType type = ItemType.task,
}) => Item(
  id: id,
  type: type,
  title: 'Task $id',
  sizeCategory: size,
  dueDate: due,
  dueTimeMinutes: time,
  isCompleted: doneAt != null,
  completedAt: doneAt,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

List<int> _ids(Iterable<Item> items) => [for (final i in items) i.id];

void main() {
  final today = DateTime(2026, 3, 10);

  test('keeps today and overdue, drops tomorrow and undated', () {
    final plan = TodayPlan.of([
      _item(1, due: today),
      _item(2, due: DateTime(2026, 3)),
      _item(3, due: DateTime(2026, 3, 11)),
      _item(4),
    ], day: _day);

    expect(_ids(plan.all), [2, 1]);
  });

  test('a done task stays only on the day it was finished', () {
    final plan = TodayPlan.of([
      _item(1, due: today, doneAt: DateTime(2026, 3, 10, 9)),
      _item(2, due: DateTime(2026, 3, 9), doneAt: DateTime(2026, 3, 9)),
      _item(3, due: today),
    ], day: _day);

    expect(_ids(plan.small), [3, 1], reason: 'done last');
    expect(plan.total, 2);
    expect(plan.left, 1);
  });

  test('fills 1-3-5 by size and keeps the rest in more', () {
    final plan = TodayPlan.of([
      for (var i = 1; i <= 2; i++) _item(i, size: SizeCategory.big, due: today),
      for (var i = 3; i <= 6; i++)
        _item(i, size: SizeCategory.medium, due: today),
      for (var i = 7; i <= 12; i++)
        _item(i, size: SizeCategory.none, due: today),
    ], day: _day);

    expect(plan.big?.id, 1);
    expect(_ids(plan.medium), [3, 4, 5]);
    expect(_ids(plan.small), [7, 8, 9, 10, 11]);
    expect(_ids(plan.more), [2, 6, 12]);
    expect(plan.total, 12);
  });

  test('a planned task takes its slot, ahead of others and undated', () {
    final plan = TodayPlan.of(
      [
        _item(1, size: SizeCategory.big, due: today, time: 480),
        _item(2),
      ],
      day: _day,
      planned: {2: SizeCategory.big},
    );

    expect(plan.big?.id, 2);
    expect(_ids(plan.more), [1]);
  });

  test('orders by time within the day', () {
    final plan = TodayPlan.of([
      _item(1, due: today),
      _item(2, due: today, time: 900),
      _item(3, due: today, time: 480),
    ], day: _day);

    expect(_ids(plan.small), [3, 2, 1]);
  });

  test('leaves projects out', () {
    final plan = TodayPlan.of([
      _item(1, due: today, type: ItemType.project),
    ], day: _day);

    expect(plan.total, 0);
  });
}
