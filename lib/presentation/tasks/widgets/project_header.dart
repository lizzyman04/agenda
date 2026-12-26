import 'package:agenda/application/tasks/project/project_state.dart';
import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/due_text.dart';
import 'package:flutter/material.dart';

/// The title, date, description and progress of a project on a blue block.
class ProjectHeader extends StatelessWidget {
  const ProjectHeader(this.state, {super.key});

  final ProjectLoaded state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AgendaColors.of(context);
    final text = Theme.of(context).textTheme;
    final project = state.project;
    final due = dueText(context, project);
    final description = project.description?.trim() ?? '';
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.fill,
        borderRadius: BorderRadius.circular(AgendaRadii.hero),
      ),
      child: DefaultTextStyle(
        style: text.bodyMedium!.copyWith(color: colors.onFill),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Text(
              project.title,
              textScaler: MediaQuery.textScalerOf(
                context,
              ).clamp(maxScaleFactor: 1.4),
              style: text.headlineLarge?.copyWith(color: colors.onFill),
            ),
            if (due != null) Text(due),
            if (description.isNotEmpty) Text(description),
            const SizedBox(height: 4),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: state.completionRatio,
                minHeight: 12,
                borderRadius: BorderRadius.circular(6),
                color: colors.onFill,
                backgroundColor: colors.onFill.withValues(alpha: 0.25),
              ),
            ),
            Text(l10n.subtasksProgress(state.completedCount, state.totalCount)),
          ],
        ),
      ),
    );
  }
}
