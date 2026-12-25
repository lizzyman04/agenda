import 'package:agenda/domain/notifications/model/notification_kind.dart';
import 'package:agenda/domain/notifications/model/notification_prefs.dart';
import 'package:agenda/domain/notifications/model/planned_notification.dart';
import 'package:agenda/domain/notifications/model/planner_input.dart';
import 'package:agenda/domain/notifications/model/quote_frequency.dart';
import 'package:agenda/domain/notifications/planner/quote_planner.dart';
import 'package:agenda/domain/notifications/planner/reminder_planner.dart';
import 'package:agenda/domain/notifications/planning/quote_picker.dart';
import 'package:agenda/domain/notifications/quotes/advice_en.dart';
import 'package:agenda/domain/notifications/quotes/quote_moment.dart';
import 'package:agenda/domain/notifications/quotes/quotes_catalog.dart';
import 'package:agenda/domain/notifications/rules/day_math.dart';
import 'package:agenda/domain/notifications/rules/hemisphere.dart';
import 'package:flutter_test/flutter_test.dart';

// Tuesday 2026-10-13 10:00.
final DateTime _now = DateTime(2026, 10, 13, 10);

NotificationPrefs _prefs({
  int minutes = 540,
  QuoteFrequency frequency = QuoteFrequency.daily,
  bool enabled = true,
}) => NotificationPrefs.defaults().copyWith(
  quoteMinutes: minutes,
  quoteFrequency: frequency,
  quoteSeed: 42,
  enabled: {NotificationKind.motivationalQuote: enabled},
);

PlannerInput _input(NotificationPrefs prefs, {DateTime? now}) =>
    PlannerInput(now: now ?? _now, prefs: prefs, quotes: quotesPt);

List<String> _days(List<PlannedNotification> out) => [
  for (final e in out) '${e.fireAt.month}-${e.fireAt.day}',
];

void main() {
  group('seededPermutation', () {
    test('is a stable permutation that depends on the seed', () {
      final a = seededPermutation(50, 7);
      expect(a, seededPermutation(50, 7));
      expect(a.toSet(), {for (var i = 0; i < 50; i++) i});
      expect(a, isNot(seededPermutation(50, 8)));
    });

    test('handles lengths 0 and 1', () {
      expect(seededPermutation(0, 3), isEmpty);
      expect(seededPermutation(1, 3), [0]);
    });
  });

  group('pickQuote', () {
    test('50 consecutive slots give 50 distinct quotes', () {
      final picked = {
        for (var i = 1000; i < 1050; i++) pickQuote(anytimeEn, i, 9),
      };
      expect(picked, hasLength(50));
    });

    test('empty list is null and a negative index does not throw', () {
      expect(pickQuote(const [], 3, 1), isNull);
      expect(pickQuote(anytimeEn, -7, 1), isNotNull);
    });
  });

  group('QuotePlanner', () {
    const planner = QuotePlanner();

    test('daily after 09:00 plans 7 slots starting tomorrow', () {
      final out = planner.plan(_input(_prefs()));
      expect(out, hasLength(7));
      expect(_days(out).first, '10-14');
      expect(_days(out).last, '10-20');
      expect(out.first.fireAt.hour, 9);
    });

    test('daily at 20:00 includes today', () {
      final out = planner.plan(_input(_prefs(minutes: 1200)));
      expect(out, hasLength(7));
      expect(_days(out).first, '10-13');
      expect(out.first.fireAt.hour, 20);
    });

    test('weekly plans the next 7 Mondays', () {
      final out = planner.plan(
        _input(_prefs(frequency: QuoteFrequency.weekly)),
      );
      expect(out, hasLength(7));
      expect(_days(out).first, '10-19');
      expect(_days(out)[1], '10-26');
      expect(out.every((e) => e.fireAt.weekday == DateTime.monday), isTrue);
    });

    test('ids are unique and carry the quote type', () {
      final out = planner.plan(_input(_prefs()));
      expect(out.map((e) => e.id).toSet(), hasLength(7));
      expect(out.every((e) => e.id % 10 == 1), isTrue);
      expect(out.every((e) => e.subject.isNotEmpty), isTrue);
    });

    test('disabled (default) or no quotes plans nothing', () {
      expect(planner.plan(_input(_prefs(enabled: false))), isEmpty);
      expect(
        planner.plan(
          PlannerInput(now: _now, prefs: NotificationPrefs.defaults()),
        ),
        isEmpty,
      );
      expect(
        planner.plan(PlannerInput(now: _now, prefs: _prefs())),
        isEmpty,
      );
    });

    test('random picks one day in every three, from 08:00 to 21:00', () {
      final prefs = _prefs(frequency: QuoteFrequency.random);
      final out = planner.plan(_input(prefs));
      expect(out, hasLength(7));
      final days = [for (final e in out) e.entityId];
      expect({for (final d in days) d ~/ 3}, hasLength(7));
      final minutes = [for (final e in out) minutesOfDay(e.fireAt)];
      expect(minutes.every((m) => m >= 480 && m < 1260), isTrue);
      expect(minutes.toSet().length, greaterThan(3));
      final gaps = {for (var i = 1; i < 7; i++) days[i] - days[i - 1]};
      expect(gaps.length, greaterThan(1));
    });

    test('planning again later keeps the random quotes still ahead', () {
      final prefs = _prefs(frequency: QuoteFrequency.random);
      final before = planner.plan(_input(prefs));
      final after = planner.plan(
        _input(prefs, now: before[1].fireAt.add(const Duration(minutes: 1))),
      );
      expect(
        [for (final e in after.take(5)) (e.id, e.fireAt, e.subject)],
        [for (final e in before.skip(2)) (e.id, e.fireAt, e.subject)],
      );
    });

    test('a quote held by quiet hours suits the time it is read', () {
      final first = planner.plan(_input(_prefs(minutes: 1380))).first;
      expect(first.fireAt.hour, 23);
      final read = QuoteMoment(DateTime(2026, 10, 14, 7), Hemisphere.south);
      expect(
        first.subject,
        quotesPt.quoteFor(read, slot: first.entityId, seed: 42),
      );
    });

    test('quiet hours defer a 23:00 quote to 07:00 next day', () {
      final result = const ReminderPlanner([QuotePlanner()]).plan(
        _input(_prefs(minutes: 1380)),
      );
      final first = result.planned.first.fireAt;
      expect([first.month, first.day, first.hour], [10, 14, 7]);
    });
  });
}
