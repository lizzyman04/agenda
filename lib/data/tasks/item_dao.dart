import 'package:agenda/data/database/isar_service.dart';
import 'package:agenda/data/tasks/item_calendar_query.dart';
import 'package:agenda/data/tasks/item_model.dart';
import 'package:agenda/data/tasks/item_query_builder.dart';
import 'package:agenda/data/tasks/item_reminder_queries.dart';
import 'package:isar_community/isar.dart';

/// Raw Isar query access for [ItemModel].
///
/// List queries skip deleted rows and stop at 500, keeping the newest.
/// Never use findSync, putSync, deleteSync — async only.
class ItemDao {
  const ItemDao(this._isarService);

  final IsarService _isarService;

  IsarCollection<ItemModel> get _collection =>
      _isarService.db.collection<ItemModel>();

  /// Newest first, so that a cap drops the oldest rows and not the task just
  /// created. Lists are turned back to oldest first by [_newest].
  QueryBuilder<ItemModel, ItemModel, QAfterWhere> get _newestFirst =>
      _collection.where(sort: Sort.desc).anyId();

  Future<List<ItemModel>> _newest(
    QueryBuilder<ItemModel, ItemModel, QAfterFilterCondition> query,
  ) async => (await query.limit(500).findAll()).reversed.toList();

  Future<ItemModel?> findById(int id) async => _collection.get(id);

  Future<List<ItemModel>> findByType(ItemType type) => _newest(
    _newestFirst.filter().typeEqualTo(type).and().deletedAtIsNull(),
  );

  Future<List<ItemModel>> findSubtasks(int projectId) => _newest(
    _newestFirst.filter().parentIdEqualTo(projectId).and().deletedAtIsNull(),
  );

  Future<List<ItemModel>> searchByTitle(String query) => _newest(
    _newestFirst.filter().deletedAtIsNull().and().titleContains(
      query,
      caseSensitive: false,
    ),
  );

  Future<List<ItemModel>> filterItems({
    ItemType? type,
    bool? isUrgent,
    bool? isImportant,
    String? gtdContext,
    DateTime? dueDateFrom,
    DateTime? dueDateTo,
    int? parentId,
    bool showCompleted = false,
  }) => _newest(
    buildItemFilterQuery(
      _newestFirst,
      type: type,
      isUrgent: isUrgent,
      isImportant: isImportant,
      gtdContext: gtdContext,
      dueDateFrom: dueDateFrom,
      dueDateTo: dueDateTo,
      parentId: parentId,
      showCompleted: showCompleted,
    ),
  );

  /// Count subtasks for rollup — O(1) with index.
  Future<int> countSubtasks(int projectId) async =>
      _collection
          .filter()
          .parentIdEqualTo(projectId)
          .and()
          .deletedAtIsNull()
          .count();

  Future<int> countCompletedSubtasks(int projectId) async =>
      _collection
          .filter()
          .parentIdEqualTo(projectId)
          .and()
          .deletedAtIsNull()
          .and()
          .isCompletedEqualTo(true)
          .count();

  // Reminder reads (item_reminder_queries.dart); never display lists.
  Future<List<ItemModel>> findRemindable({
    required DateTime from,
    required int limit,
  }) => findRemindableItems(_collection, from: from, limit: limit);

  Future<List<ItemModel>> findDueInWindow({
    required DateTime from,
    required DateTime toExclusive,
  }) => findItemsDueInWindow(_collection, from: from, toExclusive: toExclusive);

  Future<List<ItemModel>> findForCalendar(DateTime from, DateTime to) =>
      findCalendarItems(_collection, from: from, toExclusive: to);

  // --- Writes ---

  Future<int> save(ItemModel model) async =>
      _isarService.db.writeTxn(() => _collection.put(model));

  /// Saves multiple models in a single transaction (used for recurring task
  /// completion).
  Future<void> saveAll(List<ItemModel> models) async =>
      _isarService.db.writeTxn(() => _collection.putAll(models));

  Future<void> softDelete(int id) async {
    await _isarService.db.writeTxn(() async {
      final model = await _collection.get(id);
      if (model == null) return;
      model.deletedAt = DateTime.now();
      await _collection.put(model);
    });
  }

  Future<void> restoreItem(int id) async {
    await _isarService.db.writeTxn(() async {
      final model = await _collection.get(id);
      if (model == null) return;
      model.deletedAt = null;
      await _collection.put(model);
    });
  }

  /// Returns a sorted list of distinct, non-null GTD context strings
  /// from all active (non-deleted) items.
  ///
  /// Queries only the gtdContext field — avoids loading full ItemModel
  /// objects for what is logically a projection query.
  Future<List<String>> findDistinctGtdContexts() async {
    final models =
        await _collection
            .filter()
            .deletedAtIsNull()
            .gtdContextIsNotNull()
            .findAll();
    return models.map((m) => m.gtdContext!).toSet().toList()..sort();
  }

  // --- Watch ---

  Stream<void> watchLazy() =>
      _isarService.db.collection<ItemModel>().watchLazy();
}
