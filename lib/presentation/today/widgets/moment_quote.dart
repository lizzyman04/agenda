import 'package:agenda/core/utils/device_hemisphere.dart';
import 'package:agenda/domain/notifications/quotes/quote_moment.dart';
import 'package:agenda/domain/notifications/quotes/quotes_catalog.dart';
import 'package:agenda/domain/notifications/rules/day_math.dart';
import 'package:flutter/material.dart';

/// One quote for this part of the day; it changes morning, afternoon and
/// evening, and stays the same in between.
class MomentQuote extends StatelessWidget {
  const MomentQuote({required this.now, super.key});

  final DateTime now;

  /// The quote [locale] shows at [now].
  static String textFor(DateTime now, Locale locale) {
    final code = locale.languageCode;
    final moment = QuoteMoment(now, deviceHemisphere(code));
    // After midnight it is still the evening of the day before.
    final day = epochDay(now) - (now.hour < 5 ? 1 : 0);
    // Five steps a day, so each part of the day also varies what it names.
    final slot = day * 5 + moment.period.index;
    return quotesFor(code).quoteFor(moment, slot: slot, seed: 135);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
      child: Text(
        textFor(now, Localizations.localeOf(context)),
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
