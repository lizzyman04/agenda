import 'package:agenda/domain/tasks/calendar/calendar_entries.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_tile.dart';
import 'package:flutter/material.dart';

/// The tasks of one part of one day: up to two titles and how many more.
class WeekCell extends StatelessWidget {
  const WeekCell({
    required this.entries,
    required this.label,
    required this.onTap,
    super.key,
  });

  static const int _titles = 2;

  final List<CalendarEntry> entries;

  /// The day and part, for screen readers.
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final more = entries.length - _titles;
    return Semantics(
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      label:
          entries.isEmpty
              ? l10n.calendarAdd(label)
              : [
                label,
                l10n.calendarCount(entries.length),
                for (final e in entries) e.item.title,
              ].join(', '),
      child: Material(
        color: cs.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 60),
            padding: const EdgeInsets.all(4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 3,
              children: [
                for (final e in entries.take(_titles)) _pill(context, e),
                if (more > 0)
                  Text(
                    l10n.calendarMore(more),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _pill(BuildContext context, CalendarEntry entry) {
    final (fill, ink) = calendarTone(context, entry);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        entry.item.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: ink),
      ),
    );
  }
}
