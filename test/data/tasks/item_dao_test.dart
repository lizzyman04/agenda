// The task queries against a real Isar database. Only `IsarService`, a thin
// wrapper around the open instance, is mocked.

import 'package:agenda/data/database/isar_service.dart';
import 'package:agenda/data/tasks/item_dao.dart';
import 'package:agenda/data/tasks/item_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/isar_test_harness.dart';

class MockIsarService extends Mock implements IsarService {}

final DateTime _day = DateTime(2026, 3, 10);

ItemModel _item(
  int id, {
  String? title,
  ItemType type = ItemType.task,
  int? parentId,
  DateTime? dueDate,
  String? context,
  bool urgent = false,
  bool important = false,
  bool done = false,
  bool deleted = false,
}) =>
    ItemModel()
      ..id = id
      ..type = type
      ..parentId = parentId
      ..title = title ?? 'item $id'
      ..dueDate = dueDate
      ..gtdContext = context
      ..isUrgent = urgent
      ..isImportant = important
      ..isCompleted = done
      ..deletedAt = deleted ? _day : null
      ..createdAt = _day
      ..updatedAt = _day;

void main() {
  late IsarTestHarness harness;
  late ItemDao dao;

  setUp(() async {
    harness = IsarTestHarness();
    final isar = await harness.open([ItemModelSchema]);
    final service = MockIsarService();
    when(() => service.db).thenReturn(isar);
    dao = ItemDao(service);
  });

  tearDown(() => harness.close());

  List<int> ids(List<ItemModel> items) => [for (final i in items) i.id];

  group('writes', () {
    test('save gives an id and keeps every field', () async {
      final id = await dao.save(
        _item(
          Isar.autoIncrement,
          title: 'Pagar a água',
          dueDate: _day,
          context: '@casa',
          urgent: true,
        )
          ..priority = Priority.high
          ..sizeCategory = SizeCategory.big
          ..linkedDebtId = 7
          ..timeInfo = TimeInfo(
            dueTimeMinutes: 870,
            recurrenceRule: 'FREQ=WEEKLY',
          ),
      );

      final saved = (await dao.findById(id))!;
      expect(saved.title, 'Pagar a água');
      expect(saved.dueDate, _day);
      expect(saved.gtdContext, '@casa');
      expect((saved.isUrgent, saved.isImportant), (true, false));
      expect(saved.priority, Priority.high);
      expect(saved.sizeCategory, SizeCategory.big);
      expect(saved.linkedDebtId, 7);
      expect(saved.timeInfo?.dueTimeMinutes, 870);
      expect(saved.timeInfo?.recurrenceRule, 'FREQ=WEEKLY');
    });

    test('a deleted task leaves the lists and comes back on undo', () async {
      await dao.saveAll([_item(1), _item(2)]);

      await dao.softDelete(1);
      expect(ids(await dao.filterItems()), [2]);
      expect((await dao.findById(1))!.deletedAt, isNotNull);

      await dao.restoreItem(1);
      expect(ids(await dao.filterItems()), [1, 2]);
    });

    test('deleting or restoring an unknown id does nothing', () async {
      await dao.softDelete(99);
      await dao.restoreItem(99);
      expect(await dao.findById(99), isNull);
    });

    test('watchLazy reports a write', () async {
      final change = dao.watchLazy().first;
      await dao.save(_item(1));
      await expectLater(change, completes);
    });
  });

  group('filterItems', () {
    test('hides deleted tasks always and done tasks unless asked', () async {
      await dao.saveAll([
        _item(1),
        _item(2, done: true),
        _item(3, deleted: true),
        _item(4, done: true, deleted: true),
      ]);

      expect(ids(await dao.filterItems()), [1]);
      expect(ids(await dao.filterItems(showCompleted: true)), [1, 2]);
    });

    test('each quadrant holds only its own tasks', () async {
      await dao.saveAll([
        _item(1, urgent: true, important: true),
        _item(2, important: true),
        _item(3, urgent: true),
        _item(4),
      ]);
      Future<List<int>> quadrant({required bool u, required bool i}) async =>
          ids(await dao.filterItems(isUrgent: u, isImportant: i));

      expect(await quadrant(u: true, i: true), [1]);
      expect(await quadrant(u: false, i: true), [2]);
      expect(await quadrant(u: true, i: false), [3]);
      expect(await quadrant(u: false, i: false), [4]);
    });

    test('the due range includes both ends and skips undated tasks', () async {
      await dao.saveAll([
        _item(1, dueDate: _day.subtract(const Duration(days: 1))),
        _item(2, dueDate: _day),
        _item(3, dueDate: _day.add(const Duration(days: 1))),
        _item(4, dueDate: _day.add(const Duration(days: 2))),
        _item(5),
      ]);
      final to = _day.add(const Duration(days: 1));

      expect(
        ids(await dao.filterItems(dueDateFrom: _day, dueDateTo: to)),
        [2, 3],
      );
      expect(ids(await dao.filterItems(dueDateFrom: _day)), [2, 3, 4]);
      expect(ids(await dao.filterItems(dueDateTo: to)), [1, 2, 3]);
    });

    test('type, context and parent narrow the result together', () async {
      await dao.saveAll([
        _item(1, type: ItemType.project),
        _item(2, type: ItemType.subtask, parentId: 1, context: '@casa'),
        _item(3, type: ItemType.subtask, parentId: 1, context: '@rua'),
        _item(4, context: '@casa'),
      ]);

      expect(ids(await dao.filterItems(gtdContext: '@casa')), [2, 4]);
      expect(
        ids(await dao.filterItems(parentId: 1, gtdContext: '@casa')),
        [2],
      );
      expect(ids(await dao.filterItems(type: ItemType.project)), [1]);
    });
  });

  test('a project counts and lists its own live subtasks', () async {
    ItemModel sub(
      int id, {
      int parent = 1,
      bool done = false,
      bool gone = false,
    }) =>
        _item(
          id,
          type: ItemType.subtask,
          parentId: parent,
          done: done,
          deleted: gone,
        );
    await dao.saveAll([
      _item(1, type: ItemType.project),
      sub(2),
      sub(3, done: true),
      sub(4, done: true, gone: true),
      sub(5, parent: 9),
    ]);

    expect(ids(await dao.findSubtasks(1)), [2, 3]);
    expect(await dao.countSubtasks(1), 2);
    expect(await dao.countCompletedSubtasks(1), 1);
  });

  test('search ignores case, accented letters included', () async {
    await dao.saveAll([
      _item(1, title: 'REUNIÃO com a Marta'),
      _item(2, title: 'Marcar reunião'),
      _item(3, title: 'Reunião antiga', deleted: true),
      _item(4, title: 'Comprar pão'),
    ]);

    expect(ids(await dao.searchByTitle('reunião')), [1, 2]);
    expect(await dao.searchByTitle('*'), isEmpty);
  });

  test('contexts are listed once, in order, without deleted tasks', () async {
    await dao.saveAll([
      _item(1, context: '@rua'),
      _item(2, context: '@casa'),
      _item(3, context: '@rua'),
      _item(4, context: '@velho', deleted: true),
      _item(5),
    ]);

    expect(await dao.findDistinctGtdContexts(), ['@casa', '@rua']);
  });

  group('past the 500 cap, a list keeps the newest tasks', () {
    final newest = [for (var id = 21; id <= 520; id++) id];

    test('in every list, oldest first', () async {
      await dao.saveAll([
        for (var id = 1; id <= 520; id++)
          _item(id, type: ItemType.subtask, parentId: 900),
      ]);

      expect(ids(await dao.filterItems()), newest);
      expect(ids(await dao.searchByTitle('item')), newest);
      expect(ids(await dao.findByType(ItemType.subtask)), newest);
      expect(ids(await dao.findSubtasks(900)), newest);
      expect(await dao.countSubtasks(900), 520);
    });
  });
}
