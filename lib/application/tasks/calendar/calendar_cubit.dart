import 'dart:async';

import 'package:agenda/application/tasks/calendar/calendar_state.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/tasks/calendar/calendar_entries.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/recurrence_engine.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Reads the tasks of the day, week, month or year in view (UX-11).
@injectable
class CalendarCubit extends Cubit<CalendarState> {
  CalendarCubit(
    this._items,
    this._engine, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(_initial((clock ?? DateTime.now)()));

  static CalendarState _initial(DateTime now) => CalendarState(
    view: CalendarView.week,
    day: DateTime(now.year, now.month, now.day),
    now: now,
  );

  final ItemRepository _items;
  final RecurrenceEngine _engine;
  final DateTime Function() _clock;
  StreamSubscription<void>? _changes;
  int _run = 0;

  /// Loads the tasks and follows changes. Safe to call again.
  Future<void> start() async {
    _changes ??= _items.watchChanges().listen((_) => unawaited(reload()));
    await reload();
  }

  /// Shows [view] around [day], or around the day already in focus.
  Future<void> show(CalendarView view, {DateTime? day}) =>
      _load(view, day ?? state.day);

  /// Moves one day, week, month or year back (-1) or forward (1).
  Future<void> step(int by) =>
      _load(state.view, shiftCalendar(state.view, state.day, by));

  Future<void> goToToday() => _load(state.view, _clock());

  /// Reads again. A calendar left on today moves on with the date.
  Future<void> reload() =>
      _load(state.view, state.day == state.today ? _clock() : state.day);

  Future<void> _load(CalendarView view, DateTime at) async {
    final run = ++_run;
    final now = _clock();
    final day = DateTime(at.year, at.month, at.day);
    final range = calendarRange(view, day);
    final moved = calendarRange(state.view, state.day) != range;
    emit(
      CalendarState(
        view: view,
        day: day,
        now: now,
        entries: moved ? const {} : state.entries,
        loading: moved || state.loading,
      ),
    );
    final result = await _items.getCalendarItems(
      from: range.from,
      toExclusive: range.toExclusive,
    );
    if (isClosed || run != _run) return;
    emit(
      CalendarState(
        view: view,
        day: day,
        now: now,
        loading: false,
        failed: result is Err,
        entries: switch (result) {
          Success(:final value) => calendarEntries(
            value,
            from: range.from,
            toExclusive: range.toExclusive,
            today: now,
            engine: _engine,
          ),
          Err() => const {},
        },
      ),
    );
  }

  @override
  Future<void> close() async {
    await _changes?.cancel();
    return super.close();
  }
}
