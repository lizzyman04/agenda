import 'package:agenda/data/tasks/item_model.dart';
import 'package:isar_community/isar.dart';

/// Every item the calendar needs for `[from, toExclusive)`: due in it, open or
/// done, plus the open recurring ones due before it, which may come back in
/// it. No cap: the year view counts them.
Future<List<ItemModel>> findCalendarItems(
  IsarCollection<ItemModel> collection, {
  required DateTime from,
  required DateTime toExclusive,
}) =>
    collection
        .filter()
        .deletedAtIsNull()
        .and()
        .dueDateIsNotNull()
        .and()
        .group(
          (q) => q
              .dueDateBetween(from, toExclusive, includeUpper: false)
              .or()
              .group(
                (r) => r
                    .isCompletedEqualTo(false)
                    .and()
                    .timeInfo((t) => t.recurrenceRuleIsNotNull())
                    .and()
                    .dueDateLessThan(from),
              ),
        )
        .findAll();
