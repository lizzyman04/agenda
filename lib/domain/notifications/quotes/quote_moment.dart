import 'package:agenda/domain/notifications/rules/hemisphere.dart';

/// Morning from 05:00, afternoon from 12:00, evening from 18:00.
enum DayPeriod { morning, afternoon, evening }

/// Start: days 1-7. Middle: 12-18. End: 25 on. Between: the rest.
enum MonthPart { start, middle, end, between }

enum Season { spring, summer, autumn, winter }

/// What a piece of advice needs from the moment it is read.
enum QuoteTheme {
  morning,
  afternoon,
  evening,
  workday,
  weekend,
  monthStart,
  monthEnd,
}

/// The hour, weekday, part of the month and season a quote is read in.
final class QuoteMoment {
  QuoteMoment(DateTime at, Hemisphere hemisphere)
    : period = switch (at.hour) {
        >= 5 && < 12 => DayPeriod.morning,
        >= 12 && < 18 => DayPeriod.afternoon,
        _ => DayPeriod.evening,
      },
      weekday = at.weekday,
      monthPart = switch (at.day) {
        <= 7 => MonthPart.start,
        >= 12 && <= 18 => MonthPart.middle,
        >= 25 => MonthPart.end,
        _ => MonthPart.between,
      },
      season = _seasonOf(at, hemisphere);

  final DayPeriod period;

  /// `DateTime.monday` to `DateTime.sunday`.
  final int weekday;
  final MonthPart monthPart;
  final Season season;

  /// The themes that hold now, one per part of the moment.
  List<QuoteTheme> get themes => [
    switch (period) {
      DayPeriod.morning => QuoteTheme.morning,
      DayPeriod.afternoon => QuoteTheme.afternoon,
      DayPeriod.evening => QuoteTheme.evening,
    },
    if (weekday >= DateTime.saturday)
      QuoteTheme.weekend
    else
      QuoteTheme.workday,
    if (monthPart == MonthPart.start) QuoteTheme.monthStart,
    if (monthPart == MonthPart.end) QuoteTheme.monthEnd,
  ];

  // Usual first days of each season: 20 Mar, 21 Jun, 22 Sep, 21 Dec.
  static Season _seasonOf(DateTime at, Hemisphere hemisphere) {
    final day = at.month * 100 + at.day;
    final north = switch (day) {
      >= 320 && < 621 => Season.spring,
      >= 621 && < 922 => Season.summer,
      >= 922 && < 1221 => Season.autumn,
      _ => Season.winter,
    };
    if (hemisphere == Hemisphere.north) return north;
    return Season.values[(north.index + 2) % Season.values.length];
  }
}
