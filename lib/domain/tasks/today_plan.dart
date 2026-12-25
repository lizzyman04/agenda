import 'package:agenda/core/constants/app_constants.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';

/// The tasks of one day in 1-3-5 slots.
///
/// A task belongs to the day when it is open and due by then, when it was
/// due by then and completed on that day, or when the user planned it.
/// Nothing is dropped: what does not fit a slot is in [more].
final class TodayPlan {
  const TodayPlan({
    this.big,
    this.medium = const [],
    this.small = const [],
    this.more = const [],
  });

  /// Sorts [items] into the slots of [day]. A task in [planned] takes the
  /// slot chosen there; the others go by their own size, and a task with no
  /// size counts as small.
  factory TodayPlan.of(
    Iterable<Item> items, {
    required DateTime day,
    Map<int, SizeCategory> planned = const {},
  }) {
    final tasks =
        items
            .where((i) => planned.containsKey(i.id) || _belongsTo(i, day))
            .where((i) => i.type != ItemType.project && i.deletedAt == null)
            .toList()
          ..sort((a, b) => _compare(a, b, planned));
    final big = <Item>[];
    final medium = <Item>[];
    final small = <Item>[];
    final more = <Item>[];
    for (final item in tasks) {
      final (slot, max) = switch (planned[item.id] ?? item.sizeCategory) {
        SizeCategory.big => (big, AppConstants.rule135BigTasks),
        SizeCategory.medium => (medium, AppConstants.rule135MediumTasks),
        _ => (small, AppConstants.rule135SmallTasks),
      };
      (slot.length < max ? slot : more).add(item);
    }
    return TodayPlan(
      big: big.firstOrNull,
      medium: medium,
      small: small,
      more: more,
    );
  }

  final Item? big;
  final List<Item> medium;
  final List<Item> small;

  /// Tasks of the day beyond the 1-3-5 limits.
  final List<Item> more;

  List<Item> get all => [if (big case final b?) b, ...medium, ...small, ...more];
  int get total => all.length;
  int get left => all.where((i) => !i.isCompleted).length;

  static bool _belongsTo(Item item, DateTime day) {
    final due = item.dueDate;
    if (due == null) return false;
    final next = DateTime(day.year, day.month, day.day + 1);
    if (!due.isBefore(next)) return false;
    if (!item.isCompleted) return true;
    final done = item.completedAt;
    return done != null &&
        done.year == day.year &&
        done.month == day.month &&
        done.day == day.day;
  }

  /// Open first, then planned, then by due day, time and age.
  static int _compare(Item a, Item b, Map<int, SizeCategory> planned) {
    int rank({required bool first}) => first ? 0 : 1;
    final far = DateTime(9999);
    DateTime dueDay(Item i) {
      final d = i.dueDate ?? far;
      return DateTime(d.year, d.month, d.day);
    }

    final keys = [
      rank(first: !a.isCompleted).compareTo(rank(first: !b.isCompleted)),
      rank(first: planned.containsKey(a.id)).compareTo(
        rank(first: planned.containsKey(b.id)),
      ),
      dueDay(a).compareTo(dueDay(b)),
      (a.dueTimeMinutes ?? 1440).compareTo(b.dueTimeMinutes ?? 1440),
      a.id.compareTo(b.id),
    ];
    return keys.firstWhere((k) => k != 0, orElse: () => 0);
  }
}
