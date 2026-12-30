import 'package:agenda/domain/tasks/calendar/calendar_entries.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:agenda/domain/tasks/calendar/day_part.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/infrastructure/tasks/recurrence_engine_impl.dart';
import 'package:flutter_test/flutter_test.dart';

Item _item(
  int id,
  DateTime? due, {
  int? time,
  String? rule,
  bool done = false,
}) =>
    Item(
      id: id,
      type: ItemType.task,
      title: 'Task $id',
      dueDate: due,
      dueTimeMinutes: time,
      recurrenceRule: rule,
      isCompleted: done,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

void main() {
  group('calendarRange', () {
    test('a week starts on Monday, also across a year', () {
      // 2026-12-30 is a Wednesday.
      final range = calendarRange(CalendarView.week, DateTime(2026, 12, 30));
      expect(range.from, DateTime(2026, 12, 28));
      expect(range.toExclusive, DateTime(2027, 1, 4));
    });

    test('a month is shown in whole weeks', () {
      final range = calendarRange(CalendarView.month, DateTime(2026, 12, 30));
      expect(range.from, DateTime(2026, 11, 30));
      expect(range.toExclusive, DateTime(2027, 1, 4));
      // Four weeks exactly: February 2027 starts on a Monday.
      final short = calendarRange(CalendarView.month, DateTime(2027, 2, 10));
      expect(short.from, DateTime(2027, 2));
      expect(short.toExclusive, DateTime(2027, 3));
    });

    test('a year is that year', () {
      final range = calendarRange(CalendarView.year, DateTime(2026, 5, 5));
      expect(range.from, DateTime(2026));
      expect(range.toExclusive, DateTime(2027));
      expect(daysBetween(range.from, range.toExclusive), hasLength(365));
    });
  });

  test('moving a month keeps the day, or takes the last one', () {
    DateTime move(DateTime day, int by) =>
        shiftCalendar(CalendarView.month, day, by);
    expect(move(DateTime(2027, 1, 31), 1), DateTime(2027, 2, 28));
    expect(move(DateTime(2027, 1, 15), -1), DateTime(2026, 12, 15));
    expect(
      shiftCalendar(CalendarView.year, DateTime(2028, 2, 29), 1),
      DateTime(2029, 2, 28),
    );
    expect(
      shiftCalendar(CalendarView.week, DateTime(2026, 12, 30), 1),
      DateTime(2027, 1, 6),
    );
  });

  test('the parts of the day meet at 12:00 and 18:00', () {
    expect(DayPart.of(0), DayPart.morning);
    expect(DayPart.of(719), DayPart.morning);
    expect(DayPart.of(720), DayPart.afternoon);
    expect(DayPart.of(1079), DayPart.afternoon);
    expect(DayPart.of(1080), DayPart.evening);
    expect(DayPart.of(1439), DayPart.evening);
    for (final part in DayPart.values) {
      expect(DayPart.of(part.suggestedMinutes), part);
    }
  });

  group('calendarEntries', () {
    Map<DateTime, List<CalendarEntry>> entries(
      List<Item> items, {
      required DateTime today,
    }) => calendarEntries(
      items,
      from: DateTime(2026, 12, 28),
      toExclusive: DateTime(2027, 1, 4),
      today: today,
      engine: const RecurrenceEngineImpl(),
    );

    test('groups by day, without a time first', () {
      final day = DateTime(2026, 12, 30);
      final result = entries([
        _item(1, day, time: 600),
        _item(2, day, time: 480),
        _item(3, DateTime(2026, 12, 30, 15)),
        _item(4, DateTime(2027, 1, 4)),
        _item(5, null),
      ], today: day);
      expect(result.keys, [day]);
      expect(result[day]!.map((e) => e.item.id), [3, 2, 1]);
    });

    test('a daily task comes back on the days ahead, not on past ones', () {
      final result = entries([
        _item(1, DateTime(2026, 12, 28), rule: 'FREQ=DAILY'),
      ], today: DateTime(2026, 12, 31, 9));
      expect(result.keys, [
        DateTime(2026, 12, 28),
        DateTime(2026, 12, 31),
        DateTime(2027),
        DateTime(2027, 1, 2),
        DateTime(2027, 1, 3),
      ]);
      expect(result[DateTime(2026, 12, 28)]!.single.isRepeat, isFalse);
      expect(result[DateTime(2027)]!.single.isRepeat, isTrue);
    });

    test('one due before the range comes back inside it', () {
      final result = entries([
        _item(1, DateTime(2026, 12, 23), rule: 'FREQ=WEEKLY'),
      ], today: DateTime(2026, 12, 20));
      expect(result.keys, [DateTime(2026, 12, 30)]);
    });

    test('a completed recurring task does not come back', () {
      final result = entries([
        _item(1, DateTime(2026, 12, 28), rule: 'FREQ=DAILY', done: true),
      ], today: DateTime(2026, 12, 28));
      expect(result.keys, [DateTime(2026, 12, 28)]);
    });
  });
}
