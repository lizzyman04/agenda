import 'package:agenda/domain/tasks/priority.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';

/// The name of [priority] in the app language.
String priorityName(AppLocalizations l10n, Priority priority) =>
    switch (priority) {
      Priority.low => l10n.priorityLow,
      Priority.medium => l10n.priorityMedium,
      Priority.high => l10n.priorityHigh,
      Priority.critical => l10n.priorityCritical,
      Priority.urgent => l10n.priorityUrgent,
    };
