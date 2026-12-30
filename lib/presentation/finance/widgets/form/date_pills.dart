import 'dart:async';

import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum _Other { pick, none }

/// A date from a few common ones or from the calendar.
class DatePills extends StatelessWidget {
  const DatePills({
    required this.heading,
    required this.presets,
    required this.date,
    required this.onChanged,
    required this.first,
    required this.last,
    this.onCleared,
    super.key,
  });

  final String heading;
  final List<(DateTime, String)> presets;
  final DateTime? date;
  final ValueChanged<DateTime> onChanged;

  /// What the calendar offers. It reaches [date] even when that is outside.
  final DateTime first;
  final DateTime last;

  /// Offers "no date" when given.
  final VoidCallback? onCleared;

  Future<void> _pick(BuildContext context) async {
    final initial = date ?? first;
    // Otherwise the keyboard comes back over the save button.
    FocusManager.instance.primaryFocus?.unfocus();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: initial.isBefore(first) ? initial : first,
      lastDate: initial.isAfter(last) ? initial : last,
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final preset =
        presets.where((p) => DateUtils.isSameDay(p.$1, date)).firstOrNull;
    final custom = date != null && preset == null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormHeading(heading),
        ChoicePills<Object>(
          options: [
            ...presets,
            (
              _Other.pick,
              custom
                  ? DateFormat.yMMMd(l10n.localeName).format(date!)
                  : l10n.formPickDate,
            ),
            if (onCleared != null) (_Other.none, l10n.noDueDate),
          ],
          selected: preset?.$1 ?? (custom ? _Other.pick : _Other.none),
          onSelected:
              (choice) => switch (choice) {
                final DateTime date => onChanged(date),
                _Other.none => onCleared?.call(),
                _ => unawaited(_pick(context)),
              },
        ),
      ],
    );
  }
}

/// The dates offered for something still to pay.
List<(DateTime, String)> comingDays(AppLocalizations l10n) => [
  (dayFromToday(), l10n.dueToday),
  (dayFromToday(days: 7), l10n.inDays(7)),
  (dayFromToday(days: 30), l10n.inDays(30)),
];

/// Today with [days] or [months] added, without a time.
DateTime dayFromToday({int days = 0, int months = 0}) {
  final now = DateTime.now();
  if (months == 0) return DateTime(now.year, now.month, now.day + days);
  // The 31st plus a month stays inside the shorter month.
  final last = DateUtils.getDaysInMonth(
    now.year + (now.month + months - 1) ~/ 12,
    (now.month + months - 1) % 12 + 1,
  );
  return DateTime(
    now.year,
    now.month + months,
    now.day > last ? last : now.day,
  );
}
