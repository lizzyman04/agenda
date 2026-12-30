import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/open_projects.dart';
import 'package:agenda/presentation/tasks/widgets/due_text.dart';
import 'package:flutter/material.dart';

/// The project picked; a null id is "no project".
typedef ProjectChoice = ({int? id});

/// Lists the open projects with their progress and deadline. Pops with a
/// [ProjectChoice].
class ProjectSheet extends StatelessWidget {
  const ProjectSheet({
    required this.projects,
    required this.selectedId,
    super.key,
  });

  final List<OpenProject> projects;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    void pick(int? id) => Navigator.of(context).pop<ProjectChoice>((id: id));
    Widget? check(int? id) =>
        id == selectedId
            ? Icon(Icons.check, color: theme.colorScheme.primary)
            : null;
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
          child: Text(l10n.projectPick, style: theme.textTheme.titleLarge),
        ),
        for (final (:project, :done, :total) in projects)
          ListTile(
            leading: const Icon(Icons.folder_outlined),
            title: Text(project.title),
            subtitle: Text(
              [
                l10n.subtasksProgress(done, total),
                if (dueText(context, project) case final due?) due,
              ].join(' · '),
            ),
            trailing: check(project.id),
            selected: project.id == selectedId,
            onTap: () => pick(project.id),
          ),
        ListTile(
          leading: const Icon(Icons.link_off),
          title: Text(l10n.projectNone),
          trailing: check(null),
          onTap: () => pick(null),
        ),
      ],
    );
  }
}
