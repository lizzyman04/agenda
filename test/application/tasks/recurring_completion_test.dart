import 'package:agenda/application/tasks/task_list/recurring_completion.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the next date keeps the project, the goal and the debt', () {
    final next = buildNextOccurrence(
      Item(
        id: 4,
        type: ItemType.subtask,
        title: 'Guardar',
        parentId: 9,
        linkedGoalId: 2,
        linkedDebtId: 3,
        dueDate: DateTime(2026, 3, 10),
        recurrenceRule: 'FREQ=DAILY',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
      DateTime(2026, 3, 11),
    );
    expect(next.id, 0);
    expect(next.type, ItemType.subtask);
    expect((next.parentId, next.linkedGoalId, next.linkedDebtId), (9, 2, 3));
    expect(next.dueDate, DateTime(2026, 3, 11));
    expect(next.isCompleted, isFalse);
  });
}
