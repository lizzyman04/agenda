import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/gtd/gtd_answers.dart';
import 'package:agenda/presentation/tasks/form/gtd/widgets/gtd_question.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/priority_name.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Last step of the guide: what the answers say about the task, to save it or
/// go back.
class GtdReviewNode extends StatelessWidget {
  const GtdReviewNode({
    required this.title,
    required this.answers,
    required this.l10n,
    required this.onEdit,
    required this.onSave,
    super.key,
  });

  final String title;
  final GtdAnswers answers;
  final AppLocalizations l10n;
  final VoidCallback onEdit;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final colors = AgendaColors.of(context);
    final dueDate = answers.dueDate;
    String yesNo({required bool value}) =>
        value ? l10n.gtdAnswerYes : l10n.gtdAnswerNo;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GtdQuestion(l10n.gtdReviewTitle),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: colors.fill,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: colors.onFill),
          ),
        ),
        const SizedBox(height: 10),
        DetailCard(
          children: [
            DetailRow(
              icon: Icons.event_outlined,
              label: l10n.gtdReviewDeadlineLabel,
              value:
                  dueDate == null
                      ? l10n.gtdDeadlineNoDeadline
                      : DateFormat.yMMMEd(l10n.localeName).format(dueDate),
            ),
            DetailRow(
              icon: Icons.flag_outlined,
              label: l10n.gtdReviewPriorityLabel,
              value: priorityName(l10n, answers.priority),
            ),
            DetailRow(
              icon: Icons.star_outline,
              label: l10n.gtdReviewImportantLabel,
              value: yesNo(value: answers.isImportant),
            ),
            DetailRow(
              icon: Icons.bolt,
              label: l10n.gtdReviewUrgentLabel,
              value: yesNo(value: answers.isUrgent),
            ),
            if (answers.waitingFor case final name?)
              DetailRow(
                icon: Icons.person_outline,
                label: l10n.gtdReviewDelegatedLabel,
                value: name,
              ),
            if (answers.gtdContext case final tag?)
              DetailRow(
                icon: Icons.label_outline,
                label: l10n.gtdContextLabel,
                value: tag,
              ),
          ],
        ),
        const SizedBox(height: 20),
        FilledButton(onPressed: onSave, child: Text(l10n.gtdReviewSave)),
        const SizedBox(height: 4),
        TextButton(
          style: TextButton.styleFrom(minimumSize: const Size(64, 48)),
          onPressed: onEdit,
          child: Text(l10n.gtdReviewEdit),
        ),
      ],
    );
  }
}
