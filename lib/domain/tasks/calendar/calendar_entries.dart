import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/recurrence_engine.dart';
import 'package:equatable/equatable.dart';

/// A task on one day of the calendar.
final class CalendarEntry extends Equatable {
  const CalendarEntry(this.item, {this.isRepeat = false});

  final Item item;

  /// True on a later day of a recurring task. Only its next occurrence is
  /// stored; the later ones are worked out from the rule.
  final bool isRepeat;

  @override
  List<Object?> get props => [item.id, item.updatedAt, isRepeat];
}

/// [items] by day, for the days in `[from, toExclusive)`: tasks without a time
/// first, then by time.
///
/// An open recurring task also appears on the days it will come back, from
/// [today] on: a repeat that would lie in the past was not done and is not
/// coming.
Map<DateTime, List<CalendarEntry>> calendarEntries(
  Iterable<Item> items, {
  required DateTime from,
  required DateTime toExclusive,
  required DateTime today,
  required RecurrenceEngine engine,
}) {
  final days = <DateTime, List<CalendarEntry>>{};
  final firstRepeat = DateTime(today.year, today.month, today.day);

  void add(DateTime at, CalendarEntry entry) {
    final day = DateTime(at.year, at.month, at.day);
    if (day.isBefore(from) || !day.isBefore(toExclusive)) return;
    (days[day] ??= []).add(entry);
  }

  for (final item in items) {
    final due = item.dueDate;
    if (due == null) continue;
    add(due, CalendarEntry(item));
    final rule = item.isCompleted ? null : engine.parse(item.recurrenceRule);
    if (rule == null) continue;
    // From noon, so that a clock change cannot move a repeat to another day.
    var next = DateTime(due.year, due.month, due.day, 12);
    while (true) {
      next = engine.nextOccurrence(next, rule);
      if (!next.isBefore(toExclusive)) break;
      if (next.isBefore(firstRepeat)) continue;
      add(next, CalendarEntry(item, isRepeat: true));
    }
  }
  for (final entries in days.values) {
    entries.sort((a, b) {
      final byTime = (a.item.dueTimeMinutes ?? -1).compareTo(
        b.item.dueTimeMinutes ?? -1,
      );
      return byTime != 0 ? byTime : a.item.id.compareTo(b.item.id);
    });
  }
  return days;
}
