import 'dart:async';

import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Asks, deletes [item], leaves its page and offers undo.
Future<void> confirmDeleteItem(BuildContext context, Item item) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder:
        (context) => AlertDialog(
          title: Text(l10n.deleteConfirmTitle),
          content: Text(l10n.deleteConfirmBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancelButton),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              child: Text(l10n.deleteButton),
            ),
          ],
        ),
  );
  if (confirmed != true || !context.mounted) return;
  // Read before the pop: the SnackBar outlives this page and its context.
  final tasks = context.read<TaskListCubit>();
  final messenger = ScaffoldMessenger.of(context);
  unawaited(tasks.softDelete(item.id));
  Navigator.of(context).pop();
  offerUndo(
    messenger,
    l10n,
    l10n.taskDeleted,
    () => tasks.restoreItem(item.id),
  );
}
