import 'package:agenda/application/tasks/calendar/calendar_state.dart';
import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/tasks/calendar/calendar_entries.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_tile.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The month: every day with a dot for each task, up to three.
class CalendarMonth extends StatelessWidget {
  const CalendarMonth({
    required this.state,
    required this.onOpenDay,
    super.key,
  });

  static const int _dots = 3;

  final CalendarState state;
  final ValueChanged<DateTime> onOpenDay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final range = calendarRange(CalendarView.month, state.day);
    final days = daysBetween(range.from, range.toExclusive);
    return Column(
      children: [
        ExcludeSemantics(
          child: Row(
            children: [
              for (final day in days.take(7))
                Expanded(
                  child: Text(
                    DateFormat.EEEEE(l10n.localeName).format(day),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
            ],
          ),
        ),
        for (var week = 0; week < days.length; week += 7)
          Row(
            children: [
              for (final day in days.skip(week).take(7))
                Expanded(child: _day(context, day)),
            ],
          ),
      ],
    );
  }

  Widget _day(BuildContext context, DateTime day) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = AgendaColors.of(context);
    final entries = state.on(day);
    final isToday = day == state.today;
    final ink = switch (day) {
      _ when isToday => colors.onFill,
      _ when day.month != state.day.month => cs.onSurfaceVariant,
      _ => cs.onSurface,
    };
    void open() => onOpenDay(day);
    return Semantics(
      button: true,
      excludeSemantics: true,
      onTap: open,
      label:
          '${DateFormat.MMMMEEEEd(l10n.localeName).format(day)}, '
          '${l10n.calendarCount(entries.length)}',
      child: InkWell(
        onTap: open,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              Container(
                constraints: const BoxConstraints(minHeight: 36, minWidth: 36),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isToday ? colors.fill : null,
                ),
                child: Text(
                  '${day.day}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: ink,
                    fontWeight:
                        day.month == state.day.month
                            ? FontWeight.w700
                            : FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(
                height: 14,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 3,
                  children: [
                    for (final e in entries.take(_dots)) _dot(context, e),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dot(BuildContext context, CalendarEntry entry) => Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: calendarTone(context, entry).$1,
      border: Border.all(color: Theme.of(context).colorScheme.outline),
    ),
  );
}
