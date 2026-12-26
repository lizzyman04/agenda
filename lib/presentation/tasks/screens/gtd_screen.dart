import 'dart:async';

import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_reload.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/app_empty_state.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/tasks/widgets/task_card.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The GTD view: open tasks by context, then what waits on someone
/// (TASK-09). The chips narrow it to one context.
class GtdScreen extends StatefulWidget {
  const GtdScreen({super.key});

  @override
  State<GtdScreen> createState() => _GtdScreenState();
}

class _GtdScreenState extends State<GtdScreen> {
  String? _only;

  static bool _has(String? text) => text != null && text.trim().isNotEmpty;

  Widget _card(Item item, {String? detail}) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: TaskCard(
      item: item,
      detail: detail,
      onComplete: () => unawaited(completeWithUndo(context, item)),
      onDelete: () => context.read<TaskListCubit>().softDelete(item.id),
      onTap: () => openItem(context, item),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<TaskListCubit>().state;
    if (state is TaskListInitial || state is TaskListLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state is TaskListError) {
      return Center(child: Text(l10n.errorLoadFailed));
    }
    final items = currentItemsFromState(state);
    final contexts = <String, List<Item>>{};
    for (final item in items.where((i) => _has(i.gtdContext))) {
      contexts.putIfAbsent(item.gtdContext!.trim(), () => []).add(item);
    }
    final waiting = items.where((i) => _has(i.waitingFor)).toList();
    if (contexts.isEmpty && waiting.isEmpty) {
      return AppEmptyState(
        icon: Icons.label_outline,
        heading: l10n.noGtdContexts,
        body: l10n.gtdEmptyBody,
      );
    }
    final names = contexts.keys.toList()..sort();
    // The last task of the chosen context may just have been completed.
    final only = contexts.containsKey(_only) ? _only : null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
      children: [
        if (names.length > 1)
          Wrap(
            spacing: 8,
            children: [
              for (final name in [null, ...names])
                ChoiceChip(
                  label: Text(name ?? l10n.gtdAllContexts),
                  selected: name == only,
                  onSelected: (_) => setState(() => _only = name),
                ),
            ],
          ),
        for (final name in only == null ? names : [only]) ...[
          TaskGroupTitle(name),
          for (final item in contexts[name]!) _card(item),
        ],
        if (only == null && waiting.isNotEmpty) ...[
          TaskGroupTitle(l10n.fieldWaitingFor),
          for (final item in waiting)
            _card(item, detail: l10n.waitingOn(item.waitingFor!.trim())),
        ],
      ],
    );
  }
}
