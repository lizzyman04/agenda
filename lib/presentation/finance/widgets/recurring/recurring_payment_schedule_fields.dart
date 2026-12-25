import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/finance_form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The cycle-and-next-due-date half of the recurring payment form card.
///
/// Split out of [RecurringPaymentFormFields] so both stay under the
/// architecture line-count limit. Renders as a bare [Column] of [FieldRow]s so
/// the caller keeps ownership of the surrounding [FormCard].
class RecurringPaymentScheduleFields extends StatelessWidget {
  const RecurringPaymentScheduleFields({
    required this.cycle,
    required this.nextDueDate,
    required this.onCycleChanged,
    required this.onPickDate,
    super.key,
  });

  final RecurringCycle cycle;
  final DateTime nextDueDate;
  final ValueChanged<RecurringCycle> onCycleChanged;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Column(
      children: [
        FieldRow(
          icon: Icons.repeat_outlined,
          child: DropdownButtonFormField<RecurringCycle>(
            initialValue: cycle,
            decoration: InputDecoration(
              labelText: l10n.cycleLabel,
              border: InputBorder.none,
              isDense: true,
            ),
            items:
                RecurringCycle.values
                    .map(
                      (c) => DropdownMenuItem(
                        value: c,
                        child: Text(cycleName(l10n, c)),
                      ),
                    )
                    .toList(),
            onChanged: (val) {
              if (val != null) onCycleChanged(val);
            },
          ),
        ),
        const FieldDivider(),
        FieldRow(
          icon: Icons.calendar_today_outlined,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(
              l10n.nextDue,
              style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
            subtitle: Text(
              DateFormat('dd/MM/yyyy').format(nextDueDate),
              style: theme.textTheme.bodyMedium,
            ),
            trailing: const Icon(Icons.edit_calendar_outlined),
            onTap: onPickDate,
          ),
        ),
      ],
    );
  }
}

/// The name of [cycle], shared by the form and the list card.
String cycleName(
  AppLocalizations l10n,
  RecurringCycle cycle,
) => switch (cycle) {
  RecurringCycle.daily => l10n.cycleDaily,
  RecurringCycle.weekly => l10n.cycleWeekly,
  RecurringCycle.biweekly => l10n.cycleBiweekly,
  RecurringCycle.monthly => l10n.cycleMonthly,
  RecurringCycle.quarterly => l10n.cycleQuarterly,
  RecurringCycle.yearly => l10n.cycleYearly,
};
