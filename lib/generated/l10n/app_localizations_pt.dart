// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'AGENDA';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get privacyStatement => 'Seus dados nunca saem deste aparelho';

  @override
  String get emptyStateTitle => 'Nenhum item ainda';

  @override
  String get emptyStateAction => 'Toque para adicionar';

  @override
  String get tasksScreenTitle => 'Tarefas';

  @override
  String get noTasks => 'Nenhuma tarefa';

  @override
  String get taskDeleted => 'Tarefa excluída';

  @override
  String get undo => 'Desfazer';

  @override
  String get quadrantEmpty => 'Vazia';

  @override
  String get dayPlannerTitle => 'Planejamento 1-3-5';

  @override
  String get eisenhowerTitle => 'Matriz Eisenhower';

  @override
  String get eisenhowerDoNow => 'Fazer Agora';

  @override
  String get eisenhowerSchedule => 'Agendar';

  @override
  String get eisenhowerDelegate => 'Delegar';

  @override
  String get eisenhowerEliminate => 'Eliminar';

  @override
  String get taskFormTitleCreate => 'Nova Tarefa';

  @override
  String get taskFormTitleEdit => 'Editar Tarefa';

  @override
  String get fieldTitle => 'Título';

  @override
  String get fieldTitleRequired => 'Título é obrigatório';

  @override
  String get fieldDescription => 'Descrição';

  @override
  String get fieldPriority => 'Prioridade';

  @override
  String get fieldDueDate => 'Prazo';

  @override
  String get fieldDueTime => 'Horário';

  @override
  String get noDueDate => 'Sem prazo';

  @override
  String get noDueTime => 'Sem hora';

  @override
  String get fieldUrgent => 'Urgente';

  @override
  String get fieldImportant => 'Importante';

  @override
  String get fieldSize => 'Tamanho';

  @override
  String get fieldNextAction => 'Próxima ação';

  @override
  String get fieldGtdContext => 'Contexto GTD';

  @override
  String get fieldWaitingFor => 'Aguardando';

  @override
  String get fieldAmount => 'Valor';

  @override
  String get fieldCurrency => 'Moeda';

  @override
  String get saveButton => 'Salvar';

  @override
  String get projectScreenTitle => 'Projeto';

  @override
  String subtasksProgress(int completed, int total) {
    return '$completed/$total subtarefas';
  }

  @override
  String get addSubtask => 'Adicionar subtarefa';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Média';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get priorityCritical => 'Crítica';

  @override
  String get priorityUrgent => 'Urgente';

  @override
  String get sizeBig => 'Grande';

  @override
  String get sizeMedium => 'Médio';

  @override
  String get sizeSmall => 'Pequeno';

  @override
  String get sizeNone => 'Nenhum';

  @override
  String get typeTask => 'Tarefa';

  @override
  String get typeProject => 'Projeto';

  @override
  String get searchTasks => 'Pesquisar tarefas';

  @override
  String get recurrence => 'Recorrência';

  @override
  String get noRecurrence => 'Não repete';

  @override
  String get daily => 'Diário';

  @override
  String get weekly => 'Semanal';

  @override
  String get monthly => 'Mensal';

  @override
  String get yearly => 'Anual';

  @override
  String get titleRequired => 'Título é obrigatório';

  @override
  String get noGtdContexts => 'Nenhum contexto GTD encontrado';

  @override
  String get navToday => 'Hoje';

  @override
  String get hideAmounts => 'Ocultar valores';

  @override
  String get showAmounts => 'Mostrar valores';

  @override
  String get matrixUrgent => 'Urgente';

  @override
  String get matrixNotUrgent => 'Não urgente';

  @override
  String get matrixImportant => 'Importante';

  @override
  String get matrixNotImportant => 'Não importante';

  @override
  String get matrixDoNowMeaning => 'Urgente e importante';

  @override
  String get matrixScheduleMeaning => 'Importante, sem pressa';

  @override
  String get matrixDelegateMeaning => 'Urgente, mas não importante';

  @override
  String get matrixEliminateMeaning => 'Nem urgente nem importante';

  @override
  String get matrixDoNowEmpty => 'Nada urgente agora';

  @override
  String get matrixScheduleEmpty => 'Nada para agendar';

  @override
  String get matrixDelegateEmpty => 'Nada para delegar';

  @override
  String get matrixEliminateEmpty => 'Nada para eliminar';

  @override
  String get matrixHint =>
      'Segure e arraste uma tarefa para mudar de quadrante, ou abra o quadrante e use Mover.';

  @override
  String matrixMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count',
      one: 'Mais 1',
    );
    return '$_temp0';
  }

  @override
  String matrixOpenQuadrant(String name, int count) {
    return 'Abrir $name, $count';
  }

  @override
  String get matrixShowAll => 'Ver os quatro quadrantes';

  @override
  String matrixMoveTask(String title) {
    return 'Mover $title';
  }

  @override
  String get matrixMoveTitle => 'Mover tarefa';

  @override
  String matrixMoved(String name) {
    return 'Movida para $name';
  }

  @override
  String get navLabel => 'Navegação principal';

  @override
  String get navAddTask => 'Adicionar tarefa';

  @override
  String get tasksViewList => 'Lista';

  @override
  String get tasksViewPlanner => '1-3-5';

  @override
  String todayLeft(int left, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'Faltam $left de $total',
      one: 'Falta 1 de $total',
    );
    return '$_temp0';
  }

  @override
  String get todayDone => 'Dia concluído';

  @override
  String get noLink => 'Sem vínculo';

  @override
  String get deleteGoalTitle => 'Excluir objetivo?';

  @override
  String get deleteGoalBody =>
      'O progresso e as contribuições serão perdidos. Deseja continuar?';

  @override
  String get contributionHistory => 'Histórico de contribuições';

  @override
  String goalDeadline(String date) {
    return 'Prazo: $date';
  }

  @override
  String get debtPaid => 'Pago';

  @override
  String get debtPending => 'Pendente';

  @override
  String get fieldCounterparty => 'Com quem';

  @override
  String get errorCounterpartyRequired => 'Informe com quem é a dívida.';

  @override
  String get cycleLabel => 'Ciclo';

  @override
  String get cycleDaily => 'Diário';

  @override
  String get cycleWeekly => 'Semanal';

  @override
  String get cycleBiweekly => 'Quinzenal';

  @override
  String get cycleMonthly => 'Mensal';

  @override
  String get cycleQuarterly => 'Trimestral';

  @override
  String get cycleYearly => 'Anual';

  @override
  String get nextDue => 'Próximo vencimento';

  @override
  String nextDueOn(String cycle, String date) {
    return '$cycle · Próximo: $date';
  }

  @override
  String get recurringDeleted => 'Recorrência excluída';

  @override
  String get gtdTitleHint => 'ex.: Enviar a proposta para o cliente';

  @override
  String get gtdQ2Hint => 'Considere se isso trará valor real para você.';

  @override
  String get gtdQ4Hint => 'A regra dos 10 minutos: se sim, faça agora.';

  @override
  String get gtdSomeone => 'alguém';

  @override
  String get gtdNext => 'Próximo';

  @override
  String gtdStep(int step, int total) {
    return 'Pergunta $step de $total';
  }

  @override
  String get gtdContextLabel => 'Contexto';

  @override
  String get gtdGuideDesc => '8 perguntas para esclarecer e priorizar';

  @override
  String get removeButton => 'Remover';

  @override
  String get currencyLabel => 'Moeda';

  @override
  String get currencySearchHint => 'Pesquisar por nome ou código';

  @override
  String get currencyNotFound => 'Nenhuma moeda encontrada';

  @override
  String get dailyQuoteLabel => 'Frase do dia';

  @override
  String get dailyQuoteDesc => 'Ao abrir o app, uma vez por dia';

  @override
  String get dailyQuoteClose => 'Vamos lá';

  @override
  String get todayEmptyTitle => 'O que importa hoje?';

  @override
  String get todayPickBig => 'Escolher grande';

  @override
  String get todayPickMedium => 'Escolher média';

  @override
  String get todayAddSmall => 'Pequena';

  @override
  String get todayMore => 'Mais para hoje';

  @override
  String todayComplete(String title) {
    return 'Concluir $title';
  }

  @override
  String todayReopen(String title) {
    return 'Reabrir $title';
  }

  @override
  String todayPaymentDue(String title) {
    return '$title vence hoje';
  }

  @override
  String todayPaymentLate(String title) {
    return '$title em atraso';
  }

  @override
  String todayPaymentsMore(int count) {
    return 'e mais $count';
  }

  @override
  String get navTasks => 'Tarefas';

  @override
  String get navEisenhower => 'Matriz';

  @override
  String get navGtd => 'GTD';

  @override
  String get advancedOptions => 'Mais opções';

  @override
  String get gtdGuide => 'Guia GTD';

  @override
  String get gtdQ1 => 'O que precisa ser feito?';

  @override
  String get gtdQ2 => 'Esta tarefa precisa realmente ser feita?';

  @override
  String get gtdQ2bQuestion => 'Por que você quer adicioná-la mesmo assim?';

  @override
  String get gtdQ2bSomedayMaybe =>
      'É um lembrete para o futuro (Algum Dia/Talvez)';

  @override
  String get gtdQ2bIdea => 'É uma ideia que não quero esquecer';

  @override
  String get gtdQ2bDelegated =>
      'Alguém me pediu, mas não é minha responsabilidade';

  @override
  String get gtdQ2bKeepAnyway => 'Quero adicionar mesmo assim';

  @override
  String get gtdQ3 => 'Outra pessoa pode fazer essa tarefa por você?';

  @override
  String get gtdQ3DelegateTo => 'Para quem você vai delegar?';

  @override
  String get gtdQ3DelegateHint => 'Nome da pessoa';

  @override
  String get gtdQ3FollowUp => 'Quer um lembrete para cobrar essa pessoa?';

  @override
  String get gtdQ4 => 'Esta tarefa pode ser feita em menos de 10 minutos?';

  @override
  String get gtdQ4bQuestion => 'Por que não fazer agora?';

  @override
  String get gtdQ4bBusy => 'Estou ocupado no momento';

  @override
  String get gtdQ4bNeedContext => 'Preciso de mais contexto ou informação';

  @override
  String get gtdQ4bNotRightTime => 'Não é o momento certo';

  @override
  String get gtdQ4bDoItNow => 'Você tem razão, vou fazer agora';

  @override
  String get gtdQ4bOther => 'Outro motivo';

  @override
  String get gtdQ5 =>
      'Esta tarefa é importante para seus objetivos e projetos?';

  @override
  String get gtdQ5bQuestion => 'Por que você quer mantê-la?';

  @override
  String get gtdQ5bObligation => 'É uma obrigação ou tarefa chata';

  @override
  String get gtdQ5bSomeoneAsking => 'Alguém está me cobrando';

  @override
  String get gtdQ5bReminder => 'Não quero esquecer';

  @override
  String get gtdQ5bCancelTask => 'Cancelar tarefa';

  @override
  String get gtdQ5bOther => 'Outro motivo';

  @override
  String get gtdQ6 => 'Qual a data limite para esta tarefa ser concluída?';

  @override
  String get gtdDeadlineNext20Days => 'Próximos 20 dias';

  @override
  String get gtdQ6bQuestion => 'Por que não tem prazo?';

  @override
  String get gtdQ6bHabit => 'É algo contínuo ou hábito';

  @override
  String get gtdQ6bNotUrgent => 'Não é urgente, mas preciso lembrar';

  @override
  String get gtdQ6bWhenever => 'Pode ser quando der tempo';

  @override
  String get gtdQ6bOther => 'Outro motivo';

  @override
  String get gtdQ7 => 'Qual o impacto se esta tarefa não for concluída?';

  @override
  String get gtdImpactVeryNegative => 'Muito negativo — tudo depende disso';

  @override
  String get gtdImpactNegative => 'Negativo — objetivos importantes afetados';

  @override
  String get gtdImpactModerate => 'Moderado — alguns objetivos afetados';

  @override
  String get gtdImpactLight => 'Leve — poucos objetivos afetados';

  @override
  String get gtdImpactVeryLight => 'Muito leve — atrasos mínimos';

  @override
  String get gtdQ7bQuestion => 'Por que manter a tarefa?';

  @override
  String get gtdQ7bPersonalWish => 'É um desejo pessoal';

  @override
  String get gtdQ7bSomeoneExpects => 'Alguém espera que eu faça';

  @override
  String get gtdQ7bCancelTask => 'Cancelar tarefa';

  @override
  String get gtdQ7bOther => 'Outro motivo';

  @override
  String get gtdReviewTitle => 'Resumo da tarefa';

  @override
  String get gtdReviewDeadlineLabel => 'Prazo';

  @override
  String get gtdReviewPriorityLabel => 'Prioridade';

  @override
  String get gtdReviewImportantLabel => 'Importante';

  @override
  String get gtdReviewUrgentLabel => 'Urgente';

  @override
  String get gtdReviewDelegatedLabel => 'Delegado para';

  @override
  String get gtdReviewEdit => 'Voltar e editar';

  @override
  String get gtdReviewSave => 'Salvar tarefa';

  @override
  String get gtdCancelTitle => 'Cancelar o guia?';

  @override
  String get gtdCancelMessage => 'O progresso será perdido.';

  @override
  String get gtdCancelContinue => 'Continuar';

  @override
  String get gtdCancelDiscard => 'Descartar';

  @override
  String get gtdDoItNowMessage =>
      'Faça agora! Menos de 10 minutos — só faça. ✅';

  @override
  String get gtdAnswerYes => 'Sim';

  @override
  String get gtdAnswerNo => 'Não';

  @override
  String get gtdSkip => 'Pular';

  @override
  String get gtdDiscardMessage =>
      'Adicionado à lista Algum Dia/Talvez. Volte quando estiver pronto.';

  @override
  String get gtdDelegateMessage =>
      'Delegado. Uma nota \'Aguardando\' foi adicionada.';

  @override
  String get gtdDeadlineToday => 'Hoje';

  @override
  String get gtdDeadlineTomorrow => 'Amanhã';

  @override
  String get gtdDeadlineThisWeek => 'Esta semana';

  @override
  String get gtdDeadlineThisMonth => 'Este mês';

  @override
  String get gtdDeadlineNoDeadline => 'Sem prazo';

  @override
  String get gtdDeadlineCustom => 'Data personalizada';

  @override
  String get gtdImpactCritical => 'Crítico — tudo depende disso';

  @override
  String get gtdImpactHigh => 'Alto — grandes consequências';

  @override
  String get gtdImpactMedium => 'Médio — consequências visíveis';

  @override
  String get gtdImpactLow => 'Baixo — consequências menores';

  @override
  String get gtdImpactNone => 'Nenhum — pode ser descartado';

  @override
  String get gtdQ3Hint =>
      'ex: Enviar e-mail, Ligar de volta, Redigir relatório';

  @override
  String get gtdQ8 => 'Qual é o contexto desta tarefa?';

  @override
  String get gtdQ8Hint => '@casa, @computador, @escritório';

  @override
  String get filterApplied => 'Filtro aplicado';

  @override
  String get taskDetailTitle => 'Tarefa';

  @override
  String get editButton => 'Editar';

  @override
  String get deleteButton => 'Excluir';

  @override
  String get deleteConfirmTitle => 'Excluir tarefa?';

  @override
  String get deleteConfirmBody =>
      'A tarefa será removida. Você terá alguns segundos para desfazer.';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get labelStatus => 'Status';

  @override
  String get financeTabLabel => 'Finanças';

  @override
  String get dashboardTabLabel => 'Resumo';

  @override
  String get transactionsTabLabel => 'Transações';

  @override
  String get budgetsTabLabel => 'Orçamentos';

  @override
  String get goalsTabLabel => 'Objetivos';

  @override
  String get debtsTabLabel => 'Dívidas';

  @override
  String get recurringTabLabel => 'Recorrências';

  @override
  String get addTransaction => 'Adicionar transação';

  @override
  String get addGoal => 'Criar objetivo';

  @override
  String get addDebt => 'Adicionar dívida';

  @override
  String get addRecurring => 'Adicionar recorrência';

  @override
  String get addContribution => 'Adicionar contribuição';

  @override
  String get saveTransaction => 'Salvar transação';

  @override
  String get saveGoal => 'Salvar objetivo';

  @override
  String get saveDebt => 'Salvar dívida';

  @override
  String get saveRecurringPayment => 'Salvar';

  @override
  String get setBudgetLimit => 'Definir limite';

  @override
  String get removeBudgetLimit => 'Remover limite';

  @override
  String get emptyTransactions => 'Nenhuma transação';

  @override
  String get emptyTransactionsBody =>
      'Registre sua primeira receita ou despesa.';

  @override
  String get emptyBudgets => 'Sem orçamentos';

  @override
  String get emptyBudgetsBody => 'Defina um limite mensal por categoria.';

  @override
  String get emptyGoals => 'Nenhum objetivo';

  @override
  String get emptyGoalsBody => 'Crie seu primeiro objetivo de poupança.';

  @override
  String get emptyDebts => 'Nenhuma dívida';

  @override
  String get emptyDebtsBody => 'Registre valores a pagar ou a receber.';

  @override
  String get emptyRecurring => 'Nada recorrente ainda';

  @override
  String get emptyRecurringBody =>
      'Adicione salário, assinaturas e contas fixas.';

  @override
  String get emptyDashboard => 'Sem dados financeiros';

  @override
  String get emptyDashboardBody => 'Adicione transações para ver seu resumo.';

  @override
  String get currentBalance => 'Saldo atual';

  @override
  String get netWorth => 'Patrimônio líquido';

  @override
  String noExpensesInMonth(String month) {
    return 'Sem gastos em $month';
  }

  @override
  String get spendingByCategory => 'Gastos por categoria';

  @override
  String get previousMonth => 'Mês anterior';

  @override
  String get nextMonth => 'Próximo mês';

  @override
  String get errorLoadFailed =>
      'Não foi possível carregar os dados. Tente novamente.';

  @override
  String get errorSaveFailed =>
      'Não foi possível salvar. Verifique os campos e tente novamente.';

  @override
  String get errorAmountRequired => 'Informe um valor válido, maior que zero.';

  @override
  String get errorTitleRequired => 'O título é obrigatório.';

  @override
  String get errorCategoryRequired => 'Selecione uma categoria.';

  @override
  String get fieldNote => 'Nota';

  @override
  String get fieldCategory => 'Categoria';

  @override
  String get noLimitSet => 'Sem limite definido';

  @override
  String get income => 'Receita';

  @override
  String get expense => 'Despesa';

  @override
  String get transactionDeleted => 'Transação excluída';

  @override
  String get debtDeleted => 'Dívida excluída';

  @override
  String get recurringActive => 'Ativo';

  @override
  String get recurringPaused => 'Pausado';

  @override
  String get editTransaction => 'Editar transação';

  @override
  String get deleteGoal => 'Excluir objetivo';

  @override
  String get toPay => 'A pagar';

  @override
  String get toReceive => 'A receber';

  @override
  String get linkToFinance => 'Vincular a finanças';

  @override
  String get linkedTo => 'Ligado a';

  @override
  String get categoryAlimentacao => 'Alimentação';

  @override
  String get categoryTransporte => 'Transporte';

  @override
  String get categoryMoradia => 'Moradia';

  @override
  String get categorySaude => 'Saúde';

  @override
  String get categoryEducacao => 'Educação';

  @override
  String get categoryLazer => 'Lazer';

  @override
  String get categoryRoupas => 'Roupas';

  @override
  String get categoryTecnologia => 'Tecnologia';

  @override
  String get categoryOutros => 'Outros';

  @override
  String get categorySalario => 'Salário';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryInvestimentos => 'Investimentos';

  @override
  String get notifChannelTasksName => 'Lembretes de tarefas';

  @override
  String get notifChannelTasksDesc =>
      'Lembretes pouco antes de uma tarefa vencer';

  @override
  String get notifChannelRecurringName => 'Lembretes de tarefas recorrentes';

  @override
  String get notifChannelRecurringDesc => 'Lembretes de tarefas que se repetem';

  @override
  String get notifChannelBriefingName => 'Resumo da manhã';

  @override
  String get notifChannelBriefingDesc => 'Um resumo das tarefas de hoje';

  @override
  String get notifChannelBudgetName => 'Alertas de orçamento';

  @override
  String get notifChannelBudgetDesc =>
      'Alertas quando os gastos chegam a 80% e 100% de um orçamento';

  @override
  String get notifChannelDebtsName => 'Lembretes de dívidas';

  @override
  String get notifChannelDebtsDesc =>
      'Um lembrete um dia antes do vencimento de uma dívida';

  @override
  String get notifChannelGoalsName => 'Alertas de objetivos';

  @override
  String get notifChannelGoalsDesc =>
      'Alertas quando um objetivo de poupança fica atrasado';

  @override
  String get notifChannelPaymentsName => 'Contas e assinaturas';

  @override
  String get notifChannelPaymentsDesc =>
      'Um lembrete um dia antes de um pagamento recorrente';

  @override
  String get notifChannelQuotesName => 'Frases motivacionais';

  @override
  String get notifChannelQuotesDesc =>
      'Uma frase motivacional de vez em quando';

  @override
  String get notifTaskReminderTitle => 'Tarefa prestes a vencer';

  @override
  String get notifTaskNowTitle => 'Está na hora';

  @override
  String notifTaskReminderBody(String title, String time) {
    return '$title vence às $time';
  }

  @override
  String notifTaskDueTodayBody(String title) {
    return '$title vence hoje';
  }

  @override
  String get notifRecurringTaskTitle => 'Tarefa recorrente prestes a vencer';

  @override
  String notifBriefingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas para hoje',
      one: '$count tarefa para hoje',
    );
    return '$_temp0';
  }

  @override
  String notifBriefingBody(String titles) {
    return '$titles';
  }

  @override
  String notifBriefingBodyMore(String titles, int remaining) {
    return '$titles e mais $remaining';
  }

  @override
  String notifBudget80Title(String category) {
    return '$category: 80% do orçamento usado';
  }

  @override
  String get notifBudget80Body => 'Você usou 80% do limite deste mês.';

  @override
  String notifBudget100Title(String category) {
    return '$category: limite do orçamento atingido';
  }

  @override
  String get notifBudget100Body => 'Você atingiu o limite deste mês.';

  @override
  String get notifDebtDueTitle => 'Pagamento vence amanhã';

  @override
  String get notifDebtReceiveTitle => 'Valor a receber amanhã';

  @override
  String notifDebtBody(String title) {
    return '$title';
  }

  @override
  String get notifGoalOffTrackTitle => 'Objetivo ficando para trás';

  @override
  String notifGoalOffTrackBody(String title) {
    return '$title está atrasada. Uma pequena contribuição ajuda.';
  }

  @override
  String get notifPaymentDueTitle => 'Conta vence amanhã';

  @override
  String notifPaymentBody(String title) {
    return '$title';
  }

  @override
  String get notifQuoteTitle => 'Motivação do dia';

  @override
  String get notifSettingsTitle => 'Notificações';

  @override
  String get notifSettingsTypesHeader => 'Tipos de notificação';

  @override
  String get notifSettingsBriefingTime => 'Horário do resumo';

  @override
  String get notifSettingsQuotesHeader => 'Frases motivacionais';

  @override
  String get notifSettingsQuotesOffHint =>
      'Ative as frases motivacionais para escolher a frequência.';

  @override
  String get notifSettingsQuoteFrequency => 'Frequência';

  @override
  String get notifSettingsQuoteDaily => 'Diária';

  @override
  String get notifSettingsQuoteWeekly => 'Às segundas';

  @override
  String get notifSettingsQuoteRandom => 'Aleatória';

  @override
  String get notifSettingsQuoteRandomHint =>
      'Em dias e horários variados, a cada poucos dias.';

  @override
  String get notifSettingsQuoteTime => 'Horário da frase';

  @override
  String get notifSettingsQuietHeader => 'Horário de silêncio';

  @override
  String get notifSettingsQuietEnabled =>
      'Reter notificações no horário de silêncio';

  @override
  String get notifSettingsQuietDesc =>
      'Tarefas com hora marcada tocam sempre na hora. O resto é entregue quando este período terminar.';

  @override
  String get notifSettingsQuietStart => 'Das';

  @override
  String get notifSettingsQuietEnd => 'Até';

  @override
  String get notifSettingsPermissionDeniedTitle =>
      'As notificações estão desativadas';

  @override
  String get notifSettingsPermissionDeniedBody =>
      'Permita as notificações do AGENDA nas configurações do dispositivo para receber lembretes.';

  @override
  String get notifSettingsAllowButton => 'Permitir notificações';

  @override
  String get notifSettingsOpenSettingsButton => 'Abrir configurações';

  @override
  String get notifSettingsExactTitle => 'Horários exatos dos lembretes';

  @override
  String get notifSettingsExactBody =>
      'O Android pode atrasar os lembretes se os alarmes exatos não forem permitidos.';

  @override
  String get notifSettingsExactButton => 'Permitir alarmes exatos';

  @override
  String notifSettingsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lembretes aguardam um espaço livre',
      one: '$count lembrete aguarda um espaço livre',
    );
    return '$_temp0';
  }

  @override
  String get notifSettingsPrivacyNote =>
      'Os lembretes são agendados somente neste dispositivo. Nada é enviado para lugar nenhum.';

  @override
  String get backupMenuLabel => 'Backup e restauração';

  @override
  String get backupScreenTitle => 'Backup e restauração';

  @override
  String get backupExportJson => 'Exportar backup completo (JSON)';

  @override
  String get backupExportJsonDesc =>
      'Tudo em um arquivo, pronto para restaurar.';

  @override
  String get backupExportCsv => 'Exportar planilhas (CSV)';

  @override
  String get backupExportCsvDesc => 'Para abrir em uma planilha.';

  @override
  String get backupExportSaveTitle => 'Salvar backup';

  @override
  String get backupExportDone => 'Backup salvo.';

  @override
  String backupExportCsvDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos salvos.',
      one: '$count arquivo salvo.',
    );
    return '$_temp0';
  }

  @override
  String get backupExportCancelled => 'Exportação cancelada.';

  @override
  String get backupImportAction => 'Importar arquivo de backup';

  @override
  String get backupImportDesc => 'De um backup JSON ou de arquivos CSV.';

  @override
  String get backupPrivacyNote =>
      'Os backups não são criptografados. Guarde-os em um local seguro.';

  @override
  String get backupSafetyHeader => 'Backups de segurança';

  @override
  String get backupSafetyDesc =>
      'Cópias feitas antes de cada importação. Ficam as 3 mais recentes.';

  @override
  String backupSafetyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backups de segurança',
      one: '$count backup de segurança',
      zero: 'Nenhum backup de segurança',
    );
    return '$_temp0';
  }

  @override
  String get backupSafetySaveButton => 'Salvar a cópia mais recente';

  @override
  String get backupSafetyDeleteButton => 'Apagar todos';

  @override
  String get backupSafetyDeleteTitle => 'Apagar os backups de segurança?';

  @override
  String get backupSafetyDeleteBody =>
      'Essas cópias privadas serão removidas definitivamente. Seus dados atuais não são afetados.';

  @override
  String get backupSafetySaved => 'Backup de segurança salvo.';

  @override
  String get backupSafetyNone => 'Ainda não há backup de segurança.';

  @override
  String get backupSafetyDeleted => 'Backups de segurança apagados.';

  @override
  String get backupSafetyFailed =>
      'Não foi possível concluir. Seus dados não foram alterados.';

  @override
  String get backupWorking => 'Processando…';

  @override
  String get backupConfirmTitle => 'Confirmar importação';

  @override
  String get backupConfirmWarning =>
      'Isto substitui os dados listados abaixo. Um backup de segurança é criado antes.';

  @override
  String get backupConfirmPartial =>
      'Somente os tipos de dados presentes nos arquivos são substituídos. O restante é mantido.';

  @override
  String backupConfirmDateRange(String from, String to) {
    return 'Registros de $from a $to';
  }

  @override
  String backupConfirmExportedAt(String date) {
    return 'Exportado em $date';
  }

  @override
  String backupConfirmDeletedIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inclui $count registros excluídos.',
      one: 'Inclui $count registro excluído.',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmWarningsTitle => 'Avisos';

  @override
  String backupWarnDanglingLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros apontam para dados que não estão no arquivo.',
      one: '$count registro aponta para dados que não estão no arquivo.',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmButton => 'Substituir meus dados';

  @override
  String backupCountLine(String label, int count) {
    return '$label: $count';
  }

  @override
  String get backupEntityTasks => 'Tarefas';

  @override
  String get backupEntityTransactions => 'Transações';

  @override
  String get backupEntityCategories => 'Categorias';

  @override
  String get backupEntityBudgets => 'Orçamentos';

  @override
  String get backupEntityGoals => 'Objetivos';

  @override
  String get backupEntityDebts => 'Dívidas';

  @override
  String get backupEntityPayments => 'Pagamentos recorrentes';

  @override
  String get backupImportDone => 'Importação concluída.';

  @override
  String backupImportDoneCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros importados.',
      one: '$count registro importado.',
    );
    return '$_temp0';
  }

  @override
  String get backupErrorUnsupported =>
      'Este arquivo não é um backup válido do AGENDA.';

  @override
  String get backupErrorTooLarge =>
      'Esta seleção é grande demais para importar.';

  @override
  String get backupErrorNewerVersion =>
      'Este backup foi criado por uma versão mais nova do AGENDA.';

  @override
  String get backupErrorMixed =>
      'Escolha um backup JSON ou arquivos CSV, não os dois.';

  @override
  String get backupErrorDuplicate =>
      'Dois dos arquivos selecionados contêm o mesmo tipo de dado.';

  @override
  String get backupErrorGeneric =>
      'Algo deu errado. Seus dados não foram alterados.';

  @override
  String backupErrorImportFailed(String path) {
    return 'A importação falhou. Seus dados não foram alterados. Backup de segurança: $path';
  }

  @override
  String get privacyGetStarted => 'Começar';

  @override
  String get pinSetupTitle => 'Criar PIN';

  @override
  String get privacyIntro =>
      'O AGENDA guarda suas tarefas e finanças somente aqui, no seu aparelho.';

  @override
  String get privacyBulletOffline => 'Funciona sem internet e sem criar conta.';

  @override
  String get privacyBulletNoTracking =>
      'Sem análises de uso e sem relatórios de erro enviados a ninguém.';

  @override
  String get privacyBulletBackup =>
      'Sem backup na nuvem. Exporte um em Configurações.';

  @override
  String get privacyBulletPin =>
      'Proteja o app com um PIN opcional em Configurações > Segurança.';

  @override
  String get appearanceLabel => 'Aparência';

  @override
  String get appearanceSystem => 'Igual ao aparelho';

  @override
  String get appearanceLight => 'Claro';

  @override
  String get appearanceDark => 'Escuro';

  @override
  String get settingsSectionGeneral => 'Geral';

  @override
  String get settingsSectionSecurity => 'Segurança';

  @override
  String get settingsSectionNotifications => 'Notificações';

  @override
  String get settingsSectionData => 'Dados';

  @override
  String get settingsSectionAbout => 'Sobre';

  @override
  String get settingsLanguageDialogTitle => 'Escolher idioma';

  @override
  String get languageNamePtBr => 'Português';

  @override
  String get languageNameEn => 'English';

  @override
  String get lockPinToggle => 'Bloqueio com PIN';

  @override
  String get lockPinToggleDesc => 'Pedir um PIN de 4 dígitos ao abrir o AGENDA';

  @override
  String get lockChangePin => 'Alterar PIN';

  @override
  String get lockBiometricToggle => 'Desbloquear com biometria';

  @override
  String get lockBiometricToggleDesc => 'Usar digital ou rosto em vez do PIN';

  @override
  String get lockBiometricNotEnrolled =>
      'Cadastre uma digital ou rosto nas configurações do aparelho';

  @override
  String get lockTimeoutLabel => 'Bloquear após';

  @override
  String get lockTimeoutDialogTitle => 'Bloquear depois de sair do app';

  @override
  String get lockTimeoutImmediate => 'Imediatamente';

  @override
  String get lockTimeout30s => '30 segundos';

  @override
  String get lockTimeout1m => '1 minuto';

  @override
  String get lockTimeout5m => '5 minutos';

  @override
  String get lockTimeout15m => '15 minutos';

  @override
  String get settingsNotificationsDesc =>
      'Tipos, horários e horário de silêncio';

  @override
  String get settingsDataDesc => 'Exportar ou importar seus dados';

  @override
  String get settingsPrivacyLabel => 'Privacidade';

  @override
  String get settingsVersionLabel => 'Versão';

  @override
  String get lockEnterPinTitle => 'Digite seu PIN';

  @override
  String get pinCreatePrompt => 'Crie um PIN de 4 dígitos';

  @override
  String get pinConfirmPrompt => 'Digite o PIN de novo para confirmar';

  @override
  String get pinCurrentPrompt => 'Digite o PIN atual';

  @override
  String get lockForgotPin => 'Esqueci meu PIN';

  @override
  String get lockBiometricReason => 'Desbloqueie o AGENDA';

  @override
  String get lockForgotReason => 'Confirme que é você para criar um novo PIN';

  @override
  String get lockDeleteDigit => 'Apagar dígito';

  @override
  String lockDigitsEntered(int count) {
    return '$count de 4 dígitos digitados';
  }

  @override
  String get pinEnabledSnack => 'Bloqueio com PIN ativado';

  @override
  String get pinChangedSnack => 'PIN alterado';

  @override
  String get pinDisabledSnack => 'Bloqueio com PIN desativado';

  @override
  String get tasksEmptyBody => 'Adicione sua primeira tarefa ou projeto.';

  @override
  String get tasksEmptyCta => 'Adicionar tarefa';

  @override
  String get tasksSearchEmptyTitle => 'Nenhum resultado';

  @override
  String tasksSearchEmptyBody(String query) {
    return 'Nenhuma tarefa corresponde a \"$query\".';
  }

  @override
  String get gtdEmptyBody =>
      'Adicione contextos como @casa ou @trabalho ao criar ou editar uma tarefa.';

  @override
  String lockWrongPin(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: 'PIN incorreto. Restam $remaining tentativas.',
      one: 'PIN incorreto. Resta $remaining tentativa.',
    );
    return '$_temp0';
  }

  @override
  String lockCooldown(String time) {
    return 'Muitas tentativas. Tente de novo em $time.';
  }

  @override
  String get pinMismatch => 'Os PINs não coincidem. Crie o PIN de novo.';

  @override
  String get lockErrorGeneric =>
      'Não foi possível verificar o PIN. Tente de novo.';

  @override
  String get lockForgotUnavailableTitle => 'Não é possível redefinir o PIN';

  @override
  String get lockForgotUnavailableBody =>
      'Este aparelho não tem bloqueio de tela, então o AGENDA não consegue confirmar que é você. Se não lembrar o PIN, reinstale o AGENDA e restaure um backup JSON.';

  @override
  String get lockForgotCredentialOnlyBody =>
      'Nesta versão do Android, o AGENDA não consegue pedir só o PIN, o padrão ou a senha do aparelho, e o desbloqueio com biometria está desativado. Remova as digitais e os rostos cadastrados nas configurações do aparelho e tente de novo.';

  @override
  String get lockGotIt => 'Entendi';

  @override
  String get pinNoDeviceLockTitle => 'Guarde um backup';

  @override
  String get pinNoDeviceLockBody =>
      'Este aparelho não tem bloqueio de tela. Se esquecer o PIN, não será possível redefini-lo. Exporte um backup JSON depois de criar o PIN.';

  @override
  String get pinNoDeviceLockContinue => 'Criar PIN mesmo assim';

  @override
  String get pinDisableTitle => 'Desativar o bloqueio com PIN?';

  @override
  String get pinDisableBody =>
      'Qualquer pessoa com este aparelho poderá abrir o AGENDA e ver suas tarefas e finanças.';

  @override
  String get pinDisableConfirm => 'Desativar';

  @override
  String get lockBiometricSheetTitle => 'Desbloquear o AGENDA';

  @override
  String get lockBiometricSheetHint => 'Use sua digital ou rosto';

  @override
  String get lockUsePin => 'Usar PIN';

  @override
  String get dueOverdue => 'Atrasadas';

  @override
  String get dueToday => 'Hoje';

  @override
  String get dueUpcoming => 'Próximas';

  @override
  String get dueUndated => 'Sem prazo';

  @override
  String get taskCompleted => 'Tarefa concluída';

  @override
  String get pickNewTask => 'Nova tarefa';

  @override
  String get todayPickSmall => 'Escolher pequena';

  @override
  String slotPlaced(String title) {
    return '$title está em Hoje';
  }

  @override
  String waitingOn(String name) {
    return 'De $name';
  }

  @override
  String get gtdAllContexts => 'Todos';

  @override
  String get formPickDate => 'Escolher data';

  @override
  String get formPickTime => 'Escolher hora';

  @override
  String get formMatrixTitle => 'Prioridade na matriz';

  @override
  String formMatrixGoesTo(String name) {
    return 'Vai para: $name';
  }

  @override
  String get formFewerOptions => 'Menos opções';

  @override
  String get formDetails => 'Detalhes';

  @override
  String get formContextHint => '@casa, @computador';

  @override
  String get gtdSomedayContext => '@algum dia';

  @override
  String get transactionsAll => 'Todas';

  @override
  String get transactionsIncome => 'Receitas';

  @override
  String get transactionsExpenses => 'Despesas';

  @override
  String get transactionsNoneOfType => 'Nenhuma transação deste tipo.';

  @override
  String get dayYesterday => 'Ontem';

  @override
  String debtMarkPaid(String title) {
    return 'Pago: $title';
  }

  @override
  String debtWhoUntil(String who, String date) {
    return '$who, até $date';
  }

  @override
  String get debtsPaid => 'Pagas';

  @override
  String amountOf(String part, String total) {
    return '$part de $total';
  }

  @override
  String get goalLeft => 'Falta';

  @override
  String budgetSpentIn(String month) {
    return 'Gasto em $month';
  }

  @override
  String budgetOfLimits(String amount) {
    return 'de $amount em limites';
  }

  @override
  String get budgetNoLimit => 'Sem limite';

  @override
  String get spendingOther => 'Outras';

  @override
  String get newTransaction => 'Nova transação';

  @override
  String get newDebt => 'Nova dívida';

  @override
  String get newRecurring => 'Nova recorrência';

  @override
  String get editDebt => 'Editar dívida';

  @override
  String get editGoal => 'Editar objetivo';

  @override
  String get editRecurring => 'Editar recorrência';

  @override
  String get fieldDate => 'Data';

  @override
  String get transactionGoal => 'Conta para um objetivo';

  @override
  String get amountErase => 'Apagar dígito';

  @override
  String inDays(int count) {
    return 'Em $count dias';
  }

  @override
  String inMonths(int count) {
    return '$count meses';
  }

  @override
  String get inOneYear => '1 ano';

  @override
  String get autoStartHeader => 'Este aparelho';

  @override
  String get autoStartTitle => 'Lembretes com o app fechado';

  @override
  String get autoStartBody =>
      'Este aparelho bloqueia apps fechados, e os lembretes podem não chegar. Permita o início automático do Agenda.';

  @override
  String get autoStartRow => 'Permitir o início automático do Agenda';

  @override
  String get autoStartOpen => 'Permitir';

  @override
  String get autoStartLater => 'Agora não';

  @override
  String get paymentRecord => 'Registrar pagamento';

  @override
  String get paymentRecordReceived => 'Registrar recebimento';

  @override
  String get paymentIPaid => 'Paguei';

  @override
  String get paymentRecorded => 'Pagamento registrado';

  @override
  String get paymentRemoved => 'Pagamento removido';

  @override
  String get paymentHistory => 'Histórico';

  @override
  String get paymentOnTime => 'No prazo';

  @override
  String paymentDaysLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias depois do prazo',
      one: '1 dia depois do prazo',
    );
    return '$_temp0';
  }

  @override
  String get paymentAddExpense => 'Criar também a despesa';

  @override
  String get paymentAddIncome => 'Criar também a receita';

  @override
  String get debtLeft => 'Falta';

  @override
  String debtPaidOf(String paid, String total) {
    return 'Pago: $paid de $total';
  }

  @override
  String get tasksViewCalendar => 'Calendário';

  @override
  String get calendarDay => 'Dia';

  @override
  String get calendarWeek => 'Semana';

  @override
  String get calendarMonth => 'Mês';

  @override
  String get calendarYear => 'Ano';

  @override
  String get calendarPrevious => 'Anterior';

  @override
  String get calendarNext => 'Próximo';

  @override
  String get calendarMorning => 'Manhã';

  @override
  String get calendarAfternoon => 'Tarde';

  @override
  String get calendarEvening => 'Noite';

  @override
  String get calendarUntimed => 'Sem hora';

  @override
  String get calendarEarly => 'Antes das 06:00';

  @override
  String get calendarRepeats => 'Repete';

  @override
  String calendarAdd(String when) {
    return 'Adicionar tarefa: $when';
  }

  @override
  String calendarCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas',
      one: '$count tarefa',
      zero: 'Nenhuma tarefa',
    );
    return '$_temp0';
  }

  @override
  String calendarDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count concluídas',
      one: '$count concluída',
    );
    return '$_temp0';
  }

  @override
  String calendarMore(int count) {
    return '+$count';
  }

  @override
  String get introEyebrow => 'Você sabia?';

  @override
  String get introTry => 'Experimentar';

  @override
  String get introNever => 'Não mostrar mais';

  @override
  String get introTile => 'Conhecer as funções';

  @override
  String get introTileDesc =>
      'Uma função que você ainda não usou, uma vez por semana';

  @override
  String get introCalendarTitle => 'Veja seu tempo no calendário';

  @override
  String get introCalendarBody =>
      'Suas tarefas por hora, por semana, por mês e por ano. Toque em uma hora vazia para criar uma tarefa ali mesmo.';

  @override
  String get introRecurringTaskTitle => 'Tarefas que voltam sozinhas';

  @override
  String get introRecurringTaskBody =>
      'Crie uma tarefa e escolha com que frequência ela se repete. Ao concluir, a próxima já fica marcada.';

  @override
  String get introPlannerTitle => 'Um dia que cabe: 1-3-5';

  @override
  String get introPlannerBody =>
      'Escolha uma tarefa grande, três médias e cinco pequenas. O dia termina com o essencial feito.';

  @override
  String get introBudgetTitle => 'Um limite para cada categoria';

  @override
  String get introBudgetBody =>
      'Defina quanto quer gastar com comida, transporte ou o que quiser. O AGENDA avisa ao chegar a 80% e a 100%.';

  @override
  String get introMatrixTitle => 'O que fazer primeiro?';

  @override
  String get introMatrixBody =>
      'A matriz separa o urgente do importante. Segure uma tarefa e arraste para o lugar certo.';

  @override
  String get introRecurringPaymentTitle =>
      'O dinheiro que entra e sai todo mês';

  @override
  String get introRecurringPaymentBody =>
      'Cadastre salário, aluguel e assinaturas uma vez só. O AGENDA pergunta no dia e estima quanto você terá no fim do mês.';

  @override
  String get introGoalTitle => 'Guarde dinheiro com um objetivo';

  @override
  String get introGoalBody =>
      'Dê ao objetivo um nome, um valor e uma data. Cada contribuição mostra quanto falta.';

  @override
  String get introBackupTitle => 'Guarde uma cópia de tudo';

  @override
  String get introBackupBody =>
      'Seus dados ficam só neste aparelho. Exporte um arquivo de vez em quando para não perder tudo junto com o celular.';

  @override
  String get introProjectTitle => 'Coisas grandes, em passos pequenos';

  @override
  String get introProjectBody =>
      'Ao criar uma tarefa, escolha o tipo projeto e divida em passos. O progresso é contado sozinho.';

  @override
  String get introDebtTitle => 'Quem deve a quem';

  @override
  String get introDebtBody =>
      'Anote o que você deve e o que devem a você. Registre cada pagamento e veja quanto falta.';

  @override
  String get introGtdTitle => 'A tarefa certa para onde você está';

  @override
  String get introGtdBody =>
      'Dê um contexto às tarefas, como @casa ou @trabalho, e veja só o que dá para fazer agora.';

  @override
  String get introPinTitle => 'Só para os seus olhos';

  @override
  String get introPinBody =>
      'Proteja o app com um PIN ou com sua digital, em Configurações > Segurança.';

  @override
  String get tourTodayTitle => 'Comece por hoje';

  @override
  String get tourTodayBody =>
      'A tela Hoje mostra o que precisa ser feito e quanto dinheiro você tem. Toque em + para criar uma tarefa.';

  @override
  String get tourTasksTitle => 'As mesmas tarefas, do seu jeito';

  @override
  String get tourTasksBody =>
      'Lista, matriz, 1-3-5, GTD ou calendário. Comece pela lista e experimente as outras quando quiser.';

  @override
  String get tourFinanceTitle => 'Seu dinheiro em um só lugar';

  @override
  String get tourFinanceBody =>
      'Registre receitas e despesas e acompanhe orçamentos, objetivos, dívidas e contas. Tudo fica neste aparelho.';

  @override
  String get tourRemindersTitle => 'Um aviso na hora certa';

  @override
  String get tourRemindersBody =>
      'O AGENDA lembra você das tarefas e das contas mesmo fechado. Para isso, precisa da sua permissão.';

  @override
  String get tourNext => 'Avançar';

  @override
  String get tourSkip => 'Pular';

  @override
  String get tourAllow => 'Permitir notificações';

  @override
  String tourStep(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get currencyWritten => 'Escrita';

  @override
  String get currencyPosition => 'Posição';

  @override
  String get paymentIReceived => 'Recebi';

  @override
  String get dueOtherAmount => 'Outro valor';

  @override
  String get dueNotYet => 'Ainda não';

  @override
  String get dueIncomeToday => 'A receber hoje';

  @override
  String get dueBillToday => 'Vence hoje';

  @override
  String get dueAskTomorrow => 'O AGENDA pergunta de novo amanhã';

  @override
  String get restHeading => 'E o resto?';

  @override
  String get restPending => 'Pendente';

  @override
  String get restForgiven => 'Perdoado';

  @override
  String get nextIncome => 'Próximo recebimento';

  @override
  String get estimateIncoming => 'A receber';

  @override
  String get estimateOutgoing => 'A pagar';

  @override
  String get estimateMonthEnd => 'Fim do mês';

  @override
  String get notifIncomeDueTitle => 'Dinheiro a receber amanhã';

  @override
  String get notifPaymentAskTitle => 'Você já pagou?';

  @override
  String get notifIncomeAskTitle => 'Você já recebeu?';

  @override
  String dueAskAgainAt(String time) {
    return 'O AGENDA pergunta de novo às $time';
  }

  @override
  String restLeft(String amount) {
    return 'Faltam $amount';
  }

  @override
  String restForgivenAmount(String amount) {
    return '$amount perdoados';
  }

  @override
  String changeUp(String amount) {
    return '$amount a mais que na última vez';
  }

  @override
  String changeDown(String amount) {
    return '$amount a menos que na última vez';
  }

  @override
  String paymentDaysEarly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias antes do prazo',
      one: '1 dia antes do prazo',
    );
    return '$_temp0';
  }

  @override
  String get formLinks => 'Faz parte de';

  @override
  String get projectNone => 'Sem projeto';

  @override
  String get projectPick => 'Escolher projeto';

  @override
  String get linkGoalOrDebt => 'Objetivo ou dívida';

  @override
  String get guidesTitle => 'Guias';

  @override
  String get guidesDesc => 'Passo a passo, no navegador';

  @override
  String get guidesFailed => 'Não foi possível abrir o navegador';

  @override
  String get recurringIncomeMonthly => 'Receitas (MRR)';

  @override
  String get recurringExpenseMonthly => 'Despesas';

  @override
  String get recurringMonthlyNet => 'Lucro líquido por mês';

  @override
  String get recurringIncomes => 'Receitas';

  @override
  String get recurringExpenses => 'Despesas';

  @override
  String get goalsSaved => 'Guardado';

  @override
  String get goalsReached => 'Alcançados';

  @override
  String get goalsMonthlyPace => 'Por mês';

  @override
  String goalDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count dias',
      one: 'Falta 1 dia',
      zero: 'Último dia',
    );
    return '$_temp0';
  }

  @override
  String get goalPlanTitle => 'Como chegar lá';

  @override
  String get goalPlanNone => 'Nenhuma receita antes do prazo.';

  @override
  String get goalPlanCovered => 'As suas receitas cobrem.';

  @override
  String goalPlanGap(String amount) {
    return 'Falta $amount';
  }

  @override
  String goalPlanGapDaily(String amount, String daily) {
    return 'Falta $amount · $daily por dia';
  }

  @override
  String amountPerDay(String amount) {
    return '$amount por dia';
  }

  @override
  String get wallet => 'Carteira';

  @override
  String get wallets => 'Carteiras';

  @override
  String get walletDefault => 'Carteira';

  @override
  String get walletNew => 'Nova carteira';

  @override
  String get walletEdit => 'Editar carteira';

  @override
  String get walletSave => 'Salvar';

  @override
  String get walletDelete => 'Excluir carteira';

  @override
  String get walletName => 'Nome';

  @override
  String get walletHint => 'M-Pesa, e-Mola, banco…';

  @override
  String get walletNameRequired => 'Informe um nome.';

  @override
  String get moveMoney => 'Mover dinheiro';

  @override
  String get moveAction => 'Mover';

  @override
  String get moveFrom => 'De';

  @override
  String get moveTo => 'Para';

  @override
  String get moveGoal => 'Objetivo';

  @override
  String get moveBill => 'Conta';

  @override
  String get moveDone => 'Dinheiro movido';

  @override
  String get moveNowhere =>
      'Crie antes um objetivo, uma conta ou outra carteira.';

  @override
  String get outsideBalance => 'Fora do saldo';

  @override
  String get savedToGoal => 'Objetivo';

  @override
  String get walletTransfer => 'Transferir';

  @override
  String get walletsTotal => 'Saldo em todas as carteiras';

  @override
  String get transferFee => 'Taxa de transferência';

  @override
  String get transferFeeFrom => 'Descontar a taxa de';

  @override
  String get transferFeeTooHigh => 'A taxa é maior que o valor.';

  @override
  String transferSummary(String from, String out, String to, String arrives) {
    return 'Sai de $from: $out\nChega a $to: $arrives';
  }

  @override
  String get walletDeposit => 'Depositar';

  @override
  String get walletWithdraw => 'Levantar';

  @override
  String get walletDeposited => 'Depósito registrado';

  @override
  String get walletWithdrawn => 'Levantamento registrado';

  @override
  String get noteOptional => 'Descrição (opcional)';

  @override
  String budgetLeftOf(String left, String limit) {
    return 'Orçamento: restam $left de $limit';
  }

  @override
  String budgetOver(String over) {
    return 'Orçamento: $over acima do limite';
  }

  @override
  String get goalKeepsMoney => 'Fica guardado no objetivo e sai do saldo.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appName => 'AGENDA';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get privacyStatement => 'Seus dados nunca saem deste aparelho';

  @override
  String get emptyStateTitle => 'Nenhum item ainda';

  @override
  String get emptyStateAction => 'Toque para adicionar';

  @override
  String get tasksScreenTitle => 'Tarefas';

  @override
  String get noTasks => 'Nenhuma tarefa';

  @override
  String get taskDeleted => 'Tarefa excluída';

  @override
  String get undo => 'Desfazer';

  @override
  String get quadrantEmpty => 'Vazia';

  @override
  String get dayPlannerTitle => 'Planejamento 1-3-5';

  @override
  String get eisenhowerTitle => 'Matriz Eisenhower';

  @override
  String get eisenhowerDoNow => 'Fazer Agora';

  @override
  String get eisenhowerSchedule => 'Agendar';

  @override
  String get eisenhowerDelegate => 'Delegar';

  @override
  String get eisenhowerEliminate => 'Eliminar';

  @override
  String get taskFormTitleCreate => 'Nova Tarefa';

  @override
  String get taskFormTitleEdit => 'Editar Tarefa';

  @override
  String get fieldTitle => 'Título';

  @override
  String get fieldTitleRequired => 'Título é obrigatório';

  @override
  String get fieldDescription => 'Descrição';

  @override
  String get fieldPriority => 'Prioridade';

  @override
  String get fieldDueDate => 'Prazo';

  @override
  String get fieldDueTime => 'Horário';

  @override
  String get noDueDate => 'Sem prazo';

  @override
  String get noDueTime => 'Sem hora';

  @override
  String get fieldUrgent => 'Urgente';

  @override
  String get fieldImportant => 'Importante';

  @override
  String get fieldSize => 'Tamanho';

  @override
  String get fieldNextAction => 'Próxima ação';

  @override
  String get fieldGtdContext => 'Contexto GTD';

  @override
  String get fieldWaitingFor => 'Aguardando';

  @override
  String get fieldAmount => 'Valor';

  @override
  String get fieldCurrency => 'Moeda';

  @override
  String get saveButton => 'Salvar';

  @override
  String get projectScreenTitle => 'Projeto';

  @override
  String subtasksProgress(int completed, int total) {
    return '$completed/$total subtarefas';
  }

  @override
  String get addSubtask => 'Adicionar subtarefa';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Média';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get priorityCritical => 'Crítica';

  @override
  String get priorityUrgent => 'Urgente';

  @override
  String get sizeBig => 'Grande';

  @override
  String get sizeMedium => 'Médio';

  @override
  String get sizeSmall => 'Pequeno';

  @override
  String get sizeNone => 'Nenhum';

  @override
  String get typeTask => 'Tarefa';

  @override
  String get typeProject => 'Projeto';

  @override
  String get searchTasks => 'Pesquisar tarefas';

  @override
  String get recurrence => 'Recorrência';

  @override
  String get noRecurrence => 'Não repete';

  @override
  String get daily => 'Diário';

  @override
  String get weekly => 'Semanal';

  @override
  String get monthly => 'Mensal';

  @override
  String get yearly => 'Anual';

  @override
  String get titleRequired => 'Título é obrigatório';

  @override
  String get noGtdContexts => 'Nenhum contexto GTD encontrado';

  @override
  String get navToday => 'Hoje';

  @override
  String get hideAmounts => 'Ocultar valores';

  @override
  String get showAmounts => 'Mostrar valores';

  @override
  String get matrixUrgent => 'Urgente';

  @override
  String get matrixNotUrgent => 'Não urgente';

  @override
  String get matrixImportant => 'Importante';

  @override
  String get matrixNotImportant => 'Não importante';

  @override
  String get matrixDoNowMeaning => 'Urgente e importante';

  @override
  String get matrixScheduleMeaning => 'Importante, sem pressa';

  @override
  String get matrixDelegateMeaning => 'Urgente, mas não importante';

  @override
  String get matrixEliminateMeaning => 'Nem urgente nem importante';

  @override
  String get matrixDoNowEmpty => 'Nada urgente agora';

  @override
  String get matrixScheduleEmpty => 'Nada para agendar';

  @override
  String get matrixDelegateEmpty => 'Nada para delegar';

  @override
  String get matrixEliminateEmpty => 'Nada para eliminar';

  @override
  String get matrixHint =>
      'Segure e arraste uma tarefa para mudar de quadrante, ou abra o quadrante e use Mover.';

  @override
  String matrixMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count',
      one: 'Mais 1',
    );
    return '$_temp0';
  }

  @override
  String matrixOpenQuadrant(String name, int count) {
    return 'Abrir $name, $count';
  }

  @override
  String get matrixShowAll => 'Ver os quatro quadrantes';

  @override
  String matrixMoveTask(String title) {
    return 'Mover $title';
  }

  @override
  String get matrixMoveTitle => 'Mover tarefa';

  @override
  String matrixMoved(String name) {
    return 'Movida para $name';
  }

  @override
  String get navLabel => 'Navegação principal';

  @override
  String get navAddTask => 'Adicionar tarefa';

  @override
  String get tasksViewList => 'Lista';

  @override
  String get tasksViewPlanner => '1-3-5';

  @override
  String todayLeft(int left, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'Faltam $left de $total',
      one: 'Falta 1 de $total',
    );
    return '$_temp0';
  }

  @override
  String get todayDone => 'Dia concluído';

  @override
  String get noLink => 'Sem vínculo';

  @override
  String get deleteGoalTitle => 'Excluir objetivo?';

  @override
  String get deleteGoalBody =>
      'O progresso e as contribuições serão perdidos. Deseja continuar?';

  @override
  String get contributionHistory => 'Histórico de contribuições';

  @override
  String goalDeadline(String date) {
    return 'Prazo: $date';
  }

  @override
  String get debtPaid => 'Pago';

  @override
  String get debtPending => 'Pendente';

  @override
  String get fieldCounterparty => 'Com quem';

  @override
  String get errorCounterpartyRequired => 'Informe com quem é a dívida.';

  @override
  String get cycleLabel => 'Ciclo';

  @override
  String get cycleDaily => 'Diário';

  @override
  String get cycleWeekly => 'Semanal';

  @override
  String get cycleBiweekly => 'Quinzenal';

  @override
  String get cycleMonthly => 'Mensal';

  @override
  String get cycleQuarterly => 'Trimestral';

  @override
  String get cycleYearly => 'Anual';

  @override
  String get nextDue => 'Próximo vencimento';

  @override
  String nextDueOn(String cycle, String date) {
    return '$cycle · Próximo: $date';
  }

  @override
  String get recurringDeleted => 'Recorrência excluída';

  @override
  String get gtdTitleHint => 'ex.: Enviar a proposta para o cliente';

  @override
  String get gtdQ2Hint => 'Considere se isso trará valor real para você.';

  @override
  String get gtdQ4Hint => 'A regra dos 10 minutos: se sim, faça agora.';

  @override
  String get gtdSomeone => 'alguém';

  @override
  String get gtdNext => 'Próximo';

  @override
  String gtdStep(int step, int total) {
    return 'Pergunta $step de $total';
  }

  @override
  String get gtdContextLabel => 'Contexto';

  @override
  String get gtdGuideDesc => '8 perguntas para esclarecer e priorizar';

  @override
  String get removeButton => 'Remover';

  @override
  String get currencyLabel => 'Moeda';

  @override
  String get currencySearchHint => 'Pesquisar por nome ou código';

  @override
  String get currencyNotFound => 'Nenhuma moeda encontrada';

  @override
  String get dailyQuoteLabel => 'Frase do dia';

  @override
  String get dailyQuoteDesc => 'Ao abrir o app, uma vez por dia';

  @override
  String get dailyQuoteClose => 'Vamos lá';

  @override
  String get todayEmptyTitle => 'O que importa hoje?';

  @override
  String get todayPickBig => 'Escolher grande';

  @override
  String get todayPickMedium => 'Escolher média';

  @override
  String get todayAddSmall => 'Pequena';

  @override
  String get todayMore => 'Mais para hoje';

  @override
  String todayComplete(String title) {
    return 'Concluir $title';
  }

  @override
  String todayReopen(String title) {
    return 'Reabrir $title';
  }

  @override
  String todayPaymentDue(String title) {
    return '$title vence hoje';
  }

  @override
  String todayPaymentLate(String title) {
    return '$title em atraso';
  }

  @override
  String todayPaymentsMore(int count) {
    return 'e mais $count';
  }

  @override
  String get navTasks => 'Tarefas';

  @override
  String get navEisenhower => 'Matriz';

  @override
  String get navGtd => 'GTD';

  @override
  String get advancedOptions => 'Mais opções';

  @override
  String get gtdGuide => 'Guia GTD';

  @override
  String get gtdQ1 => 'O que precisa ser feito?';

  @override
  String get gtdQ2 => 'Esta tarefa precisa realmente ser feita?';

  @override
  String get gtdQ2bQuestion => 'Por que você quer adicioná-la mesmo assim?';

  @override
  String get gtdQ2bSomedayMaybe =>
      'É um lembrete para o futuro (Algum Dia/Talvez)';

  @override
  String get gtdQ2bIdea => 'É uma ideia que não quero esquecer';

  @override
  String get gtdQ2bDelegated =>
      'Alguém me pediu, mas não é minha responsabilidade';

  @override
  String get gtdQ2bKeepAnyway => 'Quero adicionar mesmo assim';

  @override
  String get gtdQ3 => 'Outra pessoa pode fazer essa tarefa por você?';

  @override
  String get gtdQ3DelegateTo => 'Para quem você vai delegar?';

  @override
  String get gtdQ3DelegateHint => 'Nome da pessoa';

  @override
  String get gtdQ3FollowUp => 'Quer um lembrete para cobrar essa pessoa?';

  @override
  String get gtdQ4 => 'Esta tarefa pode ser feita em menos de 10 minutos?';

  @override
  String get gtdQ4bQuestion => 'Por que não fazer agora?';

  @override
  String get gtdQ4bBusy => 'Estou ocupado no momento';

  @override
  String get gtdQ4bNeedContext => 'Preciso de mais contexto ou informação';

  @override
  String get gtdQ4bNotRightTime => 'Não é o momento certo';

  @override
  String get gtdQ4bDoItNow => 'Você tem razão, vou fazer agora';

  @override
  String get gtdQ4bOther => 'Outro motivo';

  @override
  String get gtdQ5 =>
      'Esta tarefa é importante para seus objetivos e projetos?';

  @override
  String get gtdQ5bQuestion => 'Por que você quer mantê-la?';

  @override
  String get gtdQ5bObligation => 'É uma obrigação ou tarefa chata';

  @override
  String get gtdQ5bSomeoneAsking => 'Alguém está me cobrando';

  @override
  String get gtdQ5bReminder => 'Não quero esquecer';

  @override
  String get gtdQ5bCancelTask => 'Cancelar tarefa';

  @override
  String get gtdQ5bOther => 'Outro motivo';

  @override
  String get gtdQ6 => 'Qual a data limite para esta tarefa ser concluída?';

  @override
  String get gtdDeadlineNext20Days => 'Próximos 20 dias';

  @override
  String get gtdQ6bQuestion => 'Por que não tem prazo?';

  @override
  String get gtdQ6bHabit => 'É algo contínuo ou hábito';

  @override
  String get gtdQ6bNotUrgent => 'Não é urgente, mas preciso lembrar';

  @override
  String get gtdQ6bWhenever => 'Pode ser quando der tempo';

  @override
  String get gtdQ6bOther => 'Outro motivo';

  @override
  String get gtdQ7 => 'Qual o impacto se esta tarefa não for concluída?';

  @override
  String get gtdImpactVeryNegative => 'Muito negativo — tudo depende disso';

  @override
  String get gtdImpactNegative => 'Negativo — objetivos importantes afetados';

  @override
  String get gtdImpactModerate => 'Moderado — alguns objetivos afetados';

  @override
  String get gtdImpactLight => 'Leve — poucos objetivos afetados';

  @override
  String get gtdImpactVeryLight => 'Muito leve — atrasos mínimos';

  @override
  String get gtdQ7bQuestion => 'Por que manter a tarefa?';

  @override
  String get gtdQ7bPersonalWish => 'É um desejo pessoal';

  @override
  String get gtdQ7bSomeoneExpects => 'Alguém espera que eu faça';

  @override
  String get gtdQ7bCancelTask => 'Cancelar tarefa';

  @override
  String get gtdQ7bOther => 'Outro motivo';

  @override
  String get gtdReviewTitle => 'Resumo da tarefa';

  @override
  String get gtdReviewDeadlineLabel => 'Prazo';

  @override
  String get gtdReviewPriorityLabel => 'Prioridade';

  @override
  String get gtdReviewImportantLabel => 'Importante';

  @override
  String get gtdReviewUrgentLabel => 'Urgente';

  @override
  String get gtdReviewDelegatedLabel => 'Delegado para';

  @override
  String get gtdReviewEdit => 'Voltar e editar';

  @override
  String get gtdReviewSave => 'Salvar tarefa';

  @override
  String get gtdCancelTitle => 'Cancelar o guia?';

  @override
  String get gtdCancelMessage => 'O progresso será perdido.';

  @override
  String get gtdCancelContinue => 'Continuar';

  @override
  String get gtdCancelDiscard => 'Descartar';

  @override
  String get gtdDoItNowMessage =>
      'Faça agora! Menos de 10 minutos — só faça. ✅';

  @override
  String get gtdAnswerYes => 'Sim';

  @override
  String get gtdAnswerNo => 'Não';

  @override
  String get gtdSkip => 'Pular';

  @override
  String get gtdDiscardMessage =>
      'Adicionado à lista Algum Dia/Talvez. Volte quando estiver pronto.';

  @override
  String get gtdDelegateMessage =>
      'Delegado. Uma nota \'Aguardando\' foi adicionada.';

  @override
  String get gtdDeadlineToday => 'Hoje';

  @override
  String get gtdDeadlineTomorrow => 'Amanhã';

  @override
  String get gtdDeadlineThisWeek => 'Esta semana';

  @override
  String get gtdDeadlineThisMonth => 'Este mês';

  @override
  String get gtdDeadlineNoDeadline => 'Sem prazo';

  @override
  String get gtdDeadlineCustom => 'Data personalizada';

  @override
  String get gtdImpactCritical => 'Crítico — tudo depende disso';

  @override
  String get gtdImpactHigh => 'Alto — grandes consequências';

  @override
  String get gtdImpactMedium => 'Médio — consequências visíveis';

  @override
  String get gtdImpactLow => 'Baixo — consequências menores';

  @override
  String get gtdImpactNone => 'Nenhum — pode ser descartado';

  @override
  String get gtdQ3Hint =>
      'ex: Enviar e-mail, Ligar de volta, Redigir relatório';

  @override
  String get gtdQ8 => 'Qual é o contexto desta tarefa?';

  @override
  String get gtdQ8Hint => '@casa, @computador, @escritório';

  @override
  String get filterApplied => 'Filtro aplicado';

  @override
  String get taskDetailTitle => 'Tarefa';

  @override
  String get editButton => 'Editar';

  @override
  String get deleteButton => 'Excluir';

  @override
  String get deleteConfirmTitle => 'Excluir tarefa?';

  @override
  String get deleteConfirmBody =>
      'A tarefa será removida. Você terá alguns segundos para desfazer.';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get labelStatus => 'Status';

  @override
  String get financeTabLabel => 'Finanças';

  @override
  String get dashboardTabLabel => 'Resumo';

  @override
  String get transactionsTabLabel => 'Transações';

  @override
  String get budgetsTabLabel => 'Orçamentos';

  @override
  String get goalsTabLabel => 'Objetivos';

  @override
  String get debtsTabLabel => 'Dívidas';

  @override
  String get recurringTabLabel => 'Recorrências';

  @override
  String get addTransaction => 'Adicionar transação';

  @override
  String get addGoal => 'Criar objetivo';

  @override
  String get addDebt => 'Adicionar dívida';

  @override
  String get addRecurring => 'Adicionar recorrência';

  @override
  String get addContribution => 'Adicionar contribuição';

  @override
  String get saveTransaction => 'Salvar transação';

  @override
  String get saveGoal => 'Salvar objetivo';

  @override
  String get saveDebt => 'Salvar dívida';

  @override
  String get saveRecurringPayment => 'Salvar';

  @override
  String get setBudgetLimit => 'Definir limite';

  @override
  String get removeBudgetLimit => 'Remover limite';

  @override
  String get emptyTransactions => 'Nenhuma transação';

  @override
  String get emptyTransactionsBody =>
      'Registre sua primeira receita ou despesa.';

  @override
  String get emptyBudgets => 'Sem orçamentos';

  @override
  String get emptyBudgetsBody => 'Defina um limite mensal por categoria.';

  @override
  String get emptyGoals => 'Nenhum objetivo';

  @override
  String get emptyGoalsBody => 'Crie seu primeiro objetivo de poupança.';

  @override
  String get emptyDebts => 'Nenhuma dívida';

  @override
  String get emptyDebtsBody => 'Registre valores a pagar ou a receber.';

  @override
  String get emptyRecurring => 'Nada recorrente ainda';

  @override
  String get emptyRecurringBody =>
      'Adicione salário, assinaturas e contas fixas.';

  @override
  String get emptyDashboard => 'Sem dados financeiros';

  @override
  String get emptyDashboardBody => 'Adicione transações para ver seu resumo.';

  @override
  String get currentBalance => 'Saldo atual';

  @override
  String get netWorth => 'Patrimônio líquido';

  @override
  String noExpensesInMonth(String month) {
    return 'Sem gastos em $month';
  }

  @override
  String get spendingByCategory => 'Gastos por categoria';

  @override
  String get previousMonth => 'Mês anterior';

  @override
  String get nextMonth => 'Próximo mês';

  @override
  String get errorLoadFailed =>
      'Não foi possível carregar os dados. Tente novamente.';

  @override
  String get errorSaveFailed =>
      'Não foi possível salvar. Verifique os campos e tente novamente.';

  @override
  String get errorAmountRequired => 'Informe um valor válido, maior que zero.';

  @override
  String get errorTitleRequired => 'O título é obrigatório.';

  @override
  String get errorCategoryRequired => 'Selecione uma categoria.';

  @override
  String get fieldNote => 'Nota';

  @override
  String get fieldCategory => 'Categoria';

  @override
  String get noLimitSet => 'Sem limite definido';

  @override
  String get income => 'Receita';

  @override
  String get expense => 'Despesa';

  @override
  String get transactionDeleted => 'Transação excluída';

  @override
  String get debtDeleted => 'Dívida excluída';

  @override
  String get recurringActive => 'Ativo';

  @override
  String get recurringPaused => 'Pausado';

  @override
  String get editTransaction => 'Editar transação';

  @override
  String get deleteGoal => 'Excluir objetivo';

  @override
  String get toPay => 'A pagar';

  @override
  String get toReceive => 'A receber';

  @override
  String get linkToFinance => 'Vincular a finanças';

  @override
  String get linkedTo => 'Ligado a';

  @override
  String get categoryAlimentacao => 'Alimentação';

  @override
  String get categoryTransporte => 'Transporte';

  @override
  String get categoryMoradia => 'Moradia';

  @override
  String get categorySaude => 'Saúde';

  @override
  String get categoryEducacao => 'Educação';

  @override
  String get categoryLazer => 'Lazer';

  @override
  String get categoryRoupas => 'Roupas';

  @override
  String get categoryTecnologia => 'Tecnologia';

  @override
  String get categoryOutros => 'Outros';

  @override
  String get categorySalario => 'Salário';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryInvestimentos => 'Investimentos';

  @override
  String get notifChannelTasksName => 'Lembretes de tarefas';

  @override
  String get notifChannelTasksDesc =>
      'Lembretes pouco antes de uma tarefa vencer';

  @override
  String get notifChannelRecurringName => 'Lembretes de tarefas recorrentes';

  @override
  String get notifChannelRecurringDesc => 'Lembretes de tarefas que se repetem';

  @override
  String get notifChannelBriefingName => 'Resumo da manhã';

  @override
  String get notifChannelBriefingDesc => 'Um resumo das tarefas de hoje';

  @override
  String get notifChannelBudgetName => 'Alertas de orçamento';

  @override
  String get notifChannelBudgetDesc =>
      'Alertas quando os gastos chegam a 80% e 100% de um orçamento';

  @override
  String get notifChannelDebtsName => 'Lembretes de dívidas';

  @override
  String get notifChannelDebtsDesc =>
      'Um lembrete um dia antes do vencimento de uma dívida';

  @override
  String get notifChannelGoalsName => 'Alertas de objetivos';

  @override
  String get notifChannelGoalsDesc =>
      'Alertas quando um objetivo de poupança fica atrasado';

  @override
  String get notifChannelPaymentsName => 'Contas e assinaturas';

  @override
  String get notifChannelPaymentsDesc =>
      'Um lembrete um dia antes de um pagamento recorrente';

  @override
  String get notifChannelQuotesName => 'Frases motivacionais';

  @override
  String get notifChannelQuotesDesc =>
      'Uma frase motivacional de vez em quando';

  @override
  String get notifTaskReminderTitle => 'Tarefa prestes a vencer';

  @override
  String get notifTaskNowTitle => 'Está na hora';

  @override
  String notifTaskReminderBody(String title, String time) {
    return '$title vence às $time';
  }

  @override
  String notifTaskDueTodayBody(String title) {
    return '$title vence hoje';
  }

  @override
  String get notifRecurringTaskTitle => 'Tarefa recorrente prestes a vencer';

  @override
  String notifBriefingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas para hoje',
      one: '$count tarefa para hoje',
    );
    return '$_temp0';
  }

  @override
  String notifBriefingBody(String titles) {
    return '$titles';
  }

  @override
  String notifBriefingBodyMore(String titles, int remaining) {
    return '$titles e mais $remaining';
  }

  @override
  String notifBudget80Title(String category) {
    return '$category: 80% do orçamento usado';
  }

  @override
  String get notifBudget80Body => 'Você usou 80% do limite deste mês.';

  @override
  String notifBudget100Title(String category) {
    return '$category: limite do orçamento atingido';
  }

  @override
  String get notifBudget100Body => 'Você atingiu o limite deste mês.';

  @override
  String get notifDebtDueTitle => 'Pagamento vence amanhã';

  @override
  String get notifDebtReceiveTitle => 'Valor a receber amanhã';

  @override
  String notifDebtBody(String title) {
    return '$title';
  }

  @override
  String get notifGoalOffTrackTitle => 'Objetivo ficando para trás';

  @override
  String notifGoalOffTrackBody(String title) {
    return '$title está atrasada. Uma pequena contribuição ajuda.';
  }

  @override
  String get notifPaymentDueTitle => 'Conta vence amanhã';

  @override
  String notifPaymentBody(String title) {
    return '$title';
  }

  @override
  String get notifQuoteTitle => 'Motivação do dia';

  @override
  String get notifSettingsTitle => 'Notificações';

  @override
  String get notifSettingsTypesHeader => 'Tipos de notificação';

  @override
  String get notifSettingsBriefingTime => 'Horário do resumo';

  @override
  String get notifSettingsQuotesHeader => 'Frases motivacionais';

  @override
  String get notifSettingsQuotesOffHint =>
      'Ative as frases motivacionais para escolher a frequência.';

  @override
  String get notifSettingsQuoteFrequency => 'Frequência';

  @override
  String get notifSettingsQuoteDaily => 'Diária';

  @override
  String get notifSettingsQuoteWeekly => 'Às segundas';

  @override
  String get notifSettingsQuoteRandom => 'Aleatória';

  @override
  String get notifSettingsQuoteRandomHint =>
      'Em dias e horários variados, a cada poucos dias.';

  @override
  String get notifSettingsQuoteTime => 'Horário da frase';

  @override
  String get notifSettingsQuietHeader => 'Horário de silêncio';

  @override
  String get notifSettingsQuietEnabled =>
      'Reter notificações no horário de silêncio';

  @override
  String get notifSettingsQuietDesc =>
      'Tarefas com hora marcada tocam sempre na hora. O resto é entregue quando este período terminar.';

  @override
  String get notifSettingsQuietStart => 'Das';

  @override
  String get notifSettingsQuietEnd => 'Até';

  @override
  String get notifSettingsPermissionDeniedTitle =>
      'As notificações estão desativadas';

  @override
  String get notifSettingsPermissionDeniedBody =>
      'Permita as notificações do AGENDA nas configurações do dispositivo para receber lembretes.';

  @override
  String get notifSettingsAllowButton => 'Permitir notificações';

  @override
  String get notifSettingsOpenSettingsButton => 'Abrir configurações';

  @override
  String get notifSettingsExactTitle => 'Horários exatos dos lembretes';

  @override
  String get notifSettingsExactBody =>
      'O Android pode atrasar os lembretes se os alarmes exatos não forem permitidos.';

  @override
  String get notifSettingsExactButton => 'Permitir alarmes exatos';

  @override
  String notifSettingsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lembretes aguardam um espaço livre',
      one: '$count lembrete aguarda um espaço livre',
    );
    return '$_temp0';
  }

  @override
  String get notifSettingsPrivacyNote =>
      'Os lembretes são agendados somente neste dispositivo. Nada é enviado para lugar nenhum.';

  @override
  String get backupMenuLabel => 'Backup e restauração';

  @override
  String get backupScreenTitle => 'Backup e restauração';

  @override
  String get backupExportJson => 'Exportar backup completo (JSON)';

  @override
  String get backupExportJsonDesc =>
      'Tudo em um arquivo, pronto para restaurar.';

  @override
  String get backupExportCsv => 'Exportar planilhas (CSV)';

  @override
  String get backupExportCsvDesc => 'Para abrir em uma planilha.';

  @override
  String get backupExportSaveTitle => 'Salvar backup';

  @override
  String get backupExportDone => 'Backup salvo.';

  @override
  String backupExportCsvDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos salvos.',
      one: '$count arquivo salvo.',
    );
    return '$_temp0';
  }

  @override
  String get backupExportCancelled => 'Exportação cancelada.';

  @override
  String get backupImportAction => 'Importar arquivo de backup';

  @override
  String get backupImportDesc => 'De um backup JSON ou de arquivos CSV.';

  @override
  String get backupPrivacyNote =>
      'Os backups não são criptografados. Guarde-os em um local seguro.';

  @override
  String get backupSafetyHeader => 'Backups de segurança';

  @override
  String get backupSafetyDesc =>
      'Cópias feitas antes de cada importação. Ficam as 3 mais recentes.';

  @override
  String backupSafetyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backups de segurança',
      one: '$count backup de segurança',
      zero: 'Nenhum backup de segurança',
    );
    return '$_temp0';
  }

  @override
  String get backupSafetySaveButton => 'Salvar a cópia mais recente';

  @override
  String get backupSafetyDeleteButton => 'Apagar todos';

  @override
  String get backupSafetyDeleteTitle => 'Apagar os backups de segurança?';

  @override
  String get backupSafetyDeleteBody =>
      'Essas cópias privadas serão removidas definitivamente. Seus dados atuais não são afetados.';

  @override
  String get backupSafetySaved => 'Backup de segurança salvo.';

  @override
  String get backupSafetyNone => 'Ainda não há backup de segurança.';

  @override
  String get backupSafetyDeleted => 'Backups de segurança apagados.';

  @override
  String get backupSafetyFailed =>
      'Não foi possível concluir. Seus dados não foram alterados.';

  @override
  String get backupWorking => 'Processando…';

  @override
  String get backupConfirmTitle => 'Confirmar importação';

  @override
  String get backupConfirmWarning =>
      'Isto substitui os dados listados abaixo. Um backup de segurança é criado antes.';

  @override
  String get backupConfirmPartial =>
      'Somente os tipos de dados presentes nos arquivos são substituídos. O restante é mantido.';

  @override
  String backupConfirmDateRange(String from, String to) {
    return 'Registros de $from a $to';
  }

  @override
  String backupConfirmExportedAt(String date) {
    return 'Exportado em $date';
  }

  @override
  String backupConfirmDeletedIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inclui $count registros excluídos.',
      one: 'Inclui $count registro excluído.',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmWarningsTitle => 'Avisos';

  @override
  String backupWarnDanglingLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros apontam para dados que não estão no arquivo.',
      one: '$count registro aponta para dados que não estão no arquivo.',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmButton => 'Substituir meus dados';

  @override
  String backupCountLine(String label, int count) {
    return '$label: $count';
  }

  @override
  String get backupEntityTasks => 'Tarefas';

  @override
  String get backupEntityTransactions => 'Transações';

  @override
  String get backupEntityCategories => 'Categorias';

  @override
  String get backupEntityBudgets => 'Orçamentos';

  @override
  String get backupEntityGoals => 'Objetivos';

  @override
  String get backupEntityDebts => 'Dívidas';

  @override
  String get backupEntityPayments => 'Pagamentos recorrentes';

  @override
  String get backupImportDone => 'Importação concluída.';

  @override
  String backupImportDoneCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros importados.',
      one: '$count registro importado.',
    );
    return '$_temp0';
  }

  @override
  String get backupErrorUnsupported =>
      'Este arquivo não é um backup válido do AGENDA.';

  @override
  String get backupErrorTooLarge =>
      'Esta seleção é grande demais para importar.';

  @override
  String get backupErrorNewerVersion =>
      'Este backup foi criado por uma versão mais nova do AGENDA.';

  @override
  String get backupErrorMixed =>
      'Escolha um backup JSON ou arquivos CSV, não os dois.';

  @override
  String get backupErrorDuplicate =>
      'Dois dos arquivos selecionados contêm o mesmo tipo de dado.';

  @override
  String get backupErrorGeneric =>
      'Algo deu errado. Seus dados não foram alterados.';

  @override
  String backupErrorImportFailed(String path) {
    return 'A importação falhou. Seus dados não foram alterados. Backup de segurança: $path';
  }

  @override
  String get privacyGetStarted => 'Começar';

  @override
  String get pinSetupTitle => 'Criar PIN';

  @override
  String get privacyIntro =>
      'O AGENDA guarda suas tarefas e finanças somente aqui, no seu aparelho.';

  @override
  String get privacyBulletOffline => 'Funciona sem internet e sem criar conta.';

  @override
  String get privacyBulletNoTracking =>
      'Sem análises de uso e sem relatórios de erro enviados a ninguém.';

  @override
  String get privacyBulletBackup =>
      'Sem backup na nuvem. Exporte um em Configurações.';

  @override
  String get privacyBulletPin =>
      'Proteja o app com um PIN opcional em Configurações > Segurança.';

  @override
  String get appearanceLabel => 'Aparência';

  @override
  String get appearanceSystem => 'Igual ao aparelho';

  @override
  String get appearanceLight => 'Claro';

  @override
  String get appearanceDark => 'Escuro';

  @override
  String get settingsSectionGeneral => 'Geral';

  @override
  String get settingsSectionSecurity => 'Segurança';

  @override
  String get settingsSectionNotifications => 'Notificações';

  @override
  String get settingsSectionData => 'Dados';

  @override
  String get settingsSectionAbout => 'Sobre';

  @override
  String get settingsLanguageDialogTitle => 'Escolher idioma';

  @override
  String get languageNamePtBr => 'Português';

  @override
  String get languageNameEn => 'English';

  @override
  String get lockPinToggle => 'Bloqueio com PIN';

  @override
  String get lockPinToggleDesc => 'Pedir um PIN de 4 dígitos ao abrir o AGENDA';

  @override
  String get lockChangePin => 'Alterar PIN';

  @override
  String get lockBiometricToggle => 'Desbloquear com biometria';

  @override
  String get lockBiometricToggleDesc => 'Usar digital ou rosto em vez do PIN';

  @override
  String get lockBiometricNotEnrolled =>
      'Cadastre uma digital ou rosto nas configurações do aparelho';

  @override
  String get lockTimeoutLabel => 'Bloquear após';

  @override
  String get lockTimeoutDialogTitle => 'Bloquear depois de sair do app';

  @override
  String get lockTimeoutImmediate => 'Imediatamente';

  @override
  String get lockTimeout30s => '30 segundos';

  @override
  String get lockTimeout1m => '1 minuto';

  @override
  String get lockTimeout5m => '5 minutos';

  @override
  String get lockTimeout15m => '15 minutos';

  @override
  String get settingsNotificationsDesc =>
      'Tipos, horários e horário de silêncio';

  @override
  String get settingsDataDesc => 'Exportar ou importar seus dados';

  @override
  String get settingsPrivacyLabel => 'Privacidade';

  @override
  String get settingsVersionLabel => 'Versão';

  @override
  String get lockEnterPinTitle => 'Digite seu PIN';

  @override
  String get pinCreatePrompt => 'Crie um PIN de 4 dígitos';

  @override
  String get pinConfirmPrompt => 'Digite o PIN de novo para confirmar';

  @override
  String get pinCurrentPrompt => 'Digite o PIN atual';

  @override
  String get lockForgotPin => 'Esqueci meu PIN';

  @override
  String get lockBiometricReason => 'Desbloqueie o AGENDA';

  @override
  String get lockForgotReason => 'Confirme que é você para criar um novo PIN';

  @override
  String get lockDeleteDigit => 'Apagar dígito';

  @override
  String lockDigitsEntered(int count) {
    return '$count de 4 dígitos digitados';
  }

  @override
  String get pinEnabledSnack => 'Bloqueio com PIN ativado';

  @override
  String get pinChangedSnack => 'PIN alterado';

  @override
  String get pinDisabledSnack => 'Bloqueio com PIN desativado';

  @override
  String get tasksEmptyBody => 'Adicione sua primeira tarefa ou projeto.';

  @override
  String get tasksEmptyCta => 'Adicionar tarefa';

  @override
  String get tasksSearchEmptyTitle => 'Nenhum resultado';

  @override
  String tasksSearchEmptyBody(String query) {
    return 'Nenhuma tarefa corresponde a \"$query\".';
  }

  @override
  String get gtdEmptyBody =>
      'Adicione contextos como @casa ou @trabalho ao criar ou editar uma tarefa.';

  @override
  String lockWrongPin(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: 'PIN incorreto. Restam $remaining tentativas.',
      one: 'PIN incorreto. Resta $remaining tentativa.',
    );
    return '$_temp0';
  }

  @override
  String lockCooldown(String time) {
    return 'Muitas tentativas. Tente de novo em $time.';
  }

  @override
  String get pinMismatch => 'Os PINs não coincidem. Crie o PIN de novo.';

  @override
  String get lockErrorGeneric =>
      'Não foi possível verificar o PIN. Tente de novo.';

  @override
  String get lockForgotUnavailableTitle => 'Não é possível redefinir o PIN';

  @override
  String get lockForgotUnavailableBody =>
      'Este aparelho não tem bloqueio de tela, então o AGENDA não consegue confirmar que é você. Se não lembrar o PIN, reinstale o AGENDA e restaure um backup JSON.';

  @override
  String get lockForgotCredentialOnlyBody =>
      'Nesta versão do Android, o AGENDA não consegue pedir só o PIN, o padrão ou a senha do aparelho, e o desbloqueio com biometria está desativado. Remova as digitais e os rostos cadastrados nas configurações do aparelho e tente de novo.';

  @override
  String get lockGotIt => 'Entendi';

  @override
  String get pinNoDeviceLockTitle => 'Guarde um backup';

  @override
  String get pinNoDeviceLockBody =>
      'Este aparelho não tem bloqueio de tela. Se esquecer o PIN, não será possível redefini-lo. Exporte um backup JSON depois de criar o PIN.';

  @override
  String get pinNoDeviceLockContinue => 'Criar PIN mesmo assim';

  @override
  String get pinDisableTitle => 'Desativar o bloqueio com PIN?';

  @override
  String get pinDisableBody =>
      'Qualquer pessoa com este aparelho poderá abrir o AGENDA e ver suas tarefas e finanças.';

  @override
  String get pinDisableConfirm => 'Desativar';

  @override
  String get lockBiometricSheetTitle => 'Desbloquear o AGENDA';

  @override
  String get lockBiometricSheetHint => 'Use sua digital ou rosto';

  @override
  String get lockUsePin => 'Usar PIN';

  @override
  String get dueOverdue => 'Atrasadas';

  @override
  String get dueToday => 'Hoje';

  @override
  String get dueUpcoming => 'Próximas';

  @override
  String get dueUndated => 'Sem prazo';

  @override
  String get taskCompleted => 'Tarefa concluída';

  @override
  String get pickNewTask => 'Nova tarefa';

  @override
  String get todayPickSmall => 'Escolher pequena';

  @override
  String slotPlaced(String title) {
    return '$title está em Hoje';
  }

  @override
  String waitingOn(String name) {
    return 'De $name';
  }

  @override
  String get gtdAllContexts => 'Todos';

  @override
  String get formPickDate => 'Escolher data';

  @override
  String get formPickTime => 'Escolher hora';

  @override
  String get formMatrixTitle => 'Prioridade na matriz';

  @override
  String formMatrixGoesTo(String name) {
    return 'Vai para: $name';
  }

  @override
  String get formFewerOptions => 'Menos opções';

  @override
  String get formDetails => 'Detalhes';

  @override
  String get formContextHint => '@casa, @computador';

  @override
  String get gtdSomedayContext => '@algum dia';

  @override
  String get transactionsAll => 'Todas';

  @override
  String get transactionsIncome => 'Receitas';

  @override
  String get transactionsExpenses => 'Despesas';

  @override
  String get transactionsNoneOfType => 'Nenhuma transação deste tipo.';

  @override
  String get dayYesterday => 'Ontem';

  @override
  String debtMarkPaid(String title) {
    return 'Pago: $title';
  }

  @override
  String debtWhoUntil(String who, String date) {
    return '$who, até $date';
  }

  @override
  String get debtsPaid => 'Pagas';

  @override
  String amountOf(String part, String total) {
    return '$part de $total';
  }

  @override
  String get goalLeft => 'Falta';

  @override
  String budgetSpentIn(String month) {
    return 'Gasto em $month';
  }

  @override
  String budgetOfLimits(String amount) {
    return 'de $amount em limites';
  }

  @override
  String get budgetNoLimit => 'Sem limite';

  @override
  String get spendingOther => 'Outras';

  @override
  String get newTransaction => 'Nova transação';

  @override
  String get newDebt => 'Nova dívida';

  @override
  String get newRecurring => 'Nova recorrência';

  @override
  String get editDebt => 'Editar dívida';

  @override
  String get editGoal => 'Editar objetivo';

  @override
  String get editRecurring => 'Editar recorrência';

  @override
  String get fieldDate => 'Data';

  @override
  String get transactionGoal => 'Conta para um objetivo';

  @override
  String get amountErase => 'Apagar dígito';

  @override
  String inDays(int count) {
    return 'Em $count dias';
  }

  @override
  String inMonths(int count) {
    return '$count meses';
  }

  @override
  String get inOneYear => '1 ano';

  @override
  String get autoStartHeader => 'Este aparelho';

  @override
  String get autoStartTitle => 'Lembretes com o app fechado';

  @override
  String get autoStartBody =>
      'Este aparelho bloqueia apps fechados, e os lembretes podem não chegar. Permita o início automático do Agenda.';

  @override
  String get autoStartRow => 'Permitir o início automático do Agenda';

  @override
  String get autoStartOpen => 'Permitir';

  @override
  String get autoStartLater => 'Agora não';

  @override
  String get paymentRecord => 'Registrar pagamento';

  @override
  String get paymentRecordReceived => 'Registrar recebimento';

  @override
  String get paymentIPaid => 'Paguei';

  @override
  String get paymentRecorded => 'Pagamento registrado';

  @override
  String get paymentRemoved => 'Pagamento removido';

  @override
  String get paymentHistory => 'Histórico';

  @override
  String get paymentOnTime => 'No prazo';

  @override
  String paymentDaysLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias depois do prazo',
      one: '1 dia depois do prazo',
    );
    return '$_temp0';
  }

  @override
  String get paymentAddExpense => 'Criar também a despesa';

  @override
  String get paymentAddIncome => 'Criar também a receita';

  @override
  String get debtLeft => 'Falta';

  @override
  String debtPaidOf(String paid, String total) {
    return 'Pago: $paid de $total';
  }

  @override
  String get tasksViewCalendar => 'Calendário';

  @override
  String get calendarDay => 'Dia';

  @override
  String get calendarWeek => 'Semana';

  @override
  String get calendarMonth => 'Mês';

  @override
  String get calendarYear => 'Ano';

  @override
  String get calendarPrevious => 'Anterior';

  @override
  String get calendarNext => 'Próximo';

  @override
  String get calendarMorning => 'Manhã';

  @override
  String get calendarAfternoon => 'Tarde';

  @override
  String get calendarEvening => 'Noite';

  @override
  String get calendarUntimed => 'Sem hora';

  @override
  String get calendarEarly => 'Antes das 06:00';

  @override
  String get calendarRepeats => 'Repete';

  @override
  String calendarAdd(String when) {
    return 'Adicionar tarefa: $when';
  }

  @override
  String calendarCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas',
      one: '$count tarefa',
      zero: 'Nenhuma tarefa',
    );
    return '$_temp0';
  }

  @override
  String calendarDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count concluídas',
      one: '$count concluída',
    );
    return '$_temp0';
  }

  @override
  String calendarMore(int count) {
    return '+$count';
  }

  @override
  String get introEyebrow => 'Você sabia?';

  @override
  String get introTry => 'Experimentar';

  @override
  String get introNever => 'Não mostrar mais';

  @override
  String get introTile => 'Conhecer as funções';

  @override
  String get introTileDesc =>
      'Uma função que você ainda não usou, uma vez por semana';

  @override
  String get introCalendarTitle => 'Veja seu tempo no calendário';

  @override
  String get introCalendarBody =>
      'Suas tarefas por hora, por semana, por mês e por ano. Toque em uma hora vazia para criar uma tarefa ali mesmo.';

  @override
  String get introRecurringTaskTitle => 'Tarefas que voltam sozinhas';

  @override
  String get introRecurringTaskBody =>
      'Crie uma tarefa e escolha com que frequência ela se repete. Ao concluir, a próxima já fica marcada.';

  @override
  String get introPlannerTitle => 'Um dia que cabe: 1-3-5';

  @override
  String get introPlannerBody =>
      'Escolha uma tarefa grande, três médias e cinco pequenas. O dia termina com o essencial feito.';

  @override
  String get introBudgetTitle => 'Um limite para cada categoria';

  @override
  String get introBudgetBody =>
      'Defina quanto quer gastar com comida, transporte ou o que quiser. O AGENDA avisa ao chegar a 80% e a 100%.';

  @override
  String get introMatrixTitle => 'O que fazer primeiro?';

  @override
  String get introMatrixBody =>
      'A matriz separa o urgente do importante. Segure uma tarefa e arraste para o lugar certo.';

  @override
  String get introRecurringPaymentTitle =>
      'O dinheiro que entra e sai todo mês';

  @override
  String get introRecurringPaymentBody =>
      'Cadastre salário, aluguel e assinaturas uma vez só. O AGENDA pergunta no dia e estima quanto você terá no fim do mês.';

  @override
  String get introGoalTitle => 'Guarde dinheiro com um objetivo';

  @override
  String get introGoalBody =>
      'Dê ao objetivo um nome, um valor e uma data. Cada contribuição mostra quanto falta.';

  @override
  String get introBackupTitle => 'Guarde uma cópia de tudo';

  @override
  String get introBackupBody =>
      'Seus dados ficam só neste aparelho. Exporte um arquivo de vez em quando para não perder tudo junto com o celular.';

  @override
  String get introProjectTitle => 'Coisas grandes, em passos pequenos';

  @override
  String get introProjectBody =>
      'Ao criar uma tarefa, escolha o tipo projeto e divida em passos. O progresso é contado sozinho.';

  @override
  String get introDebtTitle => 'Quem deve a quem';

  @override
  String get introDebtBody =>
      'Anote o que você deve e o que devem a você. Registre cada pagamento e veja quanto falta.';

  @override
  String get introGtdTitle => 'A tarefa certa para onde você está';

  @override
  String get introGtdBody =>
      'Dê um contexto às tarefas, como @casa ou @trabalho, e veja só o que dá para fazer agora.';

  @override
  String get introPinTitle => 'Só para os seus olhos';

  @override
  String get introPinBody =>
      'Proteja o app com um PIN ou com sua digital, em Configurações > Segurança.';

  @override
  String get tourTodayTitle => 'Comece por hoje';

  @override
  String get tourTodayBody =>
      'A tela Hoje mostra o que precisa ser feito e quanto dinheiro você tem. Toque em + para criar uma tarefa.';

  @override
  String get tourTasksTitle => 'As mesmas tarefas, do seu jeito';

  @override
  String get tourTasksBody =>
      'Lista, matriz, 1-3-5, GTD ou calendário. Comece pela lista e experimente as outras quando quiser.';

  @override
  String get tourFinanceTitle => 'Seu dinheiro em um só lugar';

  @override
  String get tourFinanceBody =>
      'Registre receitas e despesas e acompanhe orçamentos, objetivos, dívidas e contas. Tudo fica neste aparelho.';

  @override
  String get tourRemindersTitle => 'Um aviso na hora certa';

  @override
  String get tourRemindersBody =>
      'O AGENDA lembra você das tarefas e das contas mesmo fechado. Para isso, precisa da sua permissão.';

  @override
  String get tourNext => 'Avançar';

  @override
  String get tourSkip => 'Pular';

  @override
  String get tourAllow => 'Permitir notificações';

  @override
  String tourStep(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get currencyWritten => 'Escrita';

  @override
  String get currencyPosition => 'Posição';

  @override
  String get paymentIReceived => 'Recebi';

  @override
  String get dueOtherAmount => 'Outro valor';

  @override
  String get dueNotYet => 'Ainda não';

  @override
  String get dueIncomeToday => 'A receber hoje';

  @override
  String get dueBillToday => 'Vence hoje';

  @override
  String get dueAskTomorrow => 'O AGENDA pergunta de novo amanhã';

  @override
  String get restHeading => 'E o resto?';

  @override
  String get restPending => 'Pendente';

  @override
  String get restForgiven => 'Perdoado';

  @override
  String get nextIncome => 'Próximo recebimento';

  @override
  String get estimateIncoming => 'A receber';

  @override
  String get estimateOutgoing => 'A pagar';

  @override
  String get estimateMonthEnd => 'Fim do mês';

  @override
  String get notifIncomeDueTitle => 'Dinheiro a receber amanhã';

  @override
  String get notifPaymentAskTitle => 'Você já pagou?';

  @override
  String get notifIncomeAskTitle => 'Você já recebeu?';

  @override
  String dueAskAgainAt(String time) {
    return 'O AGENDA pergunta de novo às $time';
  }

  @override
  String restLeft(String amount) {
    return 'Faltam $amount';
  }

  @override
  String restForgivenAmount(String amount) {
    return '$amount perdoados';
  }

  @override
  String changeUp(String amount) {
    return '$amount a mais que na última vez';
  }

  @override
  String changeDown(String amount) {
    return '$amount a menos que na última vez';
  }

  @override
  String paymentDaysEarly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias antes do prazo',
      one: '1 dia antes do prazo',
    );
    return '$_temp0';
  }

  @override
  String get formLinks => 'Faz parte de';

  @override
  String get projectNone => 'Sem projeto';

  @override
  String get projectPick => 'Escolher projeto';

  @override
  String get linkGoalOrDebt => 'Objetivo ou dívida';

  @override
  String get guidesTitle => 'Guias';

  @override
  String get guidesDesc => 'Passo a passo, no navegador';

  @override
  String get guidesFailed => 'Não foi possível abrir o navegador';

  @override
  String get recurringIncomeMonthly => 'Receitas (MRR)';

  @override
  String get recurringExpenseMonthly => 'Despesas';

  @override
  String get recurringMonthlyNet => 'Lucro líquido por mês';

  @override
  String get recurringIncomes => 'Receitas';

  @override
  String get recurringExpenses => 'Despesas';

  @override
  String get goalsSaved => 'Guardado';

  @override
  String get goalsReached => 'Alcançados';

  @override
  String get goalsMonthlyPace => 'Por mês';

  @override
  String goalDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count dias',
      one: 'Falta 1 dia',
      zero: 'Último dia',
    );
    return '$_temp0';
  }

  @override
  String get goalPlanTitle => 'Como chegar lá';

  @override
  String get goalPlanNone => 'Nenhuma receita antes do prazo.';

  @override
  String get goalPlanCovered => 'As suas receitas cobrem.';

  @override
  String goalPlanGap(String amount) {
    return 'Falta $amount';
  }

  @override
  String goalPlanGapDaily(String amount, String daily) {
    return 'Falta $amount · $daily por dia';
  }

  @override
  String amountPerDay(String amount) {
    return '$amount por dia';
  }

  @override
  String get wallet => 'Carteira';

  @override
  String get wallets => 'Carteiras';

  @override
  String get walletDefault => 'Carteira';

  @override
  String get walletNew => 'Nova carteira';

  @override
  String get walletEdit => 'Editar carteira';

  @override
  String get walletSave => 'Salvar';

  @override
  String get walletDelete => 'Excluir carteira';

  @override
  String get walletName => 'Nome';

  @override
  String get walletHint => 'M-Pesa, e-Mola, banco…';

  @override
  String get walletNameRequired => 'Informe um nome.';

  @override
  String get moveMoney => 'Mover dinheiro';

  @override
  String get moveAction => 'Mover';

  @override
  String get moveFrom => 'De';

  @override
  String get moveTo => 'Para';

  @override
  String get moveGoal => 'Objetivo';

  @override
  String get moveBill => 'Conta';

  @override
  String get moveDone => 'Dinheiro movido';

  @override
  String get moveNowhere =>
      'Crie antes um objetivo, uma conta ou outra carteira.';

  @override
  String get outsideBalance => 'Fora do saldo';

  @override
  String get savedToGoal => 'Objetivo';

  @override
  String get walletTransfer => 'Transferir';

  @override
  String get walletsTotal => 'Saldo em todas as carteiras';

  @override
  String get transferFee => 'Taxa de transferência';

  @override
  String get transferFeeFrom => 'Descontar a taxa de';

  @override
  String get transferFeeTooHigh => 'A taxa é maior que o valor.';

  @override
  String transferSummary(String from, String out, String to, String arrives) {
    return 'Sai de $from: $out\nChega a $to: $arrives';
  }

  @override
  String get walletDeposit => 'Depositar';

  @override
  String get walletWithdraw => 'Levantar';

  @override
  String get walletDeposited => 'Depósito registrado';

  @override
  String get walletWithdrawn => 'Levantamento registrado';

  @override
  String get noteOptional => 'Descrição (opcional)';

  @override
  String budgetLeftOf(String left, String limit) {
    return 'Orçamento: restam $left de $limit';
  }

  @override
  String budgetOver(String over) {
    return 'Orçamento: $over acima do limite';
  }

  @override
  String get goalKeepsMoney => 'Fica guardado no objetivo e sai do saldo.';
}
