import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/core/utils/device_hemisphere.dart';
import 'package:agenda/domain/notifications/quotes/quote_moment.dart';
import 'package:agenda/domain/notifications/quotes/quotes_catalog.dart';
import 'package:agenda/domain/notifications/rules/day_math.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart' hide DayPeriod;

/// Opens the quote of the day; a tap anywhere closes it.
Future<void> showDailyQuote(BuildContext context, DateTime now) =>
    showDialog<void>(
      context: context,
      builder: (_) => DailyQuoteDialog(now: now),
    );

/// The quote of the day as one block of colour: yellow in the morning, coral
/// in the afternoon, blue in the evening.
class DailyQuoteDialog extends StatelessWidget {
  const DailyQuoteDialog({required this.now, super.key});

  final DateTime now;

  /// Keeps the order apart from the notifications, which use their own seed.
  static const int _seed = 135;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final moment = QuoteMoment(now, deviceHemisphere(code));
    final quote = quotesFor(code).partsFor(
      moment,
      slot: epochDay(DailyQuoteCubit.dayOf(now)),
      seed: _seed,
    );
    final (fill, ink, icon) = switch (moment.period) {
      DayPeriod.morning => (colors.sun, colors.onBlock, Icons.wb_sunny),
      DayPeriod.afternoon => (colors.coral, colors.onBlock, Icons.wb_twilight),
      DayPeriod.evening => (colors.fill, colors.onFill, Icons.nightlight_round),
    };
    void close() => Navigator.of(context).pop();
    return Dialog(
      backgroundColor: fill,
      clipBehavior: Clip.antiAlias,
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      child: InkWell(
        onTap: close,
        excludeFromSemantics: true,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 44, color: ink),
              const SizedBox(height: 28),
              Text(
                quote.opening,
                style: text.titleMedium?.copyWith(color: ink),
              ),
              const SizedBox(height: 10),
              Text(
                quote.advice,
                style: text.headlineLarge?.copyWith(color: ink),
              ),
              const SizedBox(height: 32),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: ink,
                  foregroundColor: fill,
                ),
                onPressed: close,
                child: Text(l10n.dailyQuoteClose),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
