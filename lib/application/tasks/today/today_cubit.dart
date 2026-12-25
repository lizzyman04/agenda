import 'dart:async';

import 'package:agenda/application/tasks/day_planner/day_planner_state.dart';
import 'package:agenda/application/tasks/today/today_state.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/domain/tasks/today_plan.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Reads the tasks of the current day (UX-05).
///
/// Separate from `TaskListCubit` on purpose: a search or filter on the task
/// list must never hide a task from Hoje.
@injectable
class TodayCubit extends Cubit<TodayState> {
  TodayCubit(this._items, {@ignoreParam DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(const TodayLoading());

  /// How far back a task finished today may have been due and still show.
  static const int _lookBackDays = 60;

  final ItemRepository _items;
  final DateTime Function() _clock;
  StreamSubscription<void>? _changes;
  Map<int, SizeCategory> _planned = const {};
  int _run = 0;

  /// Loads the day and follows changes. Safe to call again.
  Future<void> start() async {
    _changes ??= _items.watchChanges().listen((_) => unawaited(reload()));
    await reload();
  }

  /// Takes over the slots the user chose in the 1-3-5 planner.
  Future<void> usePlan(DayPlannerState plan) async {
    _planned = {
      for (final i in plan.smallTasks) i.id: SizeCategory.small,
      for (final i in plan.mediumTasks) i.id: SizeCategory.medium,
      if (plan.bigTask case final big?) big.id: SizeCategory.big,
    };
    await reload();
  }

  /// Reads again; also moves on to the new day after midnight.
  Future<void> reload() async {
    final run = ++_run;
    final day = _clock();
    final planned = _planned;
    final tomorrow = DateTime(day.year, day.month, day.day + 1);
    final results = await Future.wait([
      // A closed range: an open one also returns tasks with no due date,
      // and enough of those would push today's past the query limit.
      _items.filterItems(
        dueDateFrom: DateTime(2000),
        dueDateTo: tomorrow,
        showCompleted: false,
      ),
      _items.filterItems(
        dueDateFrom: DateTime(day.year, day.month, day.day - _lookBackDays),
        dueDateTo: tomorrow,
        showCompleted: true,
      ),
    ]);
    final found = <int, Item>{};
    for (final result in results) {
      switch (result) {
        case Success(:final value):
          found.addAll({for (final i in value) i.id: i});
        case Err(:final failure):
          if (!isClosed && run == _run) emit(TodayError(failure));
          return;
      }
    }
    // Planned tasks need no due date, so the queries can miss them.
    for (final id in planned.keys.where((id) => !found.containsKey(id))) {
      final result = await _items.getItem(id);
      if (result case Success(:final value)) found[id] = value;
    }
    if (isClosed || run != _run) return;
    emit(
      TodayLoaded(
        day: day,
        plan: TodayPlan.of(found.values, day: day, planned: planned),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _changes?.cancel();
    return super.close();
  }
}
