import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/tasks/calendar/calendar_entries.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/today/widgets/task_block.dart';
import 'package:flutter/material.dart';

/// One task on the calendar: its time and title. A completed one is quiet, and
/// a repeat says so.
class CalendarTile extends StatelessWidget {
  const CalendarTile({required this.entry, required this.onOpen, super.key});

  final CalendarEntry entry;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final (fill, ink) = calendarTone(context, entry);
    final item = entry.item;
    final time = item.dueTimeMinutes;
    final mark = switch (entry) {
      _ when item.isCompleted => (Icons.check, l10n.taskCompleted),
      CalendarEntry(isRepeat: true) => (Icons.repeat, l10n.calendarRepeats),
      _ => null,
    };
    return Material(
      color: fill,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Text(
                    time == null
                        ? item.title
                        : '${formatDayMinutes(time)}  ${item.title}',
                    style: theme.textTheme.titleSmall?.copyWith(color: ink),
                  ),
                ),
                if (mark case (final icon, final label))
                  Icon(icon, size: 18, color: ink, semanticLabel: label),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Fill and text colour of [entry]: mint for a task, sun for the later days of
/// a recurring one, quiet when done.
(Color, Color) calendarTone(BuildContext context, CalendarEntry entry) {
  final colors = AgendaColors.of(context);
  final scheme = Theme.of(context).colorScheme;
  if (entry.item.isCompleted) {
    return (scheme.surfaceContainerHighest, scheme.onSurfaceVariant);
  }
  return (entry.isRepeat ? colors.sun : colors.mint, colors.onBlock);
}
