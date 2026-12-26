import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/today/widgets/task_block.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// The due date and time of [item] in the app language, or null without
/// either. [showDate] false leaves only the time, for a list of one day.
String? dueText(BuildContext context, Item item, {bool showDate = true}) {
  final due = item.dueDate;
  final time = item.dueTimeMinutes;
  final parts = [
    if (showDate && due != null)
      DateFormat.MMMEd(AppLocalizations.of(context).localeName).format(due),
    if (time != null) formatDayMinutes(time),
  ];
  return parts.isEmpty ? null : parts.join(', ');
}
