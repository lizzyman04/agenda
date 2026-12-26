import 'dart:async';

import 'package:agenda/application/tasks/today/today_cubit.dart';
import 'package:agenda/application/tasks/today/today_state.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/today/widgets/today_board.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The 1-3-5 view: the same day and the same slots as Hoje (TASK-08).
class DayPlannerScreen extends StatelessWidget {
  const DayPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: switch (context.watch<TodayCubit>().state) {
      TodayLoading() => const Center(child: CircularProgressIndicator()),
      TodayError() => Center(
        child: Text(AppLocalizations.of(context).errorLoadFailed),
      ),
      TodayLoaded(:final plan) => ListView(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 20),
        children: [
          TodayBoard(
            plan: plan,
            onOpen: (item) => openItem(context, item),
            onToggle: (item) => toggleTask(context, item),
            onAdd: (size) => unawaited(fillSlot(context, size)),
          ),
        ],
      ),
    },
  );
}
