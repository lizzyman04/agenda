import 'dart:async';

import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:agenda/presentation/backup/screens/backup_screen.dart';
import 'package:agenda/presentation/finance/screens/finance_section_screen.dart';
import 'package:agenda/presentation/settings/screens/settings_screen.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/tasks/tasks_view.dart';
import 'package:flutter/material.dart';

/// Takes the user to where [feature] is used.
void openFeature(BuildContext context, AppFeature feature) {
  final navigator = Navigator.of(context);
  void view(TasksView view) {
    tasksView.value = view;
    appTab.value = AppTab.tasks;
  }

  void push(Widget screen) => unawaited(
    navigator.push(MaterialPageRoute<void>(builder: (_) => screen)),
  );

  switch (feature) {
    case AppFeature.calendar:
      view(TasksView.calendar);
    case AppFeature.planner:
      view(TasksView.planner);
    case AppFeature.matrix:
      view(TasksView.matrix);
    case AppFeature.gtd:
      view(TasksView.gtd);
    case AppFeature.recurringTask || AppFeature.project:
      openTaskForm(context);
    case AppFeature.budget:
      FinanceSectionScreen.open(navigator, FinanceSection.budgets);
    case AppFeature.goal:
      FinanceSectionScreen.open(navigator, FinanceSection.goals);
    case AppFeature.debt:
      FinanceSectionScreen.open(navigator, FinanceSection.debts);
    case AppFeature.recurringPayment:
      FinanceSectionScreen.open(navigator, FinanceSection.recurring);
    case AppFeature.backup:
      push(const BackupScreen());
    case AppFeature.pin:
      push(const SettingsScreen());
  }
}
