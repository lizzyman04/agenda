import 'package:agenda/domain/tasks/today_plan.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/settings/widgets/settings_gear_button.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The date, how much of the day is left, and the way to Settings.
class TodayHeader extends StatelessWidget {
  const TodayHeader({required this.day, required this.plan, super.key});

  final DateTime day;

  /// Null while the tasks are not known.
  final TodayPlan? plan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final date = DateFormat.MMMMEEEEd(locale).format(day);
    final title = switch (plan) {
      null => l10n.navToday,
      TodayPlan(total: 0) => l10n.todayEmptyTitle,
      TodayPlan(left: 0) => l10n.todayDone,
      TodayPlan(:final left, :final total) => l10n.todayLeft(left, total),
    };
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  toBeginningOfSentenceCase(date),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Semantics(
                  header: true,
                  child: Text(title, style: theme.textTheme.headlineLarge),
                ),
              ],
            ),
          ),
        ),
        const HideAmountsButton(),
        const SettingsGearButton(),
      ],
    );
  }
}
