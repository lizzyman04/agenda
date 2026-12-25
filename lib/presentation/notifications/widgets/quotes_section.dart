import 'package:agenda/domain/notifications/model/quote_frequency.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/notifications/widgets/time_setting_tile.dart';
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
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            l10n.notifSettingsQuotesHeader,
            style: theme.textTheme.titleMedium,
          ),
        ),
        if (!enabled)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(l10n.notifSettingsQuotesOffHint),
          )
        else ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.notifSettingsQuoteFrequency),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final option in QuoteFrequency.values)
                      ChoiceChip(
                        label: Text(_label(l10n, option)),
                        selected: option == frequency,
                        onSelected: (_) => onFrequency(option),
                      ),
                  ],
                ),
                if (frequency == QuoteFrequency.random) ...[
                  const SizedBox(height: 8),
                  Text(l10n.notifSettingsQuoteRandomHint),
                ],
              ],
            ),
          ),
          if (frequency != QuoteFrequency.random)
            TimeSettingTile(
              label: l10n.notifSettingsQuoteTime,
              minutes: minutes,
              onPicked: onMinutes,
            ),
        ],
      ],
    );
  }
}
