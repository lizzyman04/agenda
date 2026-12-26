import 'package:agenda/domain/tasks/item.dart';

/// When a task is due, seen from one day.
enum DueGroup { overdue, today, upcoming, undated }

/// [items] by when they are due, seen from [day]: groups in enum order,
/// without the empty ones, and inside each by date, time and age.
Map<DueGroup, List<Item>> groupByDue(
  Iterable<Item> items, {
  required DateTime day,
}) {
  final today = DateTime(day.year, day.month, day.day);
  final far = DateTime(9999);
  DateTime dueDay(Item i) {
    final due = i.dueDate ?? far;
    return DateTime(due.year, due.month, due.day);
  }

  DueGroup groupOf(Item i) => switch (i.dueDate) {
    null => DueGroup.undated,
    _ when dueDay(i).isBefore(today) => DueGroup.overdue,
    _ when dueDay(i) == today => DueGroup.today,
    _ => DueGroup.upcoming,
  };

  final sorted = [...items]..sort((a, b) {
    final keys = [
      dueDay(a).compareTo(dueDay(b)),
      (a.dueTimeMinutes ?? 1440).compareTo(b.dueTimeMinutes ?? 1440),
      a.id.compareTo(b.id),
    ];
    return keys.firstWhere((k) => k != 0, orElse: () => 0);
  });
  return {
    for (final group in DueGroup.values)
      if (sorted.where((i) => groupOf(i) == group).toList() case final found
          when found.isNotEmpty)
        group: found,
  };
}
