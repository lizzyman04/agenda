import 'package:agenda/domain/notifications/planning/quote_picker.dart';
import 'package:agenda/domain/notifications/quotes/quote_moment.dart';

/// The quotes of one language (D-07).
///
/// A quote is an opening chosen for the hour, the weekday, the part of the
/// month or the season, followed by a piece of advice. It suits the moment
/// without announcing it: no quote says which day, month or season it is.
/// Both parts are written by hand; joining them gives thousands of quotes.
final class QuoteBook {
  const QuoteBook({
    required this.periods,
    required this.weekdays,
    required this.months,
    required this.seasons,
    required this.anytime,
    required this.themed,
  });

  final Map<DayPeriod, List<String>> periods;

  /// Keyed by `DateTime.weekday`.
  final Map<int, List<String>> weekdays;
  final Map<MonthPart, List<String>> months;
  final Map<Season, List<String>> seasons;

  /// Advice that fits any moment.
  final List<String> anytime;

  /// Advice that fits only some moments.
  final Map<QuoteTheme, List<String>> themed;

  /// The quote for [slot] at [moment] as one text.
  String quoteFor(QuoteMoment moment, {required int slot, required int seed}) {
    final (:opening, :advice) = partsFor(moment, slot: slot, seed: seed);
    return '$opening $advice';
  }

  /// The two parts of a quote; the same [seed] gives the same quote.
  ///
  /// Slots take turns opening with the hour, the weekday, the month and the
  /// season. Every third slot uses advice made for the moment; the others walk
  /// through [anytime] without repeating until it runs out.
  ({String opening, String advice}) partsFor(
    QuoteMoment moment, {
    required int slot,
    required int seed,
  }) {
    final openings = switch (slot % 4) {
      0 => periods[moment.period],
      1 => weekdays[moment.weekday],
      2 => months[moment.monthPart],
      _ => seasons[moment.season],
    };
    final fitting = [
      for (final theme in moment.themes) ...themed[theme] ?? const <String>[],
    ];
    final advice =
        slot % 3 == 2
            ? pickQuote(fitting, slot ~/ 3, seed)
            : pickQuote(anytime, slot - slot ~/ 3, seed);
    return (
      opening: pickQuote(openings ?? const [], slot ~/ 4, seed) ?? '',
      advice: advice ?? '',
    );
  }
}
