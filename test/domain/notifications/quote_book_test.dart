import 'package:agenda/core/utils/hemisphere.dart';
import 'package:agenda/domain/notifications/quotes/quote_book.dart';
import 'package:agenda/domain/notifications/quotes/quote_moment.dart';
import 'package:agenda/domain/notifications/quotes/quotes_catalog.dart';
import 'package:flutter_test/flutter_test.dart';

QuoteMoment _at(DateTime at, [Hemisphere half = Hemisphere.south]) =>
    QuoteMoment(at, half);

List<String> _openings(QuoteBook b) => [
  for (final map in [b.periods, b.weekdays, b.months, b.seasons])
    for (final list in map.values) ...list,
];

void main() {
  for (final MapEntry(key: code, value: book)
      in {'en': quotesEn, 'pt': quotesPt}.entries) {
    group('$code quotes', () {
      final advice = [
        ...book.anytime,
        for (final list in book.themed.values) ...list,
      ];

      test('every moment has openings and advice', () {
        expect(book.periods.keys, unorderedEquals(DayPeriod.values));
        expect(book.weekdays.keys, unorderedEquals([1, 2, 3, 4, 5, 6, 7]));
        expect(book.months.keys, unorderedEquals(MonthPart.values));
        expect(book.seasons.keys, unorderedEquals(Season.values));
        expect(book.themed.keys, unorderedEquals(QuoteTheme.values));
        expect(_openings(book).length * book.anytime.length, greaterThan(9999));
      });

      test('no part is repeated and every quote fits a notification', () {
        final parts = [..._openings(book), ...advice];
        final lower = {for (final p in parts) p.toLowerCase()};
        expect(lower, hasLength(parts.length));
        int longest(List<String> list) =>
            list.map((s) => s.length).reduce((a, b) => a > b ? a : b);
        final most = longest(_openings(book)) + 1 + longest(advice);
        expect(most, lessThanOrEqualTo(140));
      });

      test('no quote says which day, month or season it is', () {
        final named = RegExp(
          'segunda|terça|quarta|quinta|sexta|sábado|domingo|feira|'
          'primavera|verão|outono|inverno|(^| )mês|'
          'monday|tuesday|wednesday|thursday|friday|saturday|sunday|'
          'spring|summer|autumn|winter|month',
          caseSensitive: false,
        );
        expect([..._openings(book), ...advice].where(named.hasMatch), isEmpty);
      });

      test('a year of hours always suits the moment', () {
        for (var hour = 0; hour < 365 * 24; hour++) {
          final at = _at(DateTime(2027, 1, 1, hour));
          final quote = book.quoteFor(at, slot: hour, seed: 42);
          final fits = [
            ...book.periods[at.period]!,
            ...book.weekdays[at.weekday]!,
            ...book.months[at.monthPart]!,
            ...book.seasons[at.season]!,
          ];
          final opening = fits.where((o) => quote.startsWith('$o ')).toList();
          expect(opening, isNotEmpty, reason: quote);
          final allowed = {
            ...book.anytime,
            for (final theme in at.themes) ...book.themed[theme]!,
          };
          expect(
            opening.any((o) => allowed.contains(quote.substring(o.length + 1))),
            isTrue,
            reason: quote,
          );
        }
      });

      test('a daily quote does not come back within 60 days', () {
        final lastSeen = <String, int>{};
        for (var day = 0; day < 365; day++) {
          final quote = book.quoteFor(
            _at(DateTime(2027, 1, 1 + day, 9)),
            slot: 20000 + day,
            seed: 7,
          );
          final before = lastSeen[quote];
          if (before != null) expect(day - before, greaterThan(60));
          lastSeen[quote] = day;
        }
        expect(lastSeen.length, greaterThan(350));
      });
    });
  }

  test('quotesFor picks the book by locale', () {
    expect(quotesFor('en'), same(quotesEn));
    expect(quotesFor('pt'), same(quotesPt));
    expect(quotesFor('xx'), same(quotesPt));
  });

  group('QuoteMoment', () {
    test('splits the day at 05:00, 12:00 and 18:00', () {
      DayPeriod period(int hour) => _at(DateTime(2027, 3, 1, hour)).period;
      expect([4, 5, 11, 12, 17, 18].map(period), [
        DayPeriod.evening,
        DayPeriod.morning,
        DayPeriod.morning,
        DayPeriod.afternoon,
        DayPeriod.afternoon,
        DayPeriod.evening,
      ]);
    });

    test('seasons are opposite in each hemisphere', () {
      final christmas = DateTime(2026, 12, 25);
      expect(_at(christmas).season, Season.summer);
      expect(_at(christmas, Hemisphere.north).season, Season.winter);
      expect(_at(DateTime(2027, 3, 19)).season, Season.summer);
      expect(_at(DateTime(2027, 3, 20)).season, Season.autumn);
      expect(_at(DateTime(2027, 6, 21)).season, Season.winter);
      expect(_at(DateTime(2027, 9, 22)).season, Season.spring);
    });

    test('themes follow the weekend and the ends of the month', () {
      // Saturday 2027-01-30, then Friday 2027-01-01.
      expect(_at(DateTime(2027, 1, 30, 9)).themes, [
        QuoteTheme.morning,
        QuoteTheme.weekend,
        QuoteTheme.monthEnd,
      ]);
      expect(_at(DateTime(2027, 1, 1, 20)).themes, [
        QuoteTheme.evening,
        QuoteTheme.workday,
        QuoteTheme.monthStart,
      ]);
    });
  });

  test('hemisphereOf reads the time zone name', () {
    for (final zone in [
      'Africa/Maputo',
      'America/Sao_Paulo',
      'America/Argentina/Buenos_Aires',
      'Australia/Sydney',
    ]) {
      expect(hemisphereOf(zone), Hemisphere.south, reason: zone);
    }
    expect(hemisphereOf('Europe/Lisbon'), Hemisphere.north);
    expect(hemisphereOf('America/New_York'), Hemisphere.north);
    expect(hemisphereOf('UTC'), isNull);
    expect(hemisphereOf('Etc/GMT-2'), isNull);
  });
}
