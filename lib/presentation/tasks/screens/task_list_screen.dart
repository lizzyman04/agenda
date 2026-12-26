import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/core/constants/app_constants.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The Lista view of the Tarefas tab, with the search field.
///
/// Uses [BlocConsumer] to both rebuild the list and respond to
/// [TaskListWithPendingUndo] state by showing a 5-second undo [SnackBar].
class TaskListScreen extends StatefulWidget {
  const TaskListScreen({this.search, super.key});

  /// The text of the search field, when the parent needs to clear it.
  final TextEditingController? search;

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TaskListCubit>().start();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: TaskSearchBar(
        controller: widget.search,
        hintText: l10n.searchTasks,
        onChanged: (query) => context.read<TaskListCubit>().search(query),
      ),
      body: BlocConsumer<TaskListCubit, TaskListState>(
        listener: (context, state) {
          if (state is TaskListWithPendingUndo) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: AppConstants.undoSnackbarDuration,
                // persist defaults to `action != null` since Flutter 3.38,
                // which suppresses auto-dismiss entirely. The undo window
                // must expire on its own, so opt back out explicitly.
                persist: false,
                content: Text(l10n.taskDeleted),
                action: SnackBarAction(
                  label: l10n.undo,
                  onPressed: () => context
                      .read<TaskListCubit>()
                      .restoreItem(state.deletedItemId),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return switch (state) {
            TaskListInitial() || TaskListLoading() =>
              const Center(child: CircularProgressIndicator()),
            TaskListError() => Center(child: Text(l10n.errorLoadFailed)),
            TaskListLoaded(:final items, :final searchQuery)
                when items.isEmpty =>
              TaskListEmptyState(
                l10n: l10n,
                searchQuery: searchQuery,
                onCreate: () => openTaskForm(context),
              ),
            TaskListLoaded(:final items) ||
            TaskListWithPendingUndo(:final items) => TaskListView(
              items: items,
              onOpen: (item) => openItem(context, item),
            ),
          };
        },
      ),
    );
  }
}
