// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'AGENDA';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageLabel => 'Language';

  @override
  String get privacyStatement => 'Your data never leaves this device';

  @override
  String get emptyStateTitle => 'Nothing here yet';

  @override
  String get emptyStateAction => 'Tap to add';

  @override
  String get tasksScreenTitle => 'Tasks';

  @override
  String get noTasks => 'No tasks';

  @override
  String get taskDeleted => 'Task deleted';

  @override
  String get undo => 'Undo';

  @override
  String get quadrantEmpty => 'Empty';

  @override
  String get dayPlannerTitle => '1-3-5 Day Planner';

  @override
  String get eisenhowerTitle => 'Eisenhower Matrix';

  @override
  String get eisenhowerDoNow => 'Do Now';

  @override
  String get eisenhowerSchedule => 'Schedule';

  @override
  String get eisenhowerDelegate => 'Delegate';

  @override
  String get eisenhowerEliminate => 'Eliminate';

  @override
  String get taskFormTitleCreate => 'New Task';

  @override
  String get taskFormTitleEdit => 'Edit Task';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldTitleRequired => 'Title is required';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldPriority => 'Priority';

  @override
  String get fieldDueDate => 'Due date';

  @override
  String get fieldDueTime => 'Due time';

  @override
  String get noDueDate => 'No due date';

  @override
  String get noDueTime => 'No time';

  @override
  String get fieldUrgent => 'Urgent';

  @override
  String get fieldImportant => 'Important';

  @override
  String get fieldSize => 'Size';

  @override
  String get fieldNextAction => 'Next action';

  @override
  String get fieldGtdContext => 'GTD Context';

  @override
  String get fieldWaitingFor => 'Waiting for';

  @override
  String get fieldAmount => 'Amount';

  @override
  String get fieldCurrency => 'Currency';

  @override
  String get saveButton => 'Save';

  @override
  String get projectScreenTitle => 'Project';

  @override
  String subtasksProgress(int completed, int total) {
    return '$completed/$total subtasks';
  }

  @override
  String get addSubtask => 'Add subtask';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get priorityCritical => 'Critical';

  @override
  String get priorityUrgent => 'Urgent';

  @override
  String get sizeBig => 'Big';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeNone => 'None';

  @override
  String get typeTask => 'Task';

  @override
  String get typeProject => 'Project';

  @override
  String get searchTasks => 'Search tasks';

  @override
  String get recurrence => 'Recurrence';

  @override
  String get noRecurrence => 'Does not repeat';

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get noGtdContexts => 'No GTD contexts found';

  @override
  String get navToday => 'Today';

  @override
  String get hideAmounts => 'Hide amounts';

  @override
  String get showAmounts => 'Show amounts';

  @override
  String get matrixUrgent => 'Urgent';

  @override
  String get matrixNotUrgent => 'Not urgent';

  @override
  String get matrixImportant => 'Important';

  @override
  String get matrixNotImportant => 'Not important';

  @override
  String get matrixDoNowMeaning => 'Urgent and important';

  @override
  String get matrixScheduleMeaning => 'Important, no rush';

  @override
  String get matrixDelegateMeaning => 'Urgent, but not important';

  @override
  String get matrixEliminateMeaning => 'Neither urgent nor important';

  @override
  String get matrixDoNowEmpty => 'Nothing urgent now';

  @override
  String get matrixScheduleEmpty => 'Nothing to schedule';

  @override
  String get matrixDelegateEmpty => 'Nothing to delegate';

  @override
  String get matrixEliminateEmpty => 'Nothing to eliminate';

  @override
  String get matrixHint =>
      'Hold and drag a task to change its quadrant, or open the quadrant and use Move.';

  @override
  String matrixMore(int count) {
    return '$count more';
  }

  @override
  String matrixOpenQuadrant(String name, int count) {
    return 'Open $name, $count';
  }

  @override
  String get matrixShowAll => 'Show all four quadrants';

  @override
  String matrixMoveTask(String title) {
    return 'Move $title';
  }

  @override
  String get matrixMoveTitle => 'Move task';

  @override
  String matrixMoved(String name) {
    return 'Moved to $name';
  }

  @override
  String get navLabel => 'Main navigation';

  @override
  String get navAddTask => 'Add task';

  @override
  String get tasksViewList => 'List';

  @override
  String get tasksViewPlanner => '1-3-5';

  @override
  String todayLeft(int left, int total) {
    return '$left of $total left';
  }

  @override
  String get todayDone => 'Day complete';

  @override
  String get noLink => 'No link';

  @override
  String get deleteGoalTitle => 'Delete goal?';

  @override
  String get deleteGoalBody =>
      'Its progress and contributions will be lost. Continue?';

  @override
  String get contributionHistory => 'Contribution history';

  @override
  String goalDeadline(String date) {
    return 'Deadline: $date';
  }

  @override
  String get debtPaid => 'Paid';

  @override
  String get debtPending => 'Pending';

  @override
  String get fieldCounterparty => 'Who with';

  @override
  String get errorCounterpartyRequired => 'Enter who the debt is with.';

  @override
  String get cycleLabel => 'Repeats';

  @override
  String get cycleDaily => 'Daily';

  @override
  String get cycleWeekly => 'Weekly';

  @override
  String get cycleBiweekly => 'Every two weeks';

  @override
  String get cycleMonthly => 'Monthly';

  @override
  String get cycleQuarterly => 'Every three months';

  @override
  String get cycleYearly => 'Yearly';

  @override
  String get nextDue => 'Next due date';

  @override
  String nextDueOn(String cycle, String date) {
    return '$cycle · Next: $date';
  }

  @override
  String get recurringDeleted => 'Recurring entry deleted';

  @override
  String get gtdTitleHint => 'e.g. Send the proposal to the client';

  @override
  String get gtdQ2Hint => 'Think about whether it brings you real value.';

  @override
  String get gtdQ4Hint => 'The 10-minute rule: if yes, do it now.';

  @override
  String get gtdSomeone => 'someone';

  @override
  String get gtdNext => 'Next';

  @override
  String gtdStep(int step, int total) {
    return 'Question $step of $total';
  }

  @override
  String get gtdContextLabel => 'Context';

  @override
  String get gtdGuideDesc => '8 questions to clarify and prioritize';

  @override
  String get removeButton => 'Remove';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get currencySearchHint => 'Search by name or code';

  @override
  String get currencyNotFound => 'No currency found';

  @override
  String get dailyQuoteLabel => 'Quote of the day';

  @override
  String get dailyQuoteDesc => 'When the app opens, once a day';

  @override
  String get dailyQuoteClose => 'Let\'s go';

  @override
  String get todayEmptyTitle => 'What matters today?';

  @override
  String get todayPickBig => 'Pick a big one';

  @override
  String get todayPickMedium => 'Pick a medium one';

  @override
  String get todayAddSmall => 'Small one';

  @override
  String get todayMore => 'More for today';

  @override
  String todayComplete(String title) {
    return 'Complete $title';
  }

  @override
  String todayReopen(String title) {
    return 'Reopen $title';
  }

  @override
  String todayPaymentDue(String title) {
    return '$title is due today';
  }

  @override
  String todayPaymentLate(String title) {
    return '$title is overdue';
  }

  @override
  String todayPaymentsMore(int count) {
    return 'and $count more';
  }

  @override
  String get navTasks => 'Tasks';

  @override
  String get navEisenhower => 'Matrix';

  @override
  String get navGtd => 'GTD';

  @override
  String get advancedOptions => 'More options';

  @override
  String get gtdGuide => 'GTD Guide';

  @override
  String get gtdQ1 => 'What needs to be done?';

  @override
  String get gtdQ2 => 'Does this task really need to be done?';

  @override
  String get gtdQ2bQuestion => 'Why do you want to add it anyway?';

  @override
  String get gtdQ2bSomedayMaybe => 'It\'s a future reminder (Someday/Maybe)';

  @override
  String get gtdQ2bIdea => 'It\'s an idea I don\'t want to forget';

  @override
  String get gtdQ2bDelegated =>
      'Someone asked me, but it\'s not my responsibility';

  @override
  String get gtdQ2bKeepAnyway => 'I want to add it anyway';

  @override
  String get gtdQ3 => 'Can someone else do this task for you?';

  @override
  String get gtdQ3DelegateTo => 'Who will you delegate this to?';

  @override
  String get gtdQ3DelegateHint => 'Person\'s name';

  @override
  String get gtdQ3FollowUp =>
      'Do you want a reminder to follow up with this person?';

  @override
  String get gtdQ4 => 'Can this task be done in under 10 minutes?';

  @override
  String get gtdQ4bQuestion => 'Why not do it now?';

  @override
  String get gtdQ4bBusy => 'I\'m busy right now';

  @override
  String get gtdQ4bNeedContext => 'I need more context or information';

  @override
  String get gtdQ4bNotRightTime => 'It\'s not the right time';

  @override
  String get gtdQ4bDoItNow => 'You\'re right, I\'ll do it now';

  @override
  String get gtdQ4bOther => 'Other reason';

  @override
  String get gtdQ5 => 'Is this task important for your goals and projects?';

  @override
  String get gtdQ5bQuestion => 'Why do you want to keep it?';

  @override
  String get gtdQ5bObligation => 'It\'s an obligation or boring task';

  @override
  String get gtdQ5bSomeoneAsking => 'Someone is pushing me to do it';

  @override
  String get gtdQ5bReminder => 'I just don\'t want to forget';

  @override
  String get gtdQ5bCancelTask => 'Cancel task';

  @override
  String get gtdQ5bOther => 'Other reason';

  @override
  String get gtdQ6 => 'What\'s the deadline for completing this task?';

  @override
  String get gtdDeadlineNext20Days => 'Next 20 days';

  @override
  String get gtdQ6bQuestion => 'Why no deadline?';

  @override
  String get gtdQ6bHabit => 'It\'s a habit or ongoing activity';

  @override
  String get gtdQ6bNotUrgent => 'Not urgent, but I need a reminder';

  @override
  String get gtdQ6bWhenever => 'Whenever I get the chance';

  @override
  String get gtdQ6bOther => 'Other reason';

  @override
  String get gtdQ7 => 'What\'s the impact if this task isn\'t completed?';

  @override
  String get gtdImpactVeryNegative =>
      'Very negative — everything depends on this';

  @override
  String get gtdImpactNegative => 'Negative — important goals compromised';

  @override
  String get gtdImpactModerate => 'Moderate — some goals affected';

  @override
  String get gtdImpactLight => 'Light — few goals affected';

  @override
  String get gtdImpactVeryLight => 'Very light — minimal delays';

  @override
  String get gtdQ7bQuestion => 'Why keep the task?';

  @override
  String get gtdQ7bPersonalWish => 'It\'s a personal wish';

  @override
  String get gtdQ7bSomeoneExpects => 'Someone expects me to do it';

  @override
  String get gtdQ7bCancelTask => 'Cancel task';

  @override
  String get gtdQ7bOther => 'Other reason';

  @override
  String get gtdReviewTitle => 'Task summary';

  @override
  String get gtdReviewDeadlineLabel => 'Deadline';

  @override
  String get gtdReviewPriorityLabel => 'Priority';

  @override
  String get gtdReviewImportantLabel => 'Important';

  @override
  String get gtdReviewUrgentLabel => 'Urgent';

  @override
  String get gtdReviewDelegatedLabel => 'Delegated to';

  @override
  String get gtdReviewEdit => 'Back to edit';

  @override
  String get gtdReviewSave => 'Save task';

  @override
  String get gtdCancelTitle => 'Cancel guide?';

  @override
  String get gtdCancelMessage => 'Your progress will be lost.';

  @override
  String get gtdCancelContinue => 'Keep going';

  @override
  String get gtdCancelDiscard => 'Discard';

  @override
  String get gtdDoItNowMessage => 'Do it now! Under 10 minutes — just do it. ✅';

  @override
  String get gtdAnswerYes => 'Yes';

  @override
  String get gtdAnswerNo => 'No';

  @override
  String get gtdSkip => 'Skip';

  @override
  String get gtdDiscardMessage =>
      'Parked in Someday/Maybe. Come back to it later.';

  @override
  String get gtdDelegateMessage =>
      'Delegated. A \'Waiting For\' note has been added.';

  @override
  String get gtdDeadlineToday => 'Today';

  @override
  String get gtdDeadlineTomorrow => 'Tomorrow';

  @override
  String get gtdDeadlineThisWeek => 'This week';

  @override
  String get gtdDeadlineThisMonth => 'This month';

  @override
  String get gtdDeadlineNoDeadline => 'No deadline';

  @override
  String get gtdDeadlineCustom => 'Custom date';

  @override
  String get gtdImpactCritical => 'Critical — everything depends on it';

  @override
  String get gtdImpactHigh => 'High — major consequences';

  @override
  String get gtdImpactMedium => 'Medium — noticeable consequences';

  @override
  String get gtdImpactLow => 'Low — minor consequences';

  @override
  String get gtdImpactNone => 'None — can be dropped';

  @override
  String get gtdQ3Hint => 'e.g. Send email, Call back, Draft report';

  @override
  String get gtdQ8 => 'What context does this task belong to?';

  @override
  String get gtdQ8Hint => '@home, @computer, @office';

  @override
  String get filterApplied => 'Filter applied';

  @override
  String get taskDetailTitle => 'Task';

  @override
  String get editButton => 'Edit';

  @override
  String get deleteButton => 'Delete';

  @override
  String get deleteConfirmTitle => 'Delete task?';

  @override
  String get deleteConfirmBody =>
      'The task will be removed. You\'ll have a few seconds to undo.';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get labelStatus => 'Status';

  @override
  String get financeTabLabel => 'Finance';

  @override
  String get dashboardTabLabel => 'Summary';

  @override
  String get transactionsTabLabel => 'Transactions';

  @override
  String get budgetsTabLabel => 'Budgets';

  @override
  String get goalsTabLabel => 'Goals';

  @override
  String get debtsTabLabel => 'Debts';

  @override
  String get recurringTabLabel => 'Recurring';

  @override
  String get addTransaction => 'Add transaction';

  @override
  String get addGoal => 'Create goal';

  @override
  String get addDebt => 'Add debt';

  @override
  String get addRecurring => 'Add recurring entry';

  @override
  String get addContribution => 'Add contribution';

  @override
  String get saveTransaction => 'Save transaction';

  @override
  String get saveGoal => 'Save goal';

  @override
  String get saveDebt => 'Save debt';

  @override
  String get saveRecurringPayment => 'Save';

  @override
  String get setBudgetLimit => 'Set limit';

  @override
  String get removeBudgetLimit => 'Remove limit';

  @override
  String get emptyTransactions => 'No transactions';

  @override
  String get emptyTransactionsBody => 'Log your first income or expense.';

  @override
  String get emptyBudgets => 'No budgets';

  @override
  String get emptyBudgetsBody => 'Set a monthly limit per category.';

  @override
  String get emptyGoals => 'No goals';

  @override
  String get emptyGoalsBody => 'Create your first savings goal.';

  @override
  String get emptyDebts => 'No debts';

  @override
  String get emptyDebtsBody => 'Log amounts to pay or receive.';

  @override
  String get emptyRecurring => 'Nothing recurring yet';

  @override
  String get emptyRecurringBody =>
      'Add your salary, subscriptions and regular bills.';

  @override
  String get emptyDashboard => 'No financial data';

  @override
  String get emptyDashboardBody => 'Add transactions to see your summary.';

  @override
  String get currentBalance => 'Current balance';

  @override
  String get netWorth => 'Net worth';

  @override
  String noExpensesInMonth(String month) {
    return 'No expenses in $month';
  }

  @override
  String get spendingByCategory => 'Spending by category';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get errorLoadFailed => 'Could not load data. Please try again.';

  @override
  String get errorSaveFailed =>
      'Could not save. Check the fields and try again.';

  @override
  String get errorAmountRequired => 'Enter a valid amount greater than zero.';

  @override
  String get errorTitleRequired => 'Title is required.';

  @override
  String get errorCategoryRequired => 'Select a category.';

  @override
  String get fieldNote => 'Note';

  @override
  String get fieldCategory => 'Category';

  @override
  String get noLimitSet => 'No limit set';

  @override
  String get income => 'Income';

  @override
  String get expense => 'Expense';

  @override
  String get transactionDeleted => 'Transaction deleted';

  @override
  String get debtDeleted => 'Debt deleted';

  @override
  String get recurringActive => 'Active';

  @override
  String get recurringPaused => 'Paused';

  @override
  String get editTransaction => 'Edit transaction';

  @override
  String get deleteGoal => 'Delete goal';

  @override
  String get toPay => 'To pay';

  @override
  String get toReceive => 'To receive';

  @override
  String get linkToFinance => 'Link to finances';

  @override
  String get linkedTo => 'Linked to';

  @override
  String get categoryAlimentacao => 'Food';

  @override
  String get categoryTransporte => 'Transport';

  @override
  String get categoryMoradia => 'Housing';

  @override
  String get categorySaude => 'Health';

  @override
  String get categoryEducacao => 'Education';

  @override
  String get categoryLazer => 'Leisure';

  @override
  String get categoryRoupas => 'Clothes';

  @override
  String get categoryTecnologia => 'Technology';

  @override
  String get categoryOutros => 'Other';

  @override
  String get categorySalario => 'Salary';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryInvestimentos => 'Investments';

  @override
  String get notifChannelTasksName => 'Task reminders';

  @override
  String get notifChannelTasksDesc => 'Reminders shortly before a task is due';

  @override
  String get notifChannelRecurringName => 'Recurring task reminders';

  @override
  String get notifChannelRecurringDesc => 'Reminders for tasks that repeat';

  @override
  String get notifChannelBriefingName => 'Morning briefing';

  @override
  String get notifChannelBriefingDesc => 'A summary of the tasks due today';

  @override
  String get notifChannelBudgetName => 'Budget alerts';

  @override
  String get notifChannelBudgetDesc =>
      'Alerts when spending reaches 80% and 100% of a budget';

  @override
  String get notifChannelDebtsName => 'Debt reminders';

  @override
  String get notifChannelDebtsDesc => 'A reminder the day before a debt is due';

  @override
  String get notifChannelGoalsName => 'Goal alerts';

  @override
  String get notifChannelGoalsDesc =>
      'Alerts when a savings goal falls behind schedule';

  @override
  String get notifChannelPaymentsName => 'Bills and subscriptions';

  @override
  String get notifChannelPaymentsDesc =>
      'A reminder the day before a recurring payment';

  @override
  String get notifChannelQuotesName => 'Motivational quotes';

  @override
  String get notifChannelQuotesDesc => 'An occasional motivational quote';

  @override
  String get notifTaskReminderTitle => 'Task due soon';

  @override
  String get notifTaskNowTitle => 'It is time';

  @override
  String notifTaskReminderBody(String title, String time) {
    return '$title is due at $time';
  }

  @override
  String notifTaskDueTodayBody(String title) {
    return '$title is due today';
  }

  @override
  String get notifRecurringTaskTitle => 'Recurring task due soon';

  @override
  String notifBriefingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks due today',
      one: '$count task due today',
    );
    return '$_temp0';
  }

  @override
  String notifBriefingBody(String titles) {
    return '$titles';
  }

  @override
  String notifBriefingBodyMore(String titles, int remaining) {
    return '$titles and $remaining more';
  }

  @override
  String notifBudget80Title(String category) {
    return '$category: 80% of the budget used';
  }

  @override
  String get notifBudget80Body => 'You have used 80% of this month\'s limit.';

  @override
  String notifBudget100Title(String category) {
    return '$category: budget limit reached';
  }

  @override
  String get notifBudget100Body => 'You have reached this month\'s limit.';

  @override
  String get notifDebtDueTitle => 'Payment due tomorrow';

  @override
  String get notifDebtReceiveTitle => 'Money to receive tomorrow';

  @override
  String notifDebtBody(String title) {
    return '$title';
  }

  @override
  String get notifGoalOffTrackTitle => 'Goal falling behind';

  @override
  String notifGoalOffTrackBody(String title) {
    return '$title is behind schedule. A small contribution can help.';
  }

  @override
  String get notifPaymentDueTitle => 'Bill due tomorrow';

  @override
  String notifPaymentBody(String title) {
    return '$title';
  }

  @override
  String get notifQuoteTitle => 'Daily motivation';

  @override
  String get notifSettingsTitle => 'Notifications';

  @override
  String get notifSettingsTypesHeader => 'Notification types';

  @override
  String get notifSettingsBriefingTime => 'Briefing time';

  @override
  String get notifSettingsQuotesHeader => 'Motivational quotes';

  @override
  String get notifSettingsQuotesOffHint =>
      'Turn on motivational quotes to choose how often they arrive.';

  @override
  String get notifSettingsQuoteFrequency => 'Frequency';

  @override
  String get notifSettingsQuoteDaily => 'Daily';

  @override
  String get notifSettingsQuoteWeekly => 'On Mondays';

  @override
  String get notifSettingsQuoteRandom => 'Random';

  @override
  String get notifSettingsQuoteRandomHint =>
      'On varying days and hours, every few days.';

  @override
  String get notifSettingsQuoteTime => 'Quote time';

  @override
  String get notifSettingsQuietHeader => 'Quiet hours';

  @override
  String get notifSettingsQuietEnabled =>
      'Hold notifications during quiet hours';

  @override
  String get notifSettingsQuietDesc =>
      'Tasks with a time always ring at that time. Everything else in this window is delivered when it ends.';

  @override
  String get notifSettingsQuietStart => 'From';

  @override
  String get notifSettingsQuietEnd => 'Until';

  @override
  String get notifSettingsPermissionDeniedTitle =>
      'Notifications are turned off';

  @override
  String get notifSettingsPermissionDeniedBody =>
      'Allow notifications for AGENDA in your device settings to receive reminders.';

  @override
  String get notifSettingsAllowButton => 'Allow notifications';

  @override
  String get notifSettingsOpenSettingsButton => 'Open settings';

  @override
  String get notifSettingsExactTitle => 'Exact reminder times';

  @override
  String get notifSettingsExactBody =>
      'Android may delay reminders unless exact alarms are allowed.';

  @override
  String get notifSettingsExactButton => 'Allow exact alarms';

  @override
  String notifSettingsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reminders are waiting for a free slot',
      one: '$count reminder is waiting for a free slot',
    );
    return '$_temp0';
  }

  @override
  String get notifSettingsPrivacyNote =>
      'Reminders are scheduled on this device only. Nothing is sent anywhere.';

  @override
  String get backupMenuLabel => 'Backup and restore';

  @override
  String get backupScreenTitle => 'Backup and restore';

  @override
  String get backupExportJson => 'Export full backup (JSON)';

  @override
  String get backupExportJsonDesc =>
      'Everything in one file, ready to restore.';

  @override
  String get backupExportCsv => 'Export spreadsheets (CSV)';

  @override
  String get backupExportCsvDesc => 'To open in a spreadsheet.';

  @override
  String get backupExportSaveTitle => 'Save backup';

  @override
  String get backupExportDone => 'Backup saved.';

  @override
  String backupExportCsvDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files saved.',
      one: '$count file saved.',
    );
    return '$_temp0';
  }

  @override
  String get backupExportCancelled => 'Export cancelled.';

  @override
  String get backupImportAction => 'Import a backup file';

  @override
  String get backupImportDesc => 'From a JSON backup or CSV files.';

  @override
  String get backupPrivacyNote =>
      'Backups are not encrypted. Keep them somewhere safe.';

  @override
  String get backupSafetyHeader => 'Safety backups';

  @override
  String get backupSafetyDesc =>
      'Copies made before each import. The newest 3 are kept.';

  @override
  String backupSafetyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count safety backups',
      one: '$count safety backup',
      zero: 'No safety backups',
    );
    return '$_temp0';
  }

  @override
  String get backupSafetySaveButton => 'Save latest copy';

  @override
  String get backupSafetyDeleteButton => 'Delete all';

  @override
  String get backupSafetyDeleteTitle => 'Delete safety backups?';

  @override
  String get backupSafetyDeleteBody =>
      'These private copies will be removed for good. Your current data is not affected.';

  @override
  String get backupSafetySaved => 'Safety backup saved.';

  @override
  String get backupSafetyNone => 'There is no safety backup yet.';

  @override
  String get backupSafetyDeleted => 'Safety backups deleted.';

  @override
  String get backupSafetyFailed =>
      'Could not finish. Your data was not changed.';

  @override
  String get backupWorking => 'Working…';

  @override
  String get backupConfirmTitle => 'Confirm import';

  @override
  String get backupConfirmWarning =>
      'This replaces the data listed below. A safety backup is created first.';

  @override
  String get backupConfirmPartial =>
      'Only the types of data present in your files are replaced. Everything else is kept.';

  @override
  String backupConfirmDateRange(String from, String to) {
    return 'Records from $from to $to';
  }

  @override
  String backupConfirmExportedAt(String date) {
    return 'Exported on $date';
  }

  @override
  String backupConfirmDeletedIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Includes $count deleted records.',
      one: 'Includes $count deleted record.',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmWarningsTitle => 'Warnings';

  @override
  String backupWarnDanglingLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records point to data that is not in the file.',
      one: '$count record points to data that is not in the file.',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmButton => 'Replace my data';

  @override
  String backupCountLine(String label, int count) {
    return '$label: $count';
  }

  @override
  String get backupEntityTasks => 'Tasks';

  @override
  String get backupEntityTransactions => 'Transactions';

  @override
  String get backupEntityCategories => 'Categories';

  @override
  String get backupEntityBudgets => 'Budgets';

  @override
  String get backupEntityGoals => 'Goals';

  @override
  String get backupEntityDebts => 'Debts';

  @override
  String get backupEntityPayments => 'Recurring payments';

  @override
  String get backupImportDone => 'Import complete.';

  @override
  String backupImportDoneCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records imported.',
      one: '$count record imported.',
    );
    return '$_temp0';
  }

  @override
  String get backupErrorUnsupported =>
      'This file is not a valid AGENDA backup.';

  @override
  String get backupErrorTooLarge => 'This selection is too large to import.';

  @override
  String get backupErrorNewerVersion =>
      'This backup was created by a newer version of AGENDA.';

  @override
  String get backupErrorMixed =>
      'Choose either one JSON backup or CSV files, not both.';

  @override
  String get backupErrorDuplicate =>
      'Two of the selected files contain the same type of data.';

  @override
  String get backupErrorGeneric =>
      'Something went wrong. Your data was not changed.';

  @override
  String backupErrorImportFailed(String path) {
    return 'Import failed. Your data is unchanged. Safety backup: $path';
  }

  @override
  String get privacyGetStarted => 'Get started';

  @override
  String get pinSetupTitle => 'Create PIN';

  @override
  String get privacyIntro =>
      'AGENDA keeps your tasks and finances only here, on your device.';

  @override
  String get privacyBulletOffline =>
      'Works offline, with no account to create.';

  @override
  String get privacyBulletNoTracking =>
      'No usage analytics and no crash reports sent anywhere.';

  @override
  String get privacyBulletBackup =>
      'There is no cloud backup. Export one in Settings.';

  @override
  String get privacyBulletPin =>
      'Protect the app with an optional PIN in Settings > Security.';

  @override
  String get appearanceLabel => 'Appearance';

  @override
  String get appearanceSystem => 'Same as the device';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsSectionSecurity => 'Security';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsSectionData => 'Data';

  @override
  String get settingsSectionAbout => 'About';

  @override
  String get settingsLanguageDialogTitle => 'Choose language';

  @override
  String get languageNamePtBr => 'Português';

  @override
  String get languageNameEn => 'English';

  @override
  String get lockPinToggle => 'PIN lock';

  @override
  String get lockPinToggleDesc => 'Ask for a 4-digit PIN when opening AGENDA';

  @override
  String get lockChangePin => 'Change PIN';

  @override
  String get lockBiometricToggle => 'Unlock with biometrics';

  @override
  String get lockBiometricToggleDesc =>
      'Use fingerprint or face instead of the PIN';

  @override
  String get lockBiometricNotEnrolled =>
      'Add a fingerprint or face in your device settings';

  @override
  String get lockTimeoutLabel => 'Lock after';

  @override
  String get lockTimeoutDialogTitle => 'Lock after leaving the app';

  @override
  String get lockTimeoutImmediate => 'Immediately';

  @override
  String get lockTimeout30s => '30 seconds';

  @override
  String get lockTimeout1m => '1 minute';

  @override
  String get lockTimeout5m => '5 minutes';

  @override
  String get lockTimeout15m => '15 minutes';

  @override
  String get settingsNotificationsDesc => 'Types, times and quiet hours';

  @override
  String get settingsDataDesc => 'Export or import your data';

  @override
  String get settingsPrivacyLabel => 'Privacy';

  @override
  String get settingsVersionLabel => 'Version';

  @override
  String get lockEnterPinTitle => 'Enter your PIN';

  @override
  String get pinCreatePrompt => 'Create a 4-digit PIN';

  @override
  String get pinConfirmPrompt => 'Enter the PIN again to confirm';

  @override
  String get pinCurrentPrompt => 'Enter your current PIN';

  @override
  String get lockForgotPin => 'Forgot PIN';

  @override
  String get lockBiometricReason => 'Unlock AGENDA';

  @override
  String get lockForgotReason => 'Confirm it\'s you to create a new PIN';

  @override
  String get lockDeleteDigit => 'Delete digit';

  @override
  String lockDigitsEntered(int count) {
    return '$count of 4 digits entered';
  }

  @override
  String get pinEnabledSnack => 'PIN lock turned on';

  @override
  String get pinChangedSnack => 'PIN changed';

  @override
  String get pinDisabledSnack => 'PIN lock turned off';

  @override
  String get tasksEmptyBody => 'Add your first task or project.';

  @override
  String get tasksEmptyCta => 'Add task';

  @override
  String get tasksSearchEmptyTitle => 'No results';

  @override
  String tasksSearchEmptyBody(String query) {
    return 'No tasks match \"$query\".';
  }

  @override
  String get gtdEmptyBody =>
      'Add contexts like @home or @work when you create or edit a task.';

  @override
  String lockWrongPin(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: 'Wrong PIN. $remaining attempts left.',
      one: 'Wrong PIN. $remaining attempt left.',
    );
    return '$_temp0';
  }

  @override
  String lockCooldown(String time) {
    return 'Too many attempts. Try again in $time.';
  }

  @override
  String get pinMismatch => 'The PINs don\'t match. Create the PIN again.';

  @override
  String get lockErrorGeneric => 'Couldn\'t check the PIN. Try again.';

  @override
  String get lockForgotUnavailableTitle => 'Can\'t reset the PIN';

  @override
  String get lockForgotUnavailableBody =>
      'This device has no screen lock, so AGENDA can\'t confirm it\'s you. If you can\'t remember the PIN, reinstall AGENDA and restore a JSON backup.';

  @override
  String get lockForgotCredentialOnlyBody =>
      'On this Android version, AGENDA can\'t ask for only the device PIN, pattern or password, and biometric unlock is turned off. Remove the enrolled fingerprints and faces in the device settings, then try again.';

  @override
  String get lockGotIt => 'Got it';

  @override
  String get pinNoDeviceLockTitle => 'Keep a backup';

  @override
  String get pinNoDeviceLockBody =>
      'This device has no screen lock. If you forget the PIN, it can\'t be reset. Export a JSON backup after you create the PIN.';

  @override
  String get pinNoDeviceLockContinue => 'Create PIN anyway';

  @override
  String get pinDisableTitle => 'Turn off PIN lock?';

  @override
  String get pinDisableBody =>
      'Anyone with this device will be able to open AGENDA and see your tasks and finances.';

  @override
  String get pinDisableConfirm => 'Turn off';

  @override
  String get lockBiometricSheetTitle => 'Unlock AGENDA';

  @override
  String get lockBiometricSheetHint => 'Use your fingerprint or face';

  @override
  String get lockUsePin => 'Use PIN';

  @override
  String get dueOverdue => 'Overdue';

  @override
  String get dueToday => 'Today';

  @override
  String get dueUpcoming => 'Upcoming';

  @override
  String get dueUndated => 'No due date';

  @override
  String get taskCompleted => 'Task completed';

  @override
  String get pickNewTask => 'New task';

  @override
  String get todayPickSmall => 'Choose a small one';

  @override
  String slotPlaced(String title) {
    return '$title is in Today';
  }

  @override
  String waitingOn(String name) {
    return 'From $name';
  }

  @override
  String get gtdAllContexts => 'All';

  @override
  String get formPickDate => 'Pick a date';

  @override
  String get formPickTime => 'Pick a time';

  @override
  String get formMatrixTitle => 'Place in the matrix';

  @override
  String formMatrixGoesTo(String name) {
    return 'Goes to: $name';
  }

  @override
  String get formFewerOptions => 'Fewer options';

  @override
  String get formDetails => 'Details';

  @override
  String get formContextHint => '@home, @computer';

  @override
  String get gtdSomedayContext => '@someday';

  @override
  String get transactionsAll => 'All';

  @override
  String get transactionsIncome => 'Income';

  @override
  String get transactionsExpenses => 'Expenses';

  @override
  String get transactionsNoneOfType => 'No transactions of this type.';

  @override
  String get dayYesterday => 'Yesterday';

  @override
  String debtMarkPaid(String title) {
    return 'Paid: $title';
  }

  @override
  String debtWhoUntil(String who, String date) {
    return '$who, by $date';
  }

  @override
  String get debtsPaid => 'Paid';

  @override
  String amountOf(String part, String total) {
    return '$part of $total';
  }

  @override
  String get goalLeft => 'Left to save';

  @override
  String budgetSpentIn(String month) {
    return 'Spent in $month';
  }

  @override
  String budgetOfLimits(String amount) {
    return 'of $amount in limits';
  }

  @override
  String get budgetNoLimit => 'No limit';

  @override
  String get spendingOther => 'Other';

  @override
  String get newTransaction => 'New transaction';

  @override
  String get newDebt => 'New debt';

  @override
  String get newRecurring => 'New recurring entry';

  @override
  String get editDebt => 'Edit debt';

  @override
  String get editGoal => 'Edit goal';

  @override
  String get editRecurring => 'Edit recurring entry';

  @override
  String get fieldDate => 'Date';

  @override
  String get transactionGoal => 'Counts towards a goal';

  @override
  String get amountErase => 'Erase digit';

  @override
  String inDays(int count) {
    return 'In $count days';
  }

  @override
  String inMonths(int count) {
    return '$count months';
  }

  @override
  String get inOneYear => '1 year';

  @override
  String get autoStartHeader => 'This device';

  @override
  String get autoStartTitle => 'Reminders with the app closed';

  @override
  String get autoStartBody =>
      'This device blocks closed apps, so reminders may not arrive. Allow Agenda to start automatically.';

  @override
  String get autoStartRow => 'Allow Agenda to start automatically';

  @override
  String get autoStartOpen => 'Allow';

  @override
  String get autoStartLater => 'Not now';

  @override
  String get paymentRecord => 'Record payment';

  @override
  String get paymentRecordReceived => 'Record money received';

  @override
  String get paymentIPaid => 'I paid this';

  @override
  String get paymentRecorded => 'Payment recorded';

  @override
  String get paymentRemoved => 'Payment removed';

  @override
  String get paymentHistory => 'History';

  @override
  String get paymentOnTime => 'On time';

  @override
  String paymentDaysLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days after the due date',
      one: '1 day after the due date',
    );
    return '$_temp0';
  }

  @override
  String get paymentAddExpense => 'Also add the expense';

  @override
  String get paymentAddIncome => 'Also add the income';

  @override
  String get debtLeft => 'Left';

  @override
  String debtPaidOf(String paid, String total) {
    return 'Paid: $paid of $total';
  }

  @override
  String get tasksViewCalendar => 'Calendar';

  @override
  String get calendarDay => 'Day';

  @override
  String get calendarWeek => 'Week';

  @override
  String get calendarMonth => 'Month';

  @override
  String get calendarYear => 'Year';

  @override
  String get calendarPrevious => 'Previous';

  @override
  String get calendarNext => 'Next';

  @override
  String get calendarMorning => 'Morning';

  @override
  String get calendarAfternoon => 'Afternoon';

  @override
  String get calendarEvening => 'Evening';

  @override
  String get calendarUntimed => 'No time';

  @override
  String get calendarEarly => 'Before 06:00';

  @override
  String get calendarRepeats => 'Repeats';

  @override
  String calendarAdd(String when) {
    return 'Add a task: $when';
  }

  @override
  String calendarCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '$count task',
      zero: 'No tasks',
    );
    return '$_temp0';
  }

  @override
  String calendarDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count done',
      one: '$count done',
    );
    return '$_temp0';
  }

  @override
  String calendarMore(int count) {
    return '+$count';
  }

  @override
  String get introEyebrow => 'Did you know?';

  @override
  String get introTry => 'Try it';

  @override
  String get introNever => 'Stop showing these';

  @override
  String get introTile => 'Feature introductions';

  @override
  String get introTileDesc => 'One feature you have not used yet, once a week';

  @override
  String get introCalendarTitle => 'See your time on a calendar';

  @override
  String get introCalendarBody =>
      'Your tasks by hour, by week, by month and by year. Tap an empty hour to add a task right there.';

  @override
  String get introRecurringTaskTitle => 'Tasks that come back on their own';

  @override
  String get introRecurringTaskBody =>
      'Create a task and choose how often it repeats. When you complete it, the next one is already waiting.';

  @override
  String get introPlannerTitle => 'A day that fits: 1-3-5';

  @override
  String get introPlannerBody =>
      'Choose one big task, three medium and five small ones. You finish the day knowing the essential is done.';

  @override
  String get introBudgetTitle => 'A limit for each category';

  @override
  String get introBudgetBody =>
      'Set how much you want to spend on food, transport or anything else. AGENDA tells you at 80% and at 100%.';

  @override
  String get introMatrixTitle => 'What to do first?';

  @override
  String get introMatrixBody =>
      'The matrix separates the urgent from the important. Hold a task and drag it to where it belongs.';

  @override
  String get introRecurringPaymentTitle =>
      'Money that comes and goes every month';

  @override
  String get introRecurringPaymentBody =>
      'Add your salary, rent and subscriptions once. AGENDA asks on the day and estimates what you will have at the end of the month.';

  @override
  String get introGoalTitle => 'Save with a goal';

  @override
  String get introGoalBody =>
      'Give your goal a name, an amount and a date. Each contribution shows how much is left.';

  @override
  String get introBackupTitle => 'Keep a copy of everything';

  @override
  String get introBackupBody =>
      'Your data lives only on this device. Export a file now and then, so that a lost phone does not take it all.';

  @override
  String get introProjectTitle => 'Big things, in small steps';

  @override
  String get introProjectBody =>
      'Choose the project type when you create a task and split it into steps. The progress counts itself.';

  @override
  String get introDebtTitle => 'Who owes whom';

  @override
  String get introDebtBody =>
      'Write down what you owe and what you are owed. Record each payment and see what is left.';

  @override
  String get introGtdTitle => 'The right task for where you are';

  @override
  String get introGtdBody =>
      'Give tasks a context, such as @home or @work, and see only what you can do now.';

  @override
  String get introPinTitle => 'For your eyes only';

  @override
  String get introPinBody =>
      'Lock the app with a PIN or your fingerprint, under Settings > Security.';

  @override
  String get tourTodayTitle => 'Start with today';

  @override
  String get tourTodayBody =>
      'The Today tab shows what needs doing and how much money you have. Tap + to add a task.';

  @override
  String get tourTasksTitle => 'The same tasks, seen your way';

  @override
  String get tourTasksBody =>
      'List, matrix, 1-3-5, GTD or calendar. Start with the list and try the others when you feel like it.';

  @override
  String get tourFinanceTitle => 'Your money in one place';

  @override
  String get tourFinanceBody =>
      'Record income and expenses, and follow budgets, goals, debts and bills. Everything stays on this device.';

  @override
  String get tourRemindersTitle => 'A nudge at the right time';

  @override
  String get tourRemindersBody =>
      'AGENDA reminds you of tasks and bills even when it is closed. For that, it needs your permission.';

  @override
  String get tourNext => 'Next';

  @override
  String get tourSkip => 'Skip';

  @override
  String get tourAllow => 'Allow notifications';

  @override
  String tourStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get currencyWritten => 'Written as';

  @override
  String get currencyPosition => 'Position';

  @override
  String get paymentIReceived => 'Received';

  @override
  String get dueOtherAmount => 'Another amount';

  @override
  String get dueNotYet => 'Not yet';

  @override
  String get dueIncomeToday => 'To receive today';

  @override
  String get dueBillToday => 'Due today';

  @override
  String get dueAskTomorrow => 'AGENDA will ask again tomorrow';

  @override
  String get restHeading => 'What about the rest?';

  @override
  String get restPending => 'Pending';

  @override
  String get restForgiven => 'Forgiven';

  @override
  String get nextIncome => 'Next income';

  @override
  String get estimateIncoming => 'To receive';

  @override
  String get estimateOutgoing => 'To pay';

  @override
  String get estimateMonthEnd => 'Month end';

  @override
  String get notifIncomeDueTitle => 'Money to receive tomorrow';

  @override
  String get notifPaymentAskTitle => 'Have you paid it?';

  @override
  String get notifIncomeAskTitle => 'Have you received it?';

  @override
  String dueAskAgainAt(String time) {
    return 'AGENDA will ask again at $time';
  }

  @override
  String restLeft(String amount) {
    return '$amount left';
  }

  @override
  String restForgivenAmount(String amount) {
    return '$amount forgiven';
  }

  @override
  String changeUp(String amount) {
    return '$amount more than last time';
  }

  @override
  String changeDown(String amount) {
    return '$amount less than last time';
  }

  @override
  String paymentDaysEarly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days early',
      one: '1 day early',
    );
    return '$_temp0';
  }

  @override
  String get formLinks => 'Part of';

  @override
  String get projectNone => 'No project';

  @override
  String get projectPick => 'Choose a project';

  @override
  String get linkGoalOrDebt => 'Goal or debt';

  @override
  String get guidesTitle => 'Guides';

  @override
  String get guidesDesc => 'Step by step, in your browser';

  @override
  String get guidesFailed => 'Could not open the browser';

  @override
  String get recurringIncomeMonthly => 'Income (MRR)';

  @override
  String get recurringExpenseMonthly => 'Expenses';

  @override
  String get recurringMonthlyNet => 'Net profit per month';

  @override
  String get recurringIncomes => 'Income';

  @override
  String get recurringExpenses => 'Expenses';

  @override
  String get goalsSaved => 'Saved';

  @override
  String get goalsReached => 'Reached';

  @override
  String get goalsMonthlyPace => 'Per month';

  @override
  String goalDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String get goalPlanTitle => 'How to get there';

  @override
  String get goalPlanNone => 'No income before the deadline.';

  @override
  String get goalPlanCovered => 'Your income covers it.';

  @override
  String goalPlanGap(String amount) {
    return '$amount to go';
  }

  @override
  String goalPlanGapDaily(String amount, String daily) {
    return '$amount to go · $daily a day';
  }

  @override
  String amountPerDay(String amount) {
    return '$amount a day';
  }

  @override
  String get wallet => 'Wallet';

  @override
  String get wallets => 'Wallets';

  @override
  String get walletDefault => 'Wallet';

  @override
  String get walletNew => 'New wallet';

  @override
  String get walletEdit => 'Edit wallet';

  @override
  String get walletSave => 'Save';

  @override
  String get walletDelete => 'Delete wallet';

  @override
  String get walletName => 'Name';

  @override
  String get walletHint => 'Bank, cash, M-Pesa…';

  @override
  String get walletNameRequired => 'Enter a name.';

  @override
  String get moveMoney => 'Move money';

  @override
  String get moveAction => 'Move';

  @override
  String get moveFrom => 'From';

  @override
  String get moveTo => 'To';

  @override
  String get moveGoal => 'Goal';

  @override
  String get moveBill => 'Bill';

  @override
  String get moveDone => 'Money moved';

  @override
  String get moveNowhere => 'Create a goal, a bill or another wallet first.';

  @override
  String get outsideBalance => 'Outside the balance';

  @override
  String get savedToGoal => 'Goal';

  @override
  String get walletTransfer => 'Transfer';

  @override
  String get walletsTotal => 'Balance in all wallets';

  @override
  String get transferFee => 'Transfer fee';

  @override
  String get transferFeeFrom => 'Fee paid by';

  @override
  String get transferFeeTooHigh => 'The fee takes the whole amount.';

  @override
  String transferSummary(String from, String out, String to, String arrives) {
    return 'Leaves $from: $out\nReaches $to: $arrives';
  }

  @override
  String get walletDeposit => 'Deposit';

  @override
  String get walletWithdraw => 'Withdraw';

  @override
  String get walletDeposited => 'Deposit recorded';

  @override
  String get walletWithdrawn => 'Withdrawal recorded';

  @override
  String get noteOptional => 'Description (optional)';

  @override
  String budgetLeftOf(String left, String limit) {
    return 'Budget: $left of $limit left';
  }

  @override
  String budgetOver(String over) {
    return 'Budget: $over over the limit';
  }

  @override
  String get goalKeepsMoney =>
      'It is saved in the goal and leaves your balance.';
}
