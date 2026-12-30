import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';

/// The project a task belongs to. Empty until its name is read.
class ProjectRow extends StatefulWidget {
  const ProjectRow({required this.projectId, super.key});

  final int projectId;

  @override
  State<ProjectRow> createState() => _ProjectRowState();
}

class _ProjectRowState extends State<ProjectRow> {
  late final Future<Result<Item>> _project = getIt<ItemRepository>().getItem(
    widget.projectId,
  );

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: _project,
    builder:
        (context, read) => switch (read.data) {
          Success(:final value) => DetailRow(
            icon: Icons.folder_outlined,
            label: AppLocalizations.of(context).projectScreenTitle,
            value: value.title,
          ),
          _ => const SizedBox.shrink(),
        },
  );
}
