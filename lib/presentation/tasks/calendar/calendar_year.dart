import 'package:agenda/application/tasks/calendar/calendar_state.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/calendar/show_now.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The year: a card per month with how many tasks it has and how many are
/// done.
class CalendarYear extends StatelessWidget {
  const CalendarYear({
    required this.state,
    required this.onOpenMonth,
    super.key,
  });

  final CalendarState state;
  final ValueChanged<DateTime> onOpenMonth;

  @override
  Widget build(BuildContext context) {
    final large = MediaQuery.textScalerOf(context).scale(10) > 14;
    return LayoutBuilder(
      builder: (context, box) {
        final columns = large ? 1 : (box.maxWidth > 560 ? 4 : 2);
        const gap = 8.0;
        final width = (box.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var month = 1; month <= 12; month++)
              SizedBox(
                width: width.floorToDouble(),
                child: _month(context, DateTime(state.day.year, month)),
              ),
          ],
        );
      },
    );
  }

  Widget _month(BuildContext context, DateTime month) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tasks = [
      for (final MapEntry(key: day, value: entries) in state.entries.entries)
        if (day.month == month.month) ...entries,
    ];
    final done = tasks.where((e) => e.item.isCompleted).length;
    final now = state.today;
    final isNow = now.year == month.year && now.month == month.month;
    final quiet = theme.textTheme.bodySmall?.copyWith(
      color: cs.onSurfaceVariant,
    );
    final card = Material(
      color: cs.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side:
            isNow ? BorderSide(color: cs.primary, width: 2) : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onOpenMonth(month),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                toBeginningOfSentenceCase(
                  DateFormat.MMMM(l10n.localeName).format(month),
                ),
                style: theme.textTheme.titleMedium,
              ),
              Text(l10n.calendarCount(tasks.length), style: quiet),
              Text(tasks.isEmpty ? '' : l10n.calendarDone(done), style: quiet),
              ExcludeSemantics(
                child: LinearProgressIndicator(
                  value: tasks.isEmpty ? 0 : done / tasks.length,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                  backgroundColor: cs.surfaceContainerHighest,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return isNow ? ShowNow(child: card) : card;
  }
}
