import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// The icon, name and explanation of [feature].
({IconData icon, String title, String body}) featureIntroText(
  AppLocalizations l10n,
  AppFeature feature,
) => switch (feature) {
  AppFeature.calendar => (
    icon: Icons.calendar_month_outlined,
    title: l10n.introCalendarTitle,
    body: l10n.introCalendarBody,
  ),
  AppFeature.recurringTask => (
    icon: Icons.repeat,
    title: l10n.introRecurringTaskTitle,
    body: l10n.introRecurringTaskBody,
  ),
  AppFeature.planner => (
    icon: Icons.view_agenda_outlined,
    title: l10n.introPlannerTitle,
    body: l10n.introPlannerBody,
  ),
  AppFeature.budget => (
    icon: Icons.pie_chart_outline,
    title: l10n.introBudgetTitle,
    body: l10n.introBudgetBody,
  ),
  AppFeature.matrix => (
    icon: Icons.grid_view,
    title: l10n.introMatrixTitle,
    body: l10n.introMatrixBody,
  ),
  AppFeature.recurringPayment => (
    icon: Icons.receipt_long_outlined,
    title: l10n.introRecurringPaymentTitle,
    body: l10n.introRecurringPaymentBody,
  ),
  AppFeature.goal => (
    icon: Icons.flag_outlined,
    title: l10n.introGoalTitle,
    body: l10n.introGoalBody,
  ),
  AppFeature.backup => (
    icon: Icons.backup_outlined,
    title: l10n.introBackupTitle,
    body: l10n.introBackupBody,
  ),
  AppFeature.project => (
    icon: Icons.folder_outlined,
    title: l10n.introProjectTitle,
    body: l10n.introProjectBody,
  ),
  AppFeature.debt => (
    icon: Icons.handshake_outlined,
    title: l10n.introDebtTitle,
    body: l10n.introDebtBody,
  ),
  AppFeature.gtd => (
    icon: Icons.alternate_email,
    title: l10n.introGtdTitle,
    body: l10n.introGtdBody,
  ),
  AppFeature.pin => (
    icon: Icons.lock_outline,
    title: l10n.introPinTitle,
    body: l10n.introPinBody,
  ),
};
