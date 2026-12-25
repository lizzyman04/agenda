import 'package:agenda/core/failures/failure.dart';
import 'package:agenda/domain/tasks/today_plan.dart';

/// State of the Hoje screen's tasks.
sealed class TodayState {
  const TodayState();
}

/// Nothing read yet.
final class TodayLoading extends TodayState {
  const TodayLoading();
}

/// The tasks of [day], ready to show.
final class TodayLoaded extends TodayState {
  const TodayLoaded({required this.day, required this.plan});

  final DateTime day;
  final TodayPlan plan;
}

/// The tasks could not be read.
final class TodayError extends TodayState {
  const TodayError(this.failure);

  final Failure failure;
}
