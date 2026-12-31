import 'dart:async';

import 'package:agenda/application/tasks/calendar/calendar_cubit.dart';
import 'package:agenda/application/tasks/calendar/calendar_state.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_day.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_header.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_month.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_week.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_year.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The Calendário view: the tasks by hour, by part of the day, by day of the
/// month and by month (UX-11).
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late final CalendarCubit _cubit = context.read<CalendarCubit>();
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    unawaited(_cubit.start());
    // The app may come back on another day.
    _lifecycle = AppLifecycleListener(
      onResume: () => unawaited(_cubit.reload()),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _show(CalendarView view, [DateTime? day]) =>
      unawaited(_cubit.show(view, day: day));

  void _add(DateTime day, int? minutes) =>
      openTaskForm(context, draft: draftOn(day, minutes: minutes));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<CalendarCubit>().state;
    return Scaffold(
      // The views and the date stay in place; only the tasks scroll.
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: ViewSwitcher<CalendarView>(
              options: {
                CalendarView.day: l10n.calendarDay,
                CalendarView.week: l10n.calendarWeek,
                CalendarView.month: l10n.calendarMonth,
                CalendarView.year: l10n.calendarYear,
              },
              selected: state.view,
              onSelected: _show,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: CalendarHeader(
              state: state,
              onStep: (by) => unawaited(_cubit.step(by)),
              onToday: () => unawaited(_cubit.goToToday()),
            ),
          ),
          Expanded(
            child: ListView(
              key: ValueKey(state.view),
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 20),
              children: [
                if (state.failed)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(l10n.errorLoadFailed),
                  )
                else
                  _body(state),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(CalendarState state) => switch (state.view) {
    CalendarView.day => CalendarDay(
      state: state,
      onOpen: (item) => openItem(context, item),
      onAdd: (minutes) => _add(state.day, minutes),
    ),
    CalendarView.week => CalendarWeek(
      state: state,
      onOpenDay: (day) => _show(CalendarView.day, day),
      onAdd: _add,
    ),
    CalendarView.month => CalendarMonth(
      state: state,
      onOpenDay: (day) => _show(CalendarView.day, day),
    ),
    CalendarView.year => CalendarYear(
      state: state,
      onOpenMonth: (month) => _show(CalendarView.month, month),
    ),
  };
}
