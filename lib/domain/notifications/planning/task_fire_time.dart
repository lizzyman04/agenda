import 'package:agenda/core/constants/app_constants.dart';
import 'package:agenda/domain/notifications/rules/day_math.dart';
import 'package:agenda/domain/tasks/item.dart';

/// When a task reminder fires (D-01), or null when there is nothing to fire.
///
/// A task with a due time fires `taskReminderLeadMinutes` before it; a
/// date-only task fires at [briefingMinutes] on its due day. Only the
/// calendar components of `dueDate` are used. The result is built from
/// components, so a DST change cannot shift it by an hour, and a due time
/// close to midnight normalises to the previous evening.
///
/// Returns null when the item has no due date or the fire time is not
/// strictly after [now].
DateTime? taskFireAt(
  Item item, {
  required int briefingMinutes,
  required DateTime now,
}) {
  final due = item.dueDate;
  if (due == null) return null;
  final day = startOfDay(due);
  final dueMinutes = item.dueTimeMinutes;
  final fireAt =
      dueMinutes == null
          ? atMinutes(day, briefingMinutes)
          : atMinutes(day, dueMinutes - AppConstants.taskReminderLeadMinutes);
  return fireAt.isAfter(now) ? fireAt : null;
}

/// When the "it is time" reminder of a timed task fires: at the due time.
///
/// Null for a date-only task, for a time not strictly after [now] and for a
/// time [isQuiet] rejects: held until the quiet hours end it would only say
/// that the moment has passed.
DateTime? taskOnTimeAt(
  Item item, {
  required DateTime now,
  required bool Function(DateTime at) isQuiet,
}) {
  final due = item.dueDate;
  final dueMinutes = item.dueTimeMinutes;
  if (due == null || dueMinutes == null) return null;
  final at = atMinutes(startOfDay(due), dueMinutes);
  return at.isAfter(now) && !isQuiet(at) ? at : null;
}

/// Zero-padded `HH:mm` for [minutesOfDay], with no intl dependency.
String formatHhmm(int minutesOfDay) {
  final hours = (minutesOfDay ~/ 60).toString().padLeft(2, '0');
  final minutes = (minutesOfDay % 60).toString().padLeft(2, '0');
  return '$hours:$minutes';
}
