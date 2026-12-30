import 'package:agenda/application/tasks/calendar/calendar_state.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// What is in view, with the way back, forward and to today.
class CalendarHeader extends StatelessWidget {
  const CalendarHeader({
    required this.state,
    required this.onStep,
    required this.onToday,
    super.key,
  });

  final CalendarState state;

  /// Called with -1 or 1.
  final ValueChanged<int> onStep;
  final VoidCallback onToday;

  String _title(String locale) {
    final day = state.day;
    switch (state.view) {
      case CalendarView.day:
        return DateFormat.MMMEd(locale).format(day);
      case CalendarView.week:
        final range = calendarRange(CalendarView.week, day);
        final last = range.toExclusive.subtract(const Duration(hours: 12));
        final format = DateFormat.MMMd(locale);
        return '${format.format(range.from)} – ${format.format(last)}';
      case CalendarView.month:
        return DateFormat.yMMMM(locale).format(day);
      case CalendarView.year:
        return DateFormat.y(locale).format(day);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => onStep(-1),
              tooltip: l10n.calendarPrevious,
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Semantics(
                header: true,
                liveRegion: true,
                child: Text(
                  toBeginningOfSentenceCase(_title(l10n.localeName)),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
            IconButton(
              onPressed: () => onStep(1),
              tooltip: l10n.calendarNext,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        if (!state.showsToday)
          TextButton(
            style: TextButton.styleFrom(minimumSize: const Size(64, 48)),
            onPressed: onToday,
            child: Text(l10n.navToday),
          ),
      ],
    );
  }
}
