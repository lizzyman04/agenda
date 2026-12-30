import 'package:agenda/application/tasks/calendar/calendar_state.dart';
import 'package:agenda/domain/tasks/calendar/calendar_entries.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:agenda/domain/tasks/calendar/day_part.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/calendar/week_cell.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The week: a row per day, with morning, afternoon and evening side by side.
/// Tasks without a time take a line of their own above the three.
class CalendarWeek extends StatelessWidget {
  const CalendarWeek({
    required this.state,
    required this.onOpenDay,
    required this.onAdd,
    super.key,
  });

  final CalendarState state;
  final ValueChanged<DateTime> onOpenDay;
  final void Function(DateTime day, int minutes) onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final names = {
      DayPart.morning: l10n.calendarMorning,
      DayPart.afternoon: l10n.calendarAfternoon,
      DayPart.evening: l10n.calendarEvening,
    };
    final range = calendarRange(CalendarView.week, state.day);
    final side = MediaQuery.textScalerOf(context).scale(44).clamp(48.0, 72.0);
    return Column(
      spacing: 6,
      children: [
        Row(
          children: [
            SizedBox(width: side),
            for (final name in names.values)
              Expanded(
                child: Text(
                  name,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
        for (final day in daysBetween(range.from, range.toExclusive))
          _day(context, day, names, side),
      ],
    );
  }

  Widget _day(
    BuildContext context,
    DateTime day,
    Map<DayPart, String> names,
    double side,
  ) {
    final l10n = AppLocalizations.of(context);
    final date = DateFormat.MMMMEEEEd(l10n.localeName).format(day);
    final entries = state.on(day);
    DayPart? partOf(CalendarEntry e) => switch (e.item.dueTimeMinutes) {
      null => null,
      final minutes => DayPart.of(minutes),
    };
    List<CalendarEntry> of(DayPart? part) =>
        entries.where((e) => partOf(e) == part).toList();
    final untimed = of(null);
    return Row(
      children: [
        SizedBox(width: side, child: _dayButton(context, day, date)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 4,
            children: [
              if (untimed.isNotEmpty)
                WeekCell(
                  entries: untimed,
                  label: '$date, ${l10n.calendarUntimed}',
                  onTap: () => onOpenDay(day),
                ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  for (final MapEntry(key: part, value: name) in names.entries)
                    Expanded(
                      child: WeekCell(
                        entries: of(part),
                        label: '$date, $name',
                        onTap:
                            () =>
                                of(part).isEmpty
                                    ? onAdd(day, part.suggestedMinutes)
                                    : onOpenDay(day),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dayButton(BuildContext context, DateTime day, String date) {
    final locale = AppLocalizations.of(context).localeName;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final ink = day == state.today ? cs.primary : cs.onSurface;
    return Semantics(
      button: true,
      excludeSemantics: true,
      label: date,
      onTap: () => onOpenDay(day),
      child: InkWell(
        onTap: () => onOpenDay(day),
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                DateFormat.E(locale).format(day).replaceAll('.', ''),
                maxLines: 1,
                style: theme.textTheme.labelMedium?.copyWith(color: ink),
              ),
              Text(
                '${day.day}',
                style: theme.textTheme.titleMedium?.copyWith(color: ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
