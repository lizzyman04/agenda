import 'package:agenda/application/tasks/calendar/calendar_state.dart';
import 'package:agenda/domain/tasks/calendar/calendar_entries.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_tile.dart';
import 'package:agenda/presentation/tasks/calendar/show_now.dart';
import 'package:agenda/presentation/today/widgets/task_block.dart';
import 'package:flutter/material.dart';

/// One day by the hour. Tasks without a time come first; the hours before
/// 06:00 stay folded until one has a task or is asked for.
class CalendarDay extends StatefulWidget {
  const CalendarDay({
    required this.state,
    required this.onOpen,
    required this.onAdd,
    super.key,
  });

  final CalendarState state;
  final ValueChanged<Item> onOpen;

  /// Adds a task at the given minutes since midnight.
  final ValueChanged<int> onAdd;

  @override
  State<CalendarDay> createState() => _CalendarDayState();
}

class _CalendarDayState extends State<CalendarDay> {
  static const int _firstHour = 6;
  bool _early = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = widget.state;
    final entries = state.on(state.day);
    final untimed = [
      for (final e in entries)
        if (e.item.dueTimeMinutes == null) e,
    ];
    List<CalendarEntry> at(int hour) => [
      for (final e in entries)
        if (e.item.dueTimeMinutes case final m? when m ~/ 60 == hour) e,
    ];
    final early =
        _early || entries.any((e) => (e.item.dueTimeMinutes ?? 1440) < 360);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (untimed.isNotEmpty)
          _HourRow(
            label: l10n.calendarUntimed,
            entries: untimed,
            onOpen: widget.onOpen,
          ),
        if (!early)
          TextButton(
            style: TextButton.styleFrom(minimumSize: const Size(64, 48)),
            onPressed: () => setState(() => _early = true),
            child: Text(l10n.calendarEarly),
          ),
        for (var hour = early ? 0 : _firstHour; hour < 24; hour++)
          _HourRow(
            label: formatDayMinutes(hour * 60),
            entries: at(hour),
            isNow: state.day == state.today && state.now.hour == hour,
            onOpen: widget.onOpen,
            onAdd: () => widget.onAdd(hour * 60),
          ),
      ],
    );
  }
}

class _HourRow extends StatelessWidget {
  const _HourRow({
    required this.label,
    required this.entries,
    required this.onOpen,
    this.onAdd,
    this.isNow = false,
  });

  final String label;
  final List<CalendarEntry> entries;
  final ValueChanged<Item> onOpen;
  final VoidCallback? onAdd;
  final bool isNow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final add = AppLocalizations.of(context).calendarAdd(label);
    final hour = SizedBox(
      width: MediaQuery.textScalerOf(context).scale(48),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(
          color: isNow ? cs.primary : cs.onSurfaceVariant,
          fontWeight: isNow ? FontWeight.w800 : null,
        ),
      ),
    );
    final free = entries.isEmpty && onAdd != null;
    final row = Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.fromLTRB(8, 2, 0, 2),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: cs.outlineVariant)),
      ),
      child: Row(
        children: [
          if (free) ExcludeSemantics(child: hour) else hour,
          if (!free)
            Expanded(
              child: Column(
                spacing: 4,
                children: [
                  for (final e in entries)
                    CalendarTile(entry: e, onOpen: () => onOpen(e.item)),
                ],
              ),
            ),
          if (!free && onAdd != null)
            IconButton(
              onPressed: onAdd,
              tooltip: add,
              icon: const Icon(Icons.add),
            ),
        ],
      ),
    );
    final tile =
        free
            ? Semantics(
              button: true,
              label: add,
              child: InkWell(onTap: onAdd, child: row),
            )
            : row;
    return isNow ? ShowNow(child: tile) : tile;
  }
}
