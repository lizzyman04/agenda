import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';

/// The name of [cycle].
String cycleName(
  AppLocalizations l10n,
  RecurringCycle cycle,
) => switch (cycle) {
  RecurringCycle.daily => l10n.cycleDaily,
  RecurringCycle.weekly => l10n.cycleWeekly,
  RecurringCycle.biweekly => l10n.cycleBiweekly,
  RecurringCycle.monthly => l10n.cycleMonthly,
  RecurringCycle.quarterly => l10n.cycleQuarterly,
  RecurringCycle.yearly => l10n.cycleYearly,
};
