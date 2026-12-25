import 'package:agenda/domain/notifications/quotes/advice_en.dart';
import 'package:agenda/domain/notifications/quotes/advice_pt.dart';
import 'package:agenda/domain/notifications/quotes/moments_en.dart';
import 'package:agenda/domain/notifications/quotes/moments_pt.dart';
import 'package:agenda/domain/notifications/quotes/quote_book.dart';
import 'package:agenda/domain/notifications/quotes/when_en.dart';
import 'package:agenda/domain/notifications/quotes/when_pt.dart';

const QuoteBook quotesEn = QuoteBook(
  periods: periodsEn,
  weekdays: weekdaysEn,
  months: monthsEn,
  seasons: seasonsEn,
  anytime: anytimeEn,
  themed: themedEn,
);

const QuoteBook quotesPt = QuoteBook(
  periods: periodsPt,
  weekdays: weekdaysPt,
  months: monthsPt,
  seasons: seasonsPt,
  anytime: anytimePt,
  themed: themedPt,
);

/// The quotes for [localeCode]: English for `'en'`, Portuguese for
/// any other code (the app default).
QuoteBook quotesFor(String localeCode) =>
    localeCode == 'en' ? quotesEn : quotesPt;
