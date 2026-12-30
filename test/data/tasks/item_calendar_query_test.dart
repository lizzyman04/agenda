import 'package:agenda/data/database/isar_service.dart';
import 'package:agenda/data/tasks/item_dao.dart';
import 'package:agenda/data/tasks/item_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/isar_test_harness.dart';

class _Service extends Mock implements IsarService {}

ItemModel _item(
  int id,
  DateTime? due, {
  String? rule,
  bool done = false,
  DateTime? deletedAt,
}) =>
    ItemModel()
      ..id = id
      ..title = 'item $id'
      ..type = ItemType.task
      ..dueDate = due
      ..timeInfo = TimeInfo(recurrenceRule: rule)
      ..isCompleted = done
      ..deletedAt = deletedAt
      ..createdAt = DateTime(2026)
      ..updatedAt = DateTime(2026);

void main() {
  final harness = IsarTestHarness();
  tearDown(harness.close);

  test('reads what is due in the range and what may come back in it', () async {
    final isar = await harness.open([ItemModelSchema]);
    final service = _Service();
    when(() => service.db).thenReturn(isar);
    final from = DateTime(2026, 12, 28);
    final to = DateTime(2027, 1, 4);
    final before = DateTime(2026, 12, 20);
    await isar.writeTxn(
      () => isar.collection<ItemModel>().putAll([
        _item(1, from),
        _item(2, from, done: true),
        _item(3, before, rule: 'FREQ=DAILY'),
        // Left out.
        _item(10, to),
        _item(11, before),
        _item(12, before, rule: 'FREQ=DAILY', done: true),
        _item(13, null, rule: 'FREQ=DAILY'),
        _item(14, from, deletedAt: from),
        _item(15, before, rule: 'FREQ=DAILY', deletedAt: from),
        // More than the 500 a list shows.
        for (var id = 100; id < 700; id++) _item(id, from),
      ]),
    );

    final found = await ItemDao(service).findForCalendar(from, to);

    expect(found, hasLength(603));
    expect(found.map((m) => m.id).where((id) => id < 100), [1, 2, 3]);
  });
}
