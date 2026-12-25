import 'package:agenda/core/constants/app_constants.dart';
import 'package:agenda/domain/notifications/model/notification_kind.dart';
import 'package:agenda/domain/notifications/model/planned_notification.dart';
import 'package:agenda/domain/notifications/model/planner_input.dart';
import 'package:agenda/domain/notifications/model/quote_frequency.dart';
import 'package:agenda/domain/notifications/planner/kind_planner.dart';
import 'package:agenda/domain/notifications/planning/quote_picker.dart';
import 'package:agenda/domain/notifications/quotes/quote_moment.dart';
import 'package:agenda/domain/notifications/rules/day_math.dart';
import 'package:agenda/domain/notifications/rules/notification_id.dart';
import 'package:agenda/domain/notifications/rules/quiet_hours.dart';

/// Plans the next `AppConstants.quoteSlotsAhead` motivational quotes
/// (NOTF-08, D-07).
///
/// Off by default: it emits nothing unless the quote kind is enabled and
/// [PlannerInput.quotes] is set. Daily mode uses every day at the chosen time
/// and weekly mode uses Mondays. Random mode picks one day in every
/// `AppConstants.randomQuoteDays` and an hour of that day. A slot already past
/// is replaced by a later one. Everything comes from the persisted
/// `quoteSeed`, so planning again never moves or rewrites a quote.
final class QuotePlanner implements KindPlanner {
  const QuotePlanner();

  @override
  List<PlannedNotification> plan(PlannerInput input) {
    const kind = NotificationKind.motivationalQuote;
    final prefs = input.prefs;
    final quotes = input.quotes;
    if (!prefs.isEnabled(kind) || quotes == null) return const [];
    final planned = <PlannedNotification>[];
    for (var i = 0; planned.length < AppConstants.quoteSlotsAhead; i++) {
      final (:fireAt, :slot) = _slot(input, i);
      if (!fireAt.isAfter(input.now)) continue;
      final day = epochDay(fireAt);
      planned.add(
        PlannedNotification(
          kind: kind,
          id: notificationId(
            base: kind.idBase,
            entityId: day,
            type: kind.idType,
          ),
          fireAt: fireAt,
          entityId: day,
          subject: quotes.quoteFor(
            QuoteMoment(_readAt(input, fireAt), input.hemisphere),
            slot: slot,
            seed: prefs.quoteSeed,
          ),
        ),
      );
    }
    return planned;
  }

  // The [i]-th slot from today on, possibly already past.
  ({DateTime fireAt, int slot}) _slot(PlannerInput input, int i) {
    final prefs = input.prefs;
    final today = startOfDay(input.now);
    switch (prefs.quoteFrequency) {
      case QuoteFrequency.daily:
        final fireAt = addDays(atMinutes(today, prefs.quoteMinutes), i);
        return (fireAt: fireAt, slot: epochDay(fireAt));
      case QuoteFrequency.weekly:
        final first = nextWeekdayAt(
          input.now,
          weekday: DateTime.monday,
          minutes: prefs.quoteMinutes,
        );
        final fireAt = addDays(first, 7 * i);
        return (fireAt: fireAt, slot: epochDay(fireAt) ~/ 7);
      case QuoteFrequency.random:
        const days = AppConstants.randomQuoteDays;
        const from = AppConstants.randomQuoteFromMinutes;
        const span = AppConstants.randomQuoteToMinutes - from;
        final block = epochDay(today) ~/ days + i;
        final day = block * days + seededDraw(prefs.quoteSeed, 2 * block, days);
        final minutes =
            from + seededDraw(prefs.quoteSeed, 2 * block + 1, span);
        final date = addDays(today, day - epochDay(today));
        return (fireAt: atMinutes(date, minutes), slot: block);
    }
  }

  // Quiet hours can hold a quote until later; its text must suit that time.
  DateTime _readAt(PlannerInput input, DateTime fireAt) =>
      input.prefs.quietHoursEnabled
          ? deferOutOfQuietHours(
            fireAt,
            startMinutes: input.prefs.quietStartMinutes,
            endMinutes: input.prefs.quietEndMinutes,
          )
          : fireAt;
}
