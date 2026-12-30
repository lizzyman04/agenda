/// How much time the calendar shows at once.
enum CalendarView { day, week, month, year }

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

DateTime _monday(DateTime d) =>
    DateTime(d.year, d.month, d.day - (d.weekday - DateTime.monday));

/// The days [view] shows around [day]: whole weeks from Monday for a week
/// and for the grid of a month.
({DateTime from, DateTime toExclusive}) calendarRange(
  CalendarView view,
  DateTime day,
) {
  switch (view) {
    case CalendarView.day:
      return (
        from: _day(day),
        toExclusive: DateTime(day.year, day.month, day.day + 1),
      );
    case CalendarView.week:
      final from = _monday(day);
      return (
        from: from,
        toExclusive: DateTime(from.year, from.month, from.day + 7),
      );
    case CalendarView.month:
      final last = _monday(DateTime(day.year, day.month + 1, 0));
      return (
        from: _monday(DateTime(day.year, day.month)),
        toExclusive: DateTime(last.year, last.month, last.day + 7),
      );
    case CalendarView.year:
      return (from: DateTime(day.year), toExclusive: DateTime(day.year + 1));
  }
}

/// [day] moved by [steps] days, weeks, months or years. The 31st becomes the
/// last day of a shorter month.
DateTime shiftCalendar(CalendarView view, DateTime day, int steps) {
  DateTime inMonth(int year, int month) {
    final last = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, day.day < last ? day.day : last);
  }

  return switch (view) {
    CalendarView.day => DateTime(day.year, day.month, day.day + steps),
    CalendarView.week => DateTime(day.year, day.month, day.day + 7 * steps),
    CalendarView.month => inMonth(day.year, day.month + steps),
    CalendarView.year => inMonth(day.year + steps, day.month),
  };
}

/// Every day from [from] until [toExclusive].
List<DateTime> daysBetween(DateTime from, DateTime toExclusive) => [
  for (
    var day = _day(from);
    day.isBefore(toExclusive);
    day = DateTime(day.year, day.month, day.day + 1)
  )
    day,
];
