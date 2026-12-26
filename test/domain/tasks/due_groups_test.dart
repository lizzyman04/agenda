import 'package:agenda/domain/tasks/due_groups.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:flutter_test/flutter_test.dart';

Item _item(int id, {DateTime? due, int? time}) => Item(
  id: id,
  type: ItemType.task,
  title: 'Task $id',
  dueDate: due,
  dueTimeMinutes: time,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

void main() {
  final day = DateTime(2026, 3, 10, 23, 30);

  test('groups by day, in order, without empty groups', () {
    final groups = groupByDue([
      _item(1),
      _item(2, due: DateTime(2026, 3, 11)),
      _item(3, due: DateTime(2026, 3, 9, 23, 59)),
      _item(4, due: DateTime(2026, 3, 10)),
    ], day: day);

    expect(groups.keys, DueGroup.values);
    expect(groups[DueGroup.overdue]!.single.id, 3);
    expect(groups[DueGroup.today]!.single.id, 4);
    expect(groups[DueGroup.upcoming]!.single.id, 2);
    expect(groups[DueGroup.undated]!.single.id, 1);
    expect(groupByDue([_item(1)], day: day).keys, [DueGroup.undated]);
  });

  test('sorts by date, then time, tasks without a time last', () {
    final groups = groupByDue([
      _item(1, due: DateTime(2026, 3, 12)),
      _item(2, due: DateTime(2026, 3, 11)),
      _item(3, due: DateTime(2026, 3, 11), time: 900),
      _item(4, due: DateTime(2026, 3, 11), time: 480),
    ], day: day);

    expect(groups[DueGroup.upcoming]!.map((i) => i.id), [4, 3, 2, 1]);
  });
}
