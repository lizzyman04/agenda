import 'package:agenda/domain/tasks/calendar/calendar_entries.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:equatable/equatable.dart';

/// What the calendar shows.
final class CalendarState extends Equatable {
  const CalendarState({
    required this.view,
    required this.day,
    required this.now,
    this.entries = const {},
    this.loading = true,
    this.failed = false,
  });

  final CalendarView view;

  /// The day in focus; the week, month or year shown is the one around it.
  final DateTime day;

  /// When the tasks were last read.
  final DateTime now;

  /// Tasks by day. Days without any are left out.
  final Map<DateTime, List<CalendarEntry>> entries;
  final bool loading;
  final bool failed;

  DateTime get today => DateTime(now.year, now.month, now.day);

  /// Whether today is among the days shown.
  bool get showsToday {
    if (view == CalendarView.month) {
      return day.year == today.year && day.month == today.month;
    }
    final range = calendarRange(view, day);
    return !today.isBefore(range.from) && today.isBefore(range.toExclusive);
  }

  List<CalendarEntry> on(DateTime day) => entries[day] ?? const [];

  @override
  List<Object?> get props => [view, day, now, entries, loading, failed];
}
