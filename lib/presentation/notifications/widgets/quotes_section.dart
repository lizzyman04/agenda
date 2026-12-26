import 'package:agenda/domain/notifications/model/quote_frequency.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/notifications/widgets/time_setting_tile.dart';
import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';

/// Frequency and time controls for motivational quotes (D-07).
///
/// While quotes are off only a hint is shown, so the controls can never be
/// edited for a kind that will not fire. Random quotes pick their own hour, so
/// they have no time control.
class QuotesSection extends StatelessWidget {
  const QuotesSection({
    required this.enabled,
    required this.frequency,
    required this.minutes,
    required this.onFrequency,
    required this.onMinutes,
    super.key,
  });

  final bool enabled;
  final QuoteFrequency frequency;
  final int minutes;
  final ValueChanged<QuoteFrequency> onFrequency;
  final ValueChanged<int> onMinutes;

  static String _label(AppLocalizations l10n, QuoteFrequency option) =>
      switch (option) {
        QuoteFrequency.daily => l10n.notifSettingsQuoteDaily,
        QuoteFrequency.weekly => l10n.notifSettingsQuoteWeekly,
        QuoteFrequency.random => l10n.notifSettingsQuoteRandom,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return CardSection(
      title: l10n.notifSettingsQuotesHeader,
      children: [
        Padding(
          padding: const EdgeInsets.all(14),
          child:
              enabled
                  ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Text(l10n.notifSettingsQuoteFrequency),
                      ChoicePills<QuoteFrequency>(
                        options: [
                          for (final option in QuoteFrequency.values)
                            (option, _label(l10n, option)),
                        ],
                        selected: frequency,
                        onSelected: onFrequency,
                        onCard: true,
                      ),
                      if (frequency == QuoteFrequency.random)
                        Text(l10n.notifSettingsQuoteRandomHint),
                    ],
                  )
                  : Text(l10n.notifSettingsQuotesOffHint),
        ),
        if (enabled && frequency != QuoteFrequency.random)
          TimeSettingTile(
            label: l10n.notifSettingsQuoteTime,
            minutes: minutes,
            onPicked: onMinutes,
          ),
      ],
    );
  }
}
