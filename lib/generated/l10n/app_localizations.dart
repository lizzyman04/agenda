import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('pt', 'BR'),
    Locale('en'),
    Locale('pt'),
  ];

  /// Nome da aplicação exibido na barra de título
  ///
  /// In pt_BR, this message translates to:
  /// **'AGENDA'**
  String get appName;

  /// Título da tela de configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Configurações'**
  String get settingsTitle;

  /// Rótulo para o seletor de idioma nas configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Idioma'**
  String get languageLabel;

  /// Declaração de privacidade exibida no primeiro lançamento (UX-03)
  ///
  /// In pt_BR, this message translates to:
  /// **'Seus dados nunca saem deste aparelho'**
  String get privacyStatement;

  /// Título genérico para estados vazios (UX-04)
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhum item ainda'**
  String get emptyStateTitle;

  /// Ação genérica para estados vazios (UX-04)
  ///
  /// In pt_BR, this message translates to:
  /// **'Toque para adicionar'**
  String get emptyStateAction;

  /// Título da tela de lista de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefas'**
  String get tasksScreenTitle;

  /// Texto de estado vazio na tela de lista de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhuma tarefa'**
  String get noTasks;

  /// Conteúdo da SnackBar após exclusão suave
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefa excluída'**
  String get taskDeleted;

  /// Rótulo da ação de desfazer na SnackBar
  ///
  /// In pt_BR, this message translates to:
  /// **'Desfazer'**
  String get undo;

  /// Texto de estado vazio dentro de um quadrante
  ///
  /// In pt_BR, this message translates to:
  /// **'Vazia'**
  String get quadrantEmpty;

  /// Título da AppBar para a tela do planejador diário
  ///
  /// In pt_BR, this message translates to:
  /// **'Planejamento 1-3-5'**
  String get dayPlannerTitle;

  /// Título da AppBar para a tela do quadro Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Matriz Eisenhower'**
  String get eisenhowerTitle;

  /// Rótulo do quadrante Q1 — Urgente + Importante
  ///
  /// In pt_BR, this message translates to:
  /// **'Fazer Agora'**
  String get eisenhowerDoNow;

  /// Rótulo do quadrante Q2 — Não urgente + Importante
  ///
  /// In pt_BR, this message translates to:
  /// **'Agendar'**
  String get eisenhowerSchedule;

  /// Rótulo do quadrante Q3 — Urgente + Não importante
  ///
  /// In pt_BR, this message translates to:
  /// **'Delegar'**
  String get eisenhowerDelegate;

  /// Rótulo do quadrante Q4 — Não urgente + Não importante
  ///
  /// In pt_BR, this message translates to:
  /// **'Eliminar'**
  String get eisenhowerEliminate;

  /// Título da AppBar ao criar uma nova tarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Nova Tarefa'**
  String get taskFormTitleCreate;

  /// Título da AppBar ao editar uma tarefa existente
  ///
  /// In pt_BR, this message translates to:
  /// **'Editar Tarefa'**
  String get taskFormTitleEdit;

  /// Rótulo do campo de título no formulário de tarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Título'**
  String get fieldTitle;

  /// Erro de validação quando o título está vazio
  ///
  /// In pt_BR, this message translates to:
  /// **'Título é obrigatório'**
  String get fieldTitleRequired;

  /// Rótulo do campo de descrição
  ///
  /// In pt_BR, this message translates to:
  /// **'Descrição'**
  String get fieldDescription;

  /// Rótulo do dropdown de prioridade
  ///
  /// In pt_BR, this message translates to:
  /// **'Prioridade'**
  String get fieldPriority;

  /// Rótulo do campo de data de vencimento
  ///
  /// In pt_BR, this message translates to:
  /// **'Prazo'**
  String get fieldDueDate;

  /// Rótulo do campo de hora de vencimento
  ///
  /// In pt_BR, this message translates to:
  /// **'Horário'**
  String get fieldDueTime;

  /// Placeholder quando nenhuma data de vencimento está definida
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem prazo'**
  String get noDueDate;

  /// Placeholder quando nenhum horário está definido
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem hora'**
  String get noDueTime;

  /// Rótulo do switch isUrgent
  ///
  /// In pt_BR, this message translates to:
  /// **'Urgente'**
  String get fieldUrgent;

  /// Rótulo do switch isImportant
  ///
  /// In pt_BR, this message translates to:
  /// **'Importante'**
  String get fieldImportant;

  /// Rótulo do botão segmentado de categoria de tamanho
  ///
  /// In pt_BR, this message translates to:
  /// **'Tamanho'**
  String get fieldSize;

  /// Rótulo da checkbox isNextAction
  ///
  /// In pt_BR, this message translates to:
  /// **'Próxima ação'**
  String get fieldNextAction;

  /// Rótulo do campo de contexto GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Contexto GTD'**
  String get fieldGtdContext;

  /// Rótulo do campo de aguardando
  ///
  /// In pt_BR, this message translates to:
  /// **'Aguardando'**
  String get fieldWaitingFor;

  /// Rótulo do campo de valor
  ///
  /// In pt_BR, this message translates to:
  /// **'Valor'**
  String get fieldAmount;

  /// Rótulo do campo de moeda
  ///
  /// In pt_BR, this message translates to:
  /// **'Moeda'**
  String get fieldCurrency;

  /// Rótulo do botão salvar
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar'**
  String get saveButton;

  /// Título padrão da AppBar para a tela de projeto
  ///
  /// In pt_BR, this message translates to:
  /// **'Projeto'**
  String get projectScreenTitle;

  /// Rótulo de progresso de conclusão de subtarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'{completed}/{total} subtarefas'**
  String subtasksProgress(int completed, int total);

  /// Rótulo para o FAB/botão de adicionar subtarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionar subtarefa'**
  String get addSubtask;

  /// Prioridade: baixa
  ///
  /// In pt_BR, this message translates to:
  /// **'Baixa'**
  String get priorityLow;

  /// Prioridade: média
  ///
  /// In pt_BR, this message translates to:
  /// **'Média'**
  String get priorityMedium;

  /// Prioridade: alta
  ///
  /// In pt_BR, this message translates to:
  /// **'Alta'**
  String get priorityHigh;

  /// Prioridade: crítica
  ///
  /// In pt_BR, this message translates to:
  /// **'Crítica'**
  String get priorityCritical;

  /// Prioridade: urgente
  ///
  /// In pt_BR, this message translates to:
  /// **'Urgente'**
  String get priorityUrgent;

  /// Tamanho: grande
  ///
  /// In pt_BR, this message translates to:
  /// **'Grande'**
  String get sizeBig;

  /// Tamanho: médio
  ///
  /// In pt_BR, this message translates to:
  /// **'Médio'**
  String get sizeMedium;

  /// Tamanho: pequeno
  ///
  /// In pt_BR, this message translates to:
  /// **'Pequeno'**
  String get sizeSmall;

  /// Tamanho: nenhum
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhum'**
  String get sizeNone;

  /// Tipo de item: tarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefa'**
  String get typeTask;

  /// Tipo de item: projeto
  ///
  /// In pt_BR, this message translates to:
  /// **'Projeto'**
  String get typeProject;

  /// Texto de dica na barra de pesquisa da lista de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Pesquisar tarefas'**
  String get searchTasks;

  /// Rótulo para a seção do seletor de regra de recorrência
  ///
  /// In pt_BR, this message translates to:
  /// **'Recorrência'**
  String get recurrence;

  /// Opção de rádio: sem recorrência
  ///
  /// In pt_BR, this message translates to:
  /// **'Não repete'**
  String get noRecurrence;

  /// Opção de rádio: recorrência diária
  ///
  /// In pt_BR, this message translates to:
  /// **'Diário'**
  String get daily;

  /// Opção de rádio: recorrência semanal
  ///
  /// In pt_BR, this message translates to:
  /// **'Semanal'**
  String get weekly;

  /// Opção de rádio: recorrência mensal
  ///
  /// In pt_BR, this message translates to:
  /// **'Mensal'**
  String get monthly;

  /// Opção de rádio: recorrência anual
  ///
  /// In pt_BR, this message translates to:
  /// **'Anual'**
  String get yearly;

  /// Erro de validação quando o título está vazio (chave alternativa)
  ///
  /// In pt_BR, this message translates to:
  /// **'Título é obrigatório'**
  String get titleRequired;

  /// Texto de estado vazio na tela de filtro GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhum contexto GTD encontrado'**
  String get noGtdContexts;

  /// Aba Hoje
  ///
  /// In pt_BR, this message translates to:
  /// **'Hoje'**
  String get navToday;

  /// Botão que oculta todos os valores
  ///
  /// In pt_BR, this message translates to:
  /// **'Ocultar valores'**
  String get hideAmounts;

  /// Botão que mostra todos os valores
  ///
  /// In pt_BR, this message translates to:
  /// **'Mostrar valores'**
  String get showAmounts;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Urgente'**
  String get matrixUrgent;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Não urgente'**
  String get matrixNotUrgent;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Importante'**
  String get matrixImportant;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Não importante'**
  String get matrixNotImportant;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Urgente e importante'**
  String get matrixDoNowMeaning;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Importante, sem pressa'**
  String get matrixScheduleMeaning;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Urgente, mas não importante'**
  String get matrixDelegateMeaning;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Nem urgente nem importante'**
  String get matrixEliminateMeaning;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Nada urgente agora'**
  String get matrixDoNowEmpty;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Nada para agendar'**
  String get matrixScheduleEmpty;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Nada para delegar'**
  String get matrixDelegateEmpty;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Nada para eliminar'**
  String get matrixEliminateEmpty;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Segure e arraste uma tarefa para mudar de quadrante, ou abra o quadrante e use Mover.'**
  String get matrixHint;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, =1{Mais 1} other{Mais {count}}}'**
  String matrixMore(int count);

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Abrir {name}, {count}'**
  String matrixOpenQuadrant(String name, int count);

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Ver os quatro quadrantes'**
  String get matrixShowAll;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Mover {title}'**
  String matrixMoveTask(String title);

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Mover tarefa'**
  String get matrixMoveTitle;

  /// Matriz de Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Movida para {name}'**
  String matrixMoved(String name);

  /// Nome da barra de abas para leitores de tela
  ///
  /// In pt_BR, this message translates to:
  /// **'Navegação principal'**
  String get navLabel;

  /// Botão de adicionar tarefa na barra de abas
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionar tarefa'**
  String get navAddTask;

  /// Vista em lista das tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Lista'**
  String get tasksViewList;

  /// Vista 1-3-5 das tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'1-3-5'**
  String get tasksViewPlanner;

  /// Tarefas que faltam no dia
  ///
  /// In pt_BR, this message translates to:
  /// **'{left, plural, =1{Falta 1 de {total}} other{Faltam {left} de {total}}}'**
  String todayLeft(int left, int total);

  /// Título quando todas as tarefas do dia estão feitas
  ///
  /// In pt_BR, this message translates to:
  /// **'Dia concluído'**
  String get todayDone;

  /// Etiqueta: Sem vínculo
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem vínculo'**
  String get noLink;

  /// Etiqueta: Excluir objetivo?
  ///
  /// In pt_BR, this message translates to:
  /// **'Excluir objetivo?'**
  String get deleteGoalTitle;

  /// Etiqueta: O progresso e as contribuições serão perdidos. Deseja continuar?
  ///
  /// In pt_BR, this message translates to:
  /// **'O progresso e as contribuições serão perdidos. Deseja continuar?'**
  String get deleteGoalBody;

  /// Etiqueta: Histórico de contribuições
  ///
  /// In pt_BR, this message translates to:
  /// **'Histórico de contribuições'**
  String get contributionHistory;

  /// Etiqueta: Prazo: {date}
  ///
  /// In pt_BR, this message translates to:
  /// **'Prazo: {date}'**
  String goalDeadline(String date);

  /// Etiqueta: Pago
  ///
  /// In pt_BR, this message translates to:
  /// **'Pago'**
  String get debtPaid;

  /// Etiqueta: Pendente
  ///
  /// In pt_BR, this message translates to:
  /// **'Pendente'**
  String get debtPending;

  /// Etiqueta: Com quem
  ///
  /// In pt_BR, this message translates to:
  /// **'Com quem'**
  String get fieldCounterparty;

  /// Etiqueta: Informe com quem é a dívida.
  ///
  /// In pt_BR, this message translates to:
  /// **'Informe com quem é a dívida.'**
  String get errorCounterpartyRequired;

  /// Etiqueta: Ciclo
  ///
  /// In pt_BR, this message translates to:
  /// **'Ciclo'**
  String get cycleLabel;

  /// Etiqueta: Diário
  ///
  /// In pt_BR, this message translates to:
  /// **'Diário'**
  String get cycleDaily;

  /// Etiqueta: Semanal
  ///
  /// In pt_BR, this message translates to:
  /// **'Semanal'**
  String get cycleWeekly;

  /// Etiqueta: Quinzenal
  ///
  /// In pt_BR, this message translates to:
  /// **'Quinzenal'**
  String get cycleBiweekly;

  /// Etiqueta: Mensal
  ///
  /// In pt_BR, this message translates to:
  /// **'Mensal'**
  String get cycleMonthly;

  /// Etiqueta: Trimestral
  ///
  /// In pt_BR, this message translates to:
  /// **'Trimestral'**
  String get cycleQuarterly;

  /// Etiqueta: Anual
  ///
  /// In pt_BR, this message translates to:
  /// **'Anual'**
  String get cycleYearly;

  /// Etiqueta: Próximo vencimento
  ///
  /// In pt_BR, this message translates to:
  /// **'Próximo vencimento'**
  String get nextDue;

  /// Etiqueta: {cycle} · Próximo: {date}
  ///
  /// In pt_BR, this message translates to:
  /// **'{cycle} · Próximo: {date}'**
  String nextDueOn(String cycle, String date);

  /// Etiqueta: Pagamento excluído
  ///
  /// In pt_BR, this message translates to:
  /// **'Recorrência excluída'**
  String get recurringDeleted;

  /// Etiqueta: ex.: Enviar a proposta para o cliente
  ///
  /// In pt_BR, this message translates to:
  /// **'ex.: Enviar a proposta para o cliente'**
  String get gtdTitleHint;

  /// Etiqueta: Considere se isso trará valor real para você.
  ///
  /// In pt_BR, this message translates to:
  /// **'Considere se isso trará valor real para você.'**
  String get gtdQ2Hint;

  /// Etiqueta: A regra dos 10 minutos: se sim, faça agora.
  ///
  /// In pt_BR, this message translates to:
  /// **'A regra dos 10 minutos: se sim, faça agora.'**
  String get gtdQ4Hint;

  /// Etiqueta: alguém
  ///
  /// In pt_BR, this message translates to:
  /// **'alguém'**
  String get gtdSomeone;

  /// Etiqueta: Próximo
  ///
  /// In pt_BR, this message translates to:
  /// **'Próximo'**
  String get gtdNext;

  /// Etiqueta: Pergunta {step} de {total}
  ///
  /// In pt_BR, this message translates to:
  /// **'Pergunta {step} de {total}'**
  String gtdStep(int step, int total);

  /// Etiqueta: Contexto
  ///
  /// In pt_BR, this message translates to:
  /// **'Contexto'**
  String get gtdContextLabel;

  /// Etiqueta: 8 perguntas para esclarecer e priorizar
  ///
  /// In pt_BR, this message translates to:
  /// **'8 perguntas para esclarecer e priorizar'**
  String get gtdGuideDesc;

  /// Etiqueta: Remover
  ///
  /// In pt_BR, this message translates to:
  /// **'Remover'**
  String get removeButton;

  /// Configuração da moeda do app
  ///
  /// In pt_BR, this message translates to:
  /// **'Moeda'**
  String get currencyLabel;

  /// Pesquisa na lista de moedas
  ///
  /// In pt_BR, this message translates to:
  /// **'Pesquisar por nome ou código'**
  String get currencySearchHint;

  /// Pesquisa de moeda sem resultados
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhuma moeda encontrada'**
  String get currencyNotFound;

  /// Configuração: frase ao abrir o app
  ///
  /// In pt_BR, this message translates to:
  /// **'Frase do dia'**
  String get dailyQuoteLabel;

  /// Explica a frase do dia
  ///
  /// In pt_BR, this message translates to:
  /// **'Ao abrir o app, uma vez por dia'**
  String get dailyQuoteDesc;

  /// Botão que fecha a frase do dia
  ///
  /// In pt_BR, this message translates to:
  /// **'Vamos lá'**
  String get dailyQuoteClose;

  /// Título quando o dia não tem tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'O que importa hoje?'**
  String get todayEmptyTitle;

  /// Espaço livre para a tarefa grande
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolher grande'**
  String get todayPickBig;

  /// Espaço livre para uma tarefa média
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolher média'**
  String get todayPickMedium;

  /// Espaço livre para uma tarefa pequena
  ///
  /// In pt_BR, this message translates to:
  /// **'Pequena'**
  String get todayAddSmall;

  /// Tarefas do dia além do limite 1-3-5
  ///
  /// In pt_BR, this message translates to:
  /// **'Mais para hoje'**
  String get todayMore;

  /// Ação de concluir uma tarefa, para leitores de tela
  ///
  /// In pt_BR, this message translates to:
  /// **'Concluir {title}'**
  String todayComplete(String title);

  /// Ação de reabrir uma tarefa, para leitores de tela
  ///
  /// In pt_BR, this message translates to:
  /// **'Reabrir {title}'**
  String todayReopen(String title);

  /// Pagamento que vence hoje
  ///
  /// In pt_BR, this message translates to:
  /// **'{title} vence hoje'**
  String todayPaymentDue(String title);

  /// Pagamento em atraso
  ///
  /// In pt_BR, this message translates to:
  /// **'{title} em atraso'**
  String todayPaymentLate(String title);

  /// Outros pagamentos por pagar
  ///
  /// In pt_BR, this message translates to:
  /// **'e mais {count}'**
  String todayPaymentsMore(int count);

  /// Rótulo da nav inferior para lista de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefas'**
  String get navTasks;

  /// Rótulo da nav inferior para matriz Eisenhower
  ///
  /// In pt_BR, this message translates to:
  /// **'Matriz'**
  String get navEisenhower;

  /// Rótulo da nav inferior para filtro GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'GTD'**
  String get navGtd;

  /// Rótulo da seção expansível no formulário de tarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Mais opções'**
  String get advancedOptions;

  /// Rótulo do botão para abrir o fluxo guiado GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Guia GTD'**
  String get gtdGuide;

  /// Pergunta 1 do guia GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'O que precisa ser feito?'**
  String get gtdQ1;

  /// Pergunta 2 do guia GTD — verificação de necessidade
  ///
  /// In pt_BR, this message translates to:
  /// **'Esta tarefa precisa realmente ser feita?'**
  String get gtdQ2;

  /// Sub-pergunta GTD quando usuário diz que tarefa não é necessária
  ///
  /// In pt_BR, this message translates to:
  /// **'Por que você quer adicioná-la mesmo assim?'**
  String get gtdQ2bQuestion;

  /// Opção GTD Q2b: lembrete futuro
  ///
  /// In pt_BR, this message translates to:
  /// **'É um lembrete para o futuro (Algum Dia/Talvez)'**
  String get gtdQ2bSomedayMaybe;

  /// Opção GTD Q2b: ideia
  ///
  /// In pt_BR, this message translates to:
  /// **'É uma ideia que não quero esquecer'**
  String get gtdQ2bIdea;

  /// Opção GTD Q2b: delegação de terceiro
  ///
  /// In pt_BR, this message translates to:
  /// **'Alguém me pediu, mas não é minha responsabilidade'**
  String get gtdQ2bDelegated;

  /// Opção GTD Q2b: manter mesmo sem necessidade
  ///
  /// In pt_BR, this message translates to:
  /// **'Quero adicionar mesmo assim'**
  String get gtdQ2bKeepAnyway;

  /// Pergunta 3 do guia GTD — verificação de delegação
  ///
  /// In pt_BR, this message translates to:
  /// **'Outra pessoa pode fazer essa tarefa por você?'**
  String get gtdQ3;

  /// Sub-pergunta GTD para nome do delegado
  ///
  /// In pt_BR, this message translates to:
  /// **'Para quem você vai delegar?'**
  String get gtdQ3DelegateTo;

  /// Dica no campo de texto de delegação
  ///
  /// In pt_BR, this message translates to:
  /// **'Nome da pessoa'**
  String get gtdQ3DelegateHint;

  /// Sub-pergunta GTD sobre lembrete de cobrança
  ///
  /// In pt_BR, this message translates to:
  /// **'Quer um lembrete para cobrar essa pessoa?'**
  String get gtdQ3FollowUp;

  /// Pergunta 4 do guia GTD — regra dos 10 minutos
  ///
  /// In pt_BR, this message translates to:
  /// **'Esta tarefa pode ser feita em menos de 10 minutos?'**
  String get gtdQ4;

  /// Sub-pergunta GTD quando tarefa é rápida mas não será feita agora
  ///
  /// In pt_BR, this message translates to:
  /// **'Por que não fazer agora?'**
  String get gtdQ4bQuestion;

  /// Opção GTD Q4b: ocupado
  ///
  /// In pt_BR, this message translates to:
  /// **'Estou ocupado no momento'**
  String get gtdQ4bBusy;

  /// Opção GTD Q4b: precisa de contexto
  ///
  /// In pt_BR, this message translates to:
  /// **'Preciso de mais contexto ou informação'**
  String get gtdQ4bNeedContext;

  /// Opção GTD Q4b: momento inadequado
  ///
  /// In pt_BR, this message translates to:
  /// **'Não é o momento certo'**
  String get gtdQ4bNotRightTime;

  /// Opção GTD Q4b: decidiu fazer agora
  ///
  /// In pt_BR, this message translates to:
  /// **'Você tem razão, vou fazer agora'**
  String get gtdQ4bDoItNow;

  /// Opção GTD Q4b: outro motivo
  ///
  /// In pt_BR, this message translates to:
  /// **'Outro motivo'**
  String get gtdQ4bOther;

  /// Pergunta 5 do guia GTD — verificação de importância
  ///
  /// In pt_BR, this message translates to:
  /// **'Esta tarefa é importante para seus objetivos e projetos?'**
  String get gtdQ5;

  /// Sub-pergunta GTD quando tarefa não é importante
  ///
  /// In pt_BR, this message translates to:
  /// **'Por que você quer mantê-la?'**
  String get gtdQ5bQuestion;

  /// Opção GTD Q5b: obrigação
  ///
  /// In pt_BR, this message translates to:
  /// **'É uma obrigação ou tarefa chata'**
  String get gtdQ5bObligation;

  /// Opção GTD Q5b: cobrança externa
  ///
  /// In pt_BR, this message translates to:
  /// **'Alguém está me cobrando'**
  String get gtdQ5bSomeoneAsking;

  /// Opção GTD Q5b: lembrete
  ///
  /// In pt_BR, this message translates to:
  /// **'Não quero esquecer'**
  String get gtdQ5bReminder;

  /// Opção GTD Q5b: cancelar
  ///
  /// In pt_BR, this message translates to:
  /// **'Cancelar tarefa'**
  String get gtdQ5bCancelTask;

  /// Opção GTD Q5b: outro motivo
  ///
  /// In pt_BR, this message translates to:
  /// **'Outro motivo'**
  String get gtdQ5bOther;

  /// Pergunta 6 do guia GTD — prazo
  ///
  /// In pt_BR, this message translates to:
  /// **'Qual a data limite para esta tarefa ser concluída?'**
  String get gtdQ6;

  /// Opção de prazo GTD: próximos 20 dias
  ///
  /// In pt_BR, this message translates to:
  /// **'Próximos 20 dias'**
  String get gtdDeadlineNext20Days;

  /// Sub-pergunta GTD quando não há prazo definido
  ///
  /// In pt_BR, this message translates to:
  /// **'Por que não tem prazo?'**
  String get gtdQ6bQuestion;

  /// Opção GTD Q6b: hábito ou tarefa contínua
  ///
  /// In pt_BR, this message translates to:
  /// **'É algo contínuo ou hábito'**
  String get gtdQ6bHabit;

  /// Opção GTD Q6b: não urgente, lembrete
  ///
  /// In pt_BR, this message translates to:
  /// **'Não é urgente, mas preciso lembrar'**
  String get gtdQ6bNotUrgent;

  /// Opção GTD Q6b: sem pressa
  ///
  /// In pt_BR, this message translates to:
  /// **'Pode ser quando der tempo'**
  String get gtdQ6bWhenever;

  /// Opção GTD Q6b: outro motivo
  ///
  /// In pt_BR, this message translates to:
  /// **'Outro motivo'**
  String get gtdQ6bOther;

  /// Pergunta 7 do guia GTD — impacto
  ///
  /// In pt_BR, this message translates to:
  /// **'Qual o impacto se esta tarefa não for concluída?'**
  String get gtdQ7;

  /// Nível de impacto GTD: muito negativo
  ///
  /// In pt_BR, this message translates to:
  /// **'Muito negativo — tudo depende disso'**
  String get gtdImpactVeryNegative;

  /// Nível de impacto GTD: negativo
  ///
  /// In pt_BR, this message translates to:
  /// **'Negativo — objetivos importantes afetados'**
  String get gtdImpactNegative;

  /// Nível de impacto GTD: moderado
  ///
  /// In pt_BR, this message translates to:
  /// **'Moderado — alguns objetivos afetados'**
  String get gtdImpactModerate;

  /// Nível de impacto GTD: leve
  ///
  /// In pt_BR, this message translates to:
  /// **'Leve — poucos objetivos afetados'**
  String get gtdImpactLight;

  /// Nível de impacto GTD: muito leve
  ///
  /// In pt_BR, this message translates to:
  /// **'Muito leve — atrasos mínimos'**
  String get gtdImpactVeryLight;

  /// Sub-pergunta GTD quando impacto é nenhum
  ///
  /// In pt_BR, this message translates to:
  /// **'Por que manter a tarefa?'**
  String get gtdQ7bQuestion;

  /// Opção GTD Q7b: desejo pessoal
  ///
  /// In pt_BR, this message translates to:
  /// **'É um desejo pessoal'**
  String get gtdQ7bPersonalWish;

  /// Opção GTD Q7b: expectativa de terceiro
  ///
  /// In pt_BR, this message translates to:
  /// **'Alguém espera que eu faça'**
  String get gtdQ7bSomeoneExpects;

  /// Opção GTD Q7b: cancelar
  ///
  /// In pt_BR, this message translates to:
  /// **'Cancelar tarefa'**
  String get gtdQ7bCancelTask;

  /// Opção GTD Q7b: outro motivo
  ///
  /// In pt_BR, this message translates to:
  /// **'Outro motivo'**
  String get gtdQ7bOther;

  /// Título do card de revisão final do GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Resumo da tarefa'**
  String get gtdReviewTitle;

  /// Rótulo de prazo no card de revisão GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Prazo'**
  String get gtdReviewDeadlineLabel;

  /// Rótulo de prioridade no card de revisão GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Prioridade'**
  String get gtdReviewPriorityLabel;

  /// Rótulo de importância no card de revisão GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Importante'**
  String get gtdReviewImportantLabel;

  /// Rótulo de urgência no card de revisão GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Urgente'**
  String get gtdReviewUrgentLabel;

  /// Rótulo de delegado no card de revisão GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Delegado para'**
  String get gtdReviewDelegatedLabel;

  /// Botão de editar no card de revisão GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Voltar e editar'**
  String get gtdReviewEdit;

  /// Botão de salvar no card de revisão GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar tarefa'**
  String get gtdReviewSave;

  /// Título do diálogo de confirmação de cancelamento GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Cancelar o guia?'**
  String get gtdCancelTitle;

  /// Mensagem do diálogo de cancelamento GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'O progresso será perdido.'**
  String get gtdCancelMessage;

  /// Botão de continuar no diálogo de cancelamento GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Continuar'**
  String get gtdCancelContinue;

  /// Botão de descartar no diálogo de cancelamento GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Descartar'**
  String get gtdCancelDiscard;

  /// Mensagem GTD quando usuário decide fazer a tarefa agora
  ///
  /// In pt_BR, this message translates to:
  /// **'Faça agora! Menos de 10 minutos — só faça. ✅'**
  String get gtdDoItNowMessage;

  /// Resposta sim do guia GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Sim'**
  String get gtdAnswerYes;

  /// Resposta não do guia GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Não'**
  String get gtdAnswerNo;

  /// Rótulo do botão pular no guia GTD
  ///
  /// In pt_BR, this message translates to:
  /// **'Pular'**
  String get gtdSkip;

  /// Mensagem GTD quando a tarefa não é acionável
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionado à lista Algum Dia/Talvez. Volte quando estiver pronto.'**
  String get gtdDiscardMessage;

  /// Mensagem GTD quando a tarefa é delegada
  ///
  /// In pt_BR, this message translates to:
  /// **'Delegado. Uma nota \'Aguardando\' foi adicionada.'**
  String get gtdDelegateMessage;

  /// Opção de prazo GTD: hoje
  ///
  /// In pt_BR, this message translates to:
  /// **'Hoje'**
  String get gtdDeadlineToday;

  /// Opção de prazo GTD: amanhã
  ///
  /// In pt_BR, this message translates to:
  /// **'Amanhã'**
  String get gtdDeadlineTomorrow;

  /// Opção de prazo GTD: esta semana
  ///
  /// In pt_BR, this message translates to:
  /// **'Esta semana'**
  String get gtdDeadlineThisWeek;

  /// Opção de prazo GTD: este mês
  ///
  /// In pt_BR, this message translates to:
  /// **'Este mês'**
  String get gtdDeadlineThisMonth;

  /// Opção de prazo GTD: sem prazo
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem prazo'**
  String get gtdDeadlineNoDeadline;

  /// Opção de prazo GTD: personalizada
  ///
  /// In pt_BR, this message translates to:
  /// **'Data personalizada'**
  String get gtdDeadlineCustom;

  /// Nível de impacto GTD 1 (legado)
  ///
  /// In pt_BR, this message translates to:
  /// **'Crítico — tudo depende disso'**
  String get gtdImpactCritical;

  /// Nível de impacto GTD 2 (legado)
  ///
  /// In pt_BR, this message translates to:
  /// **'Alto — grandes consequências'**
  String get gtdImpactHigh;

  /// Nível de impacto GTD 3 (legado)
  ///
  /// In pt_BR, this message translates to:
  /// **'Médio — consequências visíveis'**
  String get gtdImpactMedium;

  /// Nível de impacto GTD 4 (legado)
  ///
  /// In pt_BR, this message translates to:
  /// **'Baixo — consequências menores'**
  String get gtdImpactLow;

  /// Nível de impacto GTD: nenhum
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhum — pode ser descartado'**
  String get gtdImpactNone;

  /// Dica para o campo de texto Q3 (legado)
  ///
  /// In pt_BR, this message translates to:
  /// **'ex: Enviar e-mail, Ligar de volta, Redigir relatório'**
  String get gtdQ3Hint;

  /// Pergunta 8 do guia GTD — contexto (legado)
  ///
  /// In pt_BR, this message translates to:
  /// **'Qual é o contexto desta tarefa?'**
  String get gtdQ8;

  /// Dica para o campo de contexto Q8 (legado)
  ///
  /// In pt_BR, this message translates to:
  /// **'@casa, @computador, @escritório'**
  String get gtdQ8Hint;

  /// Confirmação após aplicar filtro GTD pela aba
  ///
  /// In pt_BR, this message translates to:
  /// **'Filtro aplicado'**
  String get filterApplied;

  /// Título da barra de apps na tela de detalhes da tarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefa'**
  String get taskDetailTitle;

  /// Rótulo do botão de editar
  ///
  /// In pt_BR, this message translates to:
  /// **'Editar'**
  String get editButton;

  /// Rótulo do botão de excluir
  ///
  /// In pt_BR, this message translates to:
  /// **'Excluir'**
  String get deleteButton;

  /// Título do diálogo de confirmação de exclusão
  ///
  /// In pt_BR, this message translates to:
  /// **'Excluir tarefa?'**
  String get deleteConfirmTitle;

  /// Texto do diálogo de confirmação de exclusão
  ///
  /// In pt_BR, this message translates to:
  /// **'A tarefa será removida. Você terá alguns segundos para desfazer.'**
  String get deleteConfirmBody;

  /// Rótulo do botão cancelar
  ///
  /// In pt_BR, this message translates to:
  /// **'Cancelar'**
  String get cancelButton;

  /// Rótulo de status na tela de detalhes da tarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Status'**
  String get labelStatus;

  /// Rótulo da aba de finanças na barra de navegação inferior
  ///
  /// In pt_BR, this message translates to:
  /// **'Finanças'**
  String get financeTabLabel;

  /// Rótulo da sub-aba Resumo na tela de finanças
  ///
  /// In pt_BR, this message translates to:
  /// **'Resumo'**
  String get dashboardTabLabel;

  /// Rótulo da sub-aba Transações na tela de finanças
  ///
  /// In pt_BR, this message translates to:
  /// **'Transações'**
  String get transactionsTabLabel;

  /// Rótulo da sub-aba Orçamentos na tela de finanças
  ///
  /// In pt_BR, this message translates to:
  /// **'Orçamentos'**
  String get budgetsTabLabel;

  /// Rótulo da sub-aba Objetivos na tela de finanças
  ///
  /// In pt_BR, this message translates to:
  /// **'Objetivos'**
  String get goalsTabLabel;

  /// Rótulo da sub-aba Dívidas na tela de finanças
  ///
  /// In pt_BR, this message translates to:
  /// **'Dívidas'**
  String get debtsTabLabel;

  /// Rótulo da sub-aba Recorrências na tela de finanças
  ///
  /// In pt_BR, this message translates to:
  /// **'Recorrências'**
  String get recurringTabLabel;

  /// Tooltip do FAB na tela de transações
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionar transação'**
  String get addTransaction;

  /// Tooltip do FAB na tela de objetivos
  ///
  /// In pt_BR, this message translates to:
  /// **'Criar objetivo'**
  String get addGoal;

  /// Tooltip do FAB na tela de dívidas
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionar dívida'**
  String get addDebt;

  /// Tooltip do FAB na tela de pagamentos recorrentes
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionar recorrência'**
  String get addRecurring;

  /// Botão de adicionar contribuição na tela de detalhe do objetivo
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionar contribuição'**
  String get addContribution;

  /// Rótulo do FilledButton na AppBar do formulário de transação
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar transação'**
  String get saveTransaction;

  /// Rótulo do FilledButton na AppBar do formulário de objetivo
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar objetivo'**
  String get saveGoal;

  /// Rótulo do FilledButton na AppBar do formulário de dívida
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar dívida'**
  String get saveDebt;

  /// Rótulo do FilledButton na AppBar do formulário de pagamento recorrente
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar'**
  String get saveRecurringPayment;

  /// Botão de salvar no BottomSheet de orçamento
  ///
  /// In pt_BR, this message translates to:
  /// **'Definir limite'**
  String get setBudgetLimit;

  /// Segundo botão no BottomSheet de orçamento, quando já existe um limite
  ///
  /// In pt_BR, this message translates to:
  /// **'Remover limite'**
  String get removeBudgetLimit;

  /// Título do estado vazio na tela de transações
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhuma transação'**
  String get emptyTransactions;

  /// Corpo do estado vazio na tela de transações
  ///
  /// In pt_BR, this message translates to:
  /// **'Registre sua primeira receita ou despesa.'**
  String get emptyTransactionsBody;

  /// Título do estado vazio na tela de orçamentos
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem orçamentos'**
  String get emptyBudgets;

  /// Corpo do estado vazio na tela de orçamentos
  ///
  /// In pt_BR, this message translates to:
  /// **'Defina um limite mensal por categoria.'**
  String get emptyBudgetsBody;

  /// Título do estado vazio na tela de objetivos
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhum objetivo'**
  String get emptyGoals;

  /// Corpo do estado vazio na tela de objetivos
  ///
  /// In pt_BR, this message translates to:
  /// **'Crie seu primeiro objetivo de poupança.'**
  String get emptyGoalsBody;

  /// Título do estado vazio na tela de dívidas
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhuma dívida'**
  String get emptyDebts;

  /// Corpo do estado vazio na tela de dívidas
  ///
  /// In pt_BR, this message translates to:
  /// **'Registre valores a pagar ou a receber.'**
  String get emptyDebtsBody;

  /// Título do estado vazio na tela de pagamentos recorrentes
  ///
  /// In pt_BR, this message translates to:
  /// **'Nada recorrente ainda'**
  String get emptyRecurring;

  /// Corpo do estado vazio na tela de pagamentos recorrentes
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicione salário, assinaturas e contas fixas.'**
  String get emptyRecurringBody;

  /// Título do estado vazio no painel de finanças
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem dados financeiros'**
  String get emptyDashboard;

  /// Corpo do estado vazio no painel de finanças
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicione transações para ver seu resumo.'**
  String get emptyDashboardBody;

  /// Rótulo do saldo no cartão de resumo do painel
  ///
  /// In pt_BR, this message translates to:
  /// **'Saldo atual'**
  String get currentBalance;

  /// Rótulo do patrimônio líquido no cartão de resumo do painel
  ///
  /// In pt_BR, this message translates to:
  /// **'Patrimônio líquido'**
  String get netWorth;

  /// Exibido na área do gráfico quando o mês selecionado não tem despesas
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem gastos em {month}'**
  String noExpensesInMonth(String month);

  /// Título da seção de gráficos do painel
  ///
  /// In pt_BR, this message translates to:
  /// **'Gastos por categoria'**
  String get spendingByCategory;

  /// Tooltip da seta de navegação para o mês anterior
  ///
  /// In pt_BR, this message translates to:
  /// **'Mês anterior'**
  String get previousMonth;

  /// Tooltip da seta de navegação para o próximo mês
  ///
  /// In pt_BR, this message translates to:
  /// **'Próximo mês'**
  String get nextMonth;

  /// Mensagem de erro ao falhar o carregamento
  ///
  /// In pt_BR, this message translates to:
  /// **'Não foi possível carregar os dados. Tente novamente.'**
  String get errorLoadFailed;

  /// Mensagem de erro ao falhar o salvamento
  ///
  /// In pt_BR, this message translates to:
  /// **'Não foi possível salvar. Verifique os campos e tente novamente.'**
  String get errorSaveFailed;

  /// Erro de validação quando o valor é zero ou vazio
  ///
  /// In pt_BR, this message translates to:
  /// **'Informe um valor válido, maior que zero.'**
  String get errorAmountRequired;

  /// Erro de validação quando o título está vazio (finanças)
  ///
  /// In pt_BR, this message translates to:
  /// **'O título é obrigatório.'**
  String get errorTitleRequired;

  /// Erro de validação quando nenhuma categoria está selecionada
  ///
  /// In pt_BR, this message translates to:
  /// **'Selecione uma categoria.'**
  String get errorCategoryRequired;

  /// Rótulo do campo de nota opcional no formulário de transação
  ///
  /// In pt_BR, this message translates to:
  /// **'Nota'**
  String get fieldNote;

  /// Rótulo do campo de categoria no formulário de transação
  ///
  /// In pt_BR, this message translates to:
  /// **'Categoria'**
  String get fieldCategory;

  /// Texto exibido quando nenhum limite de orçamento está definido para uma categoria
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem limite definido'**
  String get noLimitSet;

  /// Rótulo para o tipo de transação receita
  ///
  /// In pt_BR, this message translates to:
  /// **'Receita'**
  String get income;

  /// Rótulo para o tipo de transação despesa
  ///
  /// In pt_BR, this message translates to:
  /// **'Despesa'**
  String get expense;

  /// Conteúdo da SnackBar após exclusão suave de transação
  ///
  /// In pt_BR, this message translates to:
  /// **'Transação excluída'**
  String get transactionDeleted;

  /// Conteúdo da SnackBar após exclusão suave de dívida
  ///
  /// In pt_BR, this message translates to:
  /// **'Dívida excluída'**
  String get debtDeleted;

  /// Rótulo do interruptor num pagamento recorrente ativo
  ///
  /// In pt_BR, this message translates to:
  /// **'Ativo'**
  String get recurringActive;

  /// Rótulo do interruptor num pagamento recorrente pausado
  ///
  /// In pt_BR, this message translates to:
  /// **'Pausado'**
  String get recurringPaused;

  /// Título da AppBar ao editar uma transação
  ///
  /// In pt_BR, this message translates to:
  /// **'Editar transação'**
  String get editTransaction;

  /// Tooltip do botão de excluir objetivo
  ///
  /// In pt_BR, this message translates to:
  /// **'Excluir objetivo'**
  String get deleteGoal;

  /// Rótulo para dívidas a pagar
  ///
  /// In pt_BR, this message translates to:
  /// **'A pagar'**
  String get toPay;

  /// Rótulo para dívidas a receber
  ///
  /// In pt_BR, this message translates to:
  /// **'A receber'**
  String get toReceive;

  /// Rótulo da seção de vinculação financeira no formulário de tarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Vincular a finanças'**
  String get linkToFinance;

  /// Rótulo do chip de vinculação na tela de detalhe de tarefa
  ///
  /// In pt_BR, this message translates to:
  /// **'Ligado a'**
  String get linkedTo;

  /// Categoria de despesa: alimentação
  ///
  /// In pt_BR, this message translates to:
  /// **'Alimentação'**
  String get categoryAlimentacao;

  /// Categoria de despesa: transporte
  ///
  /// In pt_BR, this message translates to:
  /// **'Transporte'**
  String get categoryTransporte;

  /// Categoria de despesa: moradia
  ///
  /// In pt_BR, this message translates to:
  /// **'Moradia'**
  String get categoryMoradia;

  /// Categoria de despesa: saúde
  ///
  /// In pt_BR, this message translates to:
  /// **'Saúde'**
  String get categorySaude;

  /// Categoria de despesa: educação
  ///
  /// In pt_BR, this message translates to:
  /// **'Educação'**
  String get categoryEducacao;

  /// Categoria de despesa: lazer
  ///
  /// In pt_BR, this message translates to:
  /// **'Lazer'**
  String get categoryLazer;

  /// Categoria de despesa: roupas
  ///
  /// In pt_BR, this message translates to:
  /// **'Roupas'**
  String get categoryRoupas;

  /// Categoria de despesa: tecnologia
  ///
  /// In pt_BR, this message translates to:
  /// **'Tecnologia'**
  String get categoryTecnologia;

  /// Categoria de despesa/receita: outros
  ///
  /// In pt_BR, this message translates to:
  /// **'Outros'**
  String get categoryOutros;

  /// Categoria de receita: salário
  ///
  /// In pt_BR, this message translates to:
  /// **'Salário'**
  String get categorySalario;

  /// Categoria de receita: freelance
  ///
  /// In pt_BR, this message translates to:
  /// **'Freelance'**
  String get categoryFreelance;

  /// Categoria de receita: investimentos
  ///
  /// In pt_BR, this message translates to:
  /// **'Investimentos'**
  String get categoryInvestimentos;

  /// Nome do canal de notificação Android: lembretes de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Lembretes de tarefas'**
  String get notifChannelTasksName;

  /// Descrição do canal de notificação Android: lembretes de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Lembretes pouco antes de uma tarefa vencer'**
  String get notifChannelTasksDesc;

  /// Nome do canal de notificação Android: tarefas recorrentes
  ///
  /// In pt_BR, this message translates to:
  /// **'Lembretes de tarefas recorrentes'**
  String get notifChannelRecurringName;

  /// Descrição do canal de notificação Android: tarefas recorrentes
  ///
  /// In pt_BR, this message translates to:
  /// **'Lembretes de tarefas que se repetem'**
  String get notifChannelRecurringDesc;

  /// Nome do canal de notificação Android: resumo da manhã
  ///
  /// In pt_BR, this message translates to:
  /// **'Resumo da manhã'**
  String get notifChannelBriefingName;

  /// Descrição do canal de notificação Android: resumo da manhã
  ///
  /// In pt_BR, this message translates to:
  /// **'Um resumo das tarefas de hoje'**
  String get notifChannelBriefingDesc;

  /// Nome do canal de notificação Android: alertas de orçamento
  ///
  /// In pt_BR, this message translates to:
  /// **'Alertas de orçamento'**
  String get notifChannelBudgetName;

  /// Descrição do canal de notificação Android: alertas de orçamento
  ///
  /// In pt_BR, this message translates to:
  /// **'Alertas quando os gastos chegam a 80% e 100% de um orçamento'**
  String get notifChannelBudgetDesc;

  /// Nome do canal de notificação Android: lembretes de dívidas
  ///
  /// In pt_BR, this message translates to:
  /// **'Lembretes de dívidas'**
  String get notifChannelDebtsName;

  /// Descrição do canal de notificação Android: lembretes de dívidas
  ///
  /// In pt_BR, this message translates to:
  /// **'Um lembrete um dia antes do vencimento de uma dívida'**
  String get notifChannelDebtsDesc;

  /// Nome do canal de notificação Android: alertas de metas
  ///
  /// In pt_BR, this message translates to:
  /// **'Alertas de objetivos'**
  String get notifChannelGoalsName;

  /// Descrição do canal de notificação Android: alertas de metas
  ///
  /// In pt_BR, this message translates to:
  /// **'Alertas quando um objetivo de poupança fica atrasado'**
  String get notifChannelGoalsDesc;

  /// Nome do canal de notificação Android: contas e assinaturas
  ///
  /// In pt_BR, this message translates to:
  /// **'Contas e assinaturas'**
  String get notifChannelPaymentsName;

  /// Descrição do canal de notificação Android: contas e assinaturas
  ///
  /// In pt_BR, this message translates to:
  /// **'Um lembrete um dia antes de um pagamento recorrente'**
  String get notifChannelPaymentsDesc;

  /// Nome do canal de notificação Android: frases motivacionais
  ///
  /// In pt_BR, this message translates to:
  /// **'Frases motivacionais'**
  String get notifChannelQuotesName;

  /// Descrição do canal de notificação Android: frases motivacionais
  ///
  /// In pt_BR, this message translates to:
  /// **'Uma frase motivacional de vez em quando'**
  String get notifChannelQuotesDesc;

  /// Título da notificação: tarefa prestes a vencer
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefa prestes a vencer'**
  String get notifTaskReminderTitle;

  /// Notification title: the time of a task has come; the body is the task title
  ///
  /// In pt_BR, this message translates to:
  /// **'Está na hora'**
  String get notifTaskNowTitle;

  /// Corpo da notificação: título da tarefa e horário de vencimento
  ///
  /// In pt_BR, this message translates to:
  /// **'{title} vence às {time}'**
  String notifTaskReminderBody(String title, String time);

  /// Corpo da notificação: tarefa sem horário vence hoje
  ///
  /// In pt_BR, this message translates to:
  /// **'{title} vence hoje'**
  String notifTaskDueTodayBody(String title);

  /// Título da notificação: tarefa recorrente prestes a vencer
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefa recorrente prestes a vencer'**
  String get notifRecurringTaskTitle;

  /// Título do resumo da manhã com o número de tarefas de hoje
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, one{{count} tarefa para hoje} other{{count} tarefas para hoje}}'**
  String notifBriefingTitle(int count);

  /// Corpo do resumo da manhã: os primeiros títulos de tarefas, já unidos
  ///
  /// In pt_BR, this message translates to:
  /// **'{titles}'**
  String notifBriefingBody(String titles);

  /// Corpo do resumo da manhã quando há mais tarefas do que as listadas
  ///
  /// In pt_BR, this message translates to:
  /// **'{titles} e mais {remaining}'**
  String notifBriefingBodyMore(String titles, int remaining);

  /// Título do alerta de orçamento em 80% do limite (sem valores)
  ///
  /// In pt_BR, this message translates to:
  /// **'{category}: 80% do orçamento usado'**
  String notifBudget80Title(String category);

  /// Corpo do alerta de orçamento em 80% (sem valores)
  ///
  /// In pt_BR, this message translates to:
  /// **'Você usou 80% do limite deste mês.'**
  String get notifBudget80Body;

  /// Título do alerta de orçamento em 100% do limite (sem valores)
  ///
  /// In pt_BR, this message translates to:
  /// **'{category}: limite do orçamento atingido'**
  String notifBudget100Title(String category);

  /// Corpo do alerta de orçamento em 100% (sem valores)
  ///
  /// In pt_BR, this message translates to:
  /// **'Você atingiu o limite deste mês.'**
  String get notifBudget100Body;

  /// Título da notificação: dívida a pagar vence amanhã
  ///
  /// In pt_BR, this message translates to:
  /// **'Pagamento vence amanhã'**
  String get notifDebtDueTitle;

  /// Título da notificação: dívida a receber vence amanhã
  ///
  /// In pt_BR, this message translates to:
  /// **'Valor a receber amanhã'**
  String get notifDebtReceiveTitle;

  /// Corpo da notificação de dívida: apenas o título
  ///
  /// In pt_BR, this message translates to:
  /// **'{title}'**
  String notifDebtBody(String title);

  /// Título da notificação: meta de economia atrasada
  ///
  /// In pt_BR, this message translates to:
  /// **'Objetivo ficando para trás'**
  String get notifGoalOffTrackTitle;

  /// Corpo da notificação: título da meta e um incentivo (sem valores)
  ///
  /// In pt_BR, this message translates to:
  /// **'{title} está atrasada. Uma pequena contribuição ajuda.'**
  String notifGoalOffTrackBody(String title);

  /// Título da notificação: pagamento recorrente vence amanhã
  ///
  /// In pt_BR, this message translates to:
  /// **'Conta vence amanhã'**
  String get notifPaymentDueTitle;

  /// Corpo da notificação de pagamento recorrente: apenas o título
  ///
  /// In pt_BR, this message translates to:
  /// **'{title}'**
  String notifPaymentBody(String title);

  /// Título da notificação de frase motivacional
  ///
  /// In pt_BR, this message translates to:
  /// **'Motivação do dia'**
  String get notifQuoteTitle;

  /// Título da página de configurações de notificações
  ///
  /// In pt_BR, this message translates to:
  /// **'Notificações'**
  String get notifSettingsTitle;

  /// Cabeçalho da seção dos interruptores por tipo
  ///
  /// In pt_BR, this message translates to:
  /// **'Tipos de notificação'**
  String get notifSettingsTypesHeader;

  /// Rótulo do seletor de horário do resumo da manhã
  ///
  /// In pt_BR, this message translates to:
  /// **'Horário do resumo'**
  String get notifSettingsBriefingTime;

  /// Cabeçalho da seção de frases motivacionais
  ///
  /// In pt_BR, this message translates to:
  /// **'Frases motivacionais'**
  String get notifSettingsQuotesHeader;

  /// Dica exibida enquanto as frases motivacionais estão desativadas
  ///
  /// In pt_BR, this message translates to:
  /// **'Ative as frases motivacionais para escolher a frequência.'**
  String get notifSettingsQuotesOffHint;

  /// Rótulo do controle de frequência das frases
  ///
  /// In pt_BR, this message translates to:
  /// **'Frequência'**
  String get notifSettingsQuoteFrequency;

  /// Opção de frequência das frases: todos os dias
  ///
  /// In pt_BR, this message translates to:
  /// **'Diária'**
  String get notifSettingsQuoteDaily;

  /// Opção de frequência das frases: uma vez por semana, às segundas
  ///
  /// In pt_BR, this message translates to:
  /// **'Às segundas'**
  String get notifSettingsQuoteWeekly;

  /// Opção de frequência das frases: dias e horários variados
  ///
  /// In pt_BR, this message translates to:
  /// **'Aleatória'**
  String get notifSettingsQuoteRandom;

  /// Explica a frequência aleatória das frases
  ///
  /// In pt_BR, this message translates to:
  /// **'Em dias e horários variados, a cada poucos dias.'**
  String get notifSettingsQuoteRandomHint;

  /// Rótulo do seletor de horário da frase
  ///
  /// In pt_BR, this message translates to:
  /// **'Horário da frase'**
  String get notifSettingsQuoteTime;

  /// Cabeçalho da seção de horário de silêncio
  ///
  /// In pt_BR, this message translates to:
  /// **'Horário de silêncio'**
  String get notifSettingsQuietHeader;

  /// Rótulo do interruptor: ativar horário de silêncio
  ///
  /// In pt_BR, this message translates to:
  /// **'Reter notificações no horário de silêncio'**
  String get notifSettingsQuietEnabled;

  /// Explica o que o horário de silêncio faz
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefas com hora marcada tocam sempre na hora. O resto é entregue quando este período terminar.'**
  String get notifSettingsQuietDesc;

  /// Rótulo do início do horário de silêncio
  ///
  /// In pt_BR, this message translates to:
  /// **'Das'**
  String get notifSettingsQuietStart;

  /// Rótulo do fim do horário de silêncio
  ///
  /// In pt_BR, this message translates to:
  /// **'Até'**
  String get notifSettingsQuietEnd;

  /// Título do aviso quando a permissão de notificação é negada
  ///
  /// In pt_BR, this message translates to:
  /// **'As notificações estão desativadas'**
  String get notifSettingsPermissionDeniedTitle;

  /// Corpo do aviso quando a permissão de notificação é negada
  ///
  /// In pt_BR, this message translates to:
  /// **'Permita as notificações do AGENDA nas configurações do dispositivo para receber lembretes.'**
  String get notifSettingsPermissionDeniedBody;

  /// Botão que solicita a permissão de notificação
  ///
  /// In pt_BR, this message translates to:
  /// **'Permitir notificações'**
  String get notifSettingsAllowButton;

  /// Botão que abre as configurações de notificação do sistema para o app
  ///
  /// In pt_BR, this message translates to:
  /// **'Abrir configurações'**
  String get notifSettingsOpenSettingsButton;

  /// Título do aviso sobre a permissão de alarmes exatos
  ///
  /// In pt_BR, this message translates to:
  /// **'Horários exatos dos lembretes'**
  String get notifSettingsExactTitle;

  /// Corpo do aviso sobre a permissão de alarmes exatos
  ///
  /// In pt_BR, this message translates to:
  /// **'O Android pode atrasar os lembretes se os alarmes exatos não forem permitidos.'**
  String get notifSettingsExactBody;

  /// Botão que abre a tela de permissão de alarmes exatos
  ///
  /// In pt_BR, this message translates to:
  /// **'Permitir alarmes exatos'**
  String get notifSettingsExactButton;

  /// Quantidade de lembretes adiados pelo limite de agendamento da plataforma
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, one{{count} lembrete aguarda um espaço livre} other{{count} lembretes aguardam um espaço livre}}'**
  String notifSettingsWaiting(int count);

  /// Nota de privacidade na página de configurações de notificações
  ///
  /// In pt_BR, this message translates to:
  /// **'Os lembretes são agendados somente neste dispositivo. Nada é enviado para lugar nenhum.'**
  String get notifSettingsPrivacyNote;

  /// Item do menu de configurações que abre a tela de backup
  ///
  /// In pt_BR, this message translates to:
  /// **'Backup e restauração'**
  String get backupMenuLabel;

  /// Título da tela de backup
  ///
  /// In pt_BR, this message translates to:
  /// **'Backup e restauração'**
  String get backupScreenTitle;

  /// Ação: exportar backup completo em JSON
  ///
  /// In pt_BR, this message translates to:
  /// **'Exportar backup completo (JSON)'**
  String get backupExportJson;

  /// Descreve a exportação em JSON
  ///
  /// In pt_BR, this message translates to:
  /// **'Tudo em um arquivo, pronto para restaurar.'**
  String get backupExportJsonDesc;

  /// Ação: exportar arquivos CSV
  ///
  /// In pt_BR, this message translates to:
  /// **'Exportar planilhas (CSV)'**
  String get backupExportCsv;

  /// Descreve a exportação em CSV
  ///
  /// In pt_BR, this message translates to:
  /// **'Para abrir em uma planilha.'**
  String get backupExportCsvDesc;

  /// Título do diálogo de salvar arquivo
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar backup'**
  String get backupExportSaveTitle;

  /// Mensagem após exportação JSON bem-sucedida
  ///
  /// In pt_BR, this message translates to:
  /// **'Backup salvo.'**
  String get backupExportDone;

  /// Mensagem após exportação CSV com o número de arquivos
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, one{{count} arquivo salvo.} other{{count} arquivos salvos.}}'**
  String backupExportCsvDone(int count);

  /// Mensagem quando o usuário cancela o diálogo de salvar
  ///
  /// In pt_BR, this message translates to:
  /// **'Exportação cancelada.'**
  String get backupExportCancelled;

  /// Ação: escolher um arquivo para importar
  ///
  /// In pt_BR, this message translates to:
  /// **'Importar arquivo de backup'**
  String get backupImportAction;

  /// Descreve o fluxo de importação
  ///
  /// In pt_BR, this message translates to:
  /// **'De um backup JSON ou de arquivos CSV.'**
  String get backupImportDesc;

  /// Nota de privacidade: backups são arquivos simples
  ///
  /// In pt_BR, this message translates to:
  /// **'Os backups não são criptografados. Guarde-os em um local seguro.'**
  String get backupPrivacyNote;

  /// Cabeçalho da seção de backups de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'Backups de segurança'**
  String get backupSafetyHeader;

  /// Descreve os backups de segurança automáticos
  ///
  /// In pt_BR, this message translates to:
  /// **'Cópias feitas antes de cada importação. Ficam as 3 mais recentes.'**
  String get backupSafetyDesc;

  /// Quantidade de backups de segurança guardados
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, =0{Nenhum backup de segurança} one{{count} backup de segurança} other{{count} backups de segurança}}'**
  String backupSafetyCount(int count);

  /// Botão que salva a cópia de segurança mais recente em um local escolhido
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar a cópia mais recente'**
  String get backupSafetySaveButton;

  /// Botão que apaga todos os backups de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'Apagar todos'**
  String get backupSafetyDeleteButton;

  /// Título do diálogo de confirmação para apagar os backups de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'Apagar os backups de segurança?'**
  String get backupSafetyDeleteTitle;

  /// Corpo do diálogo de confirmação para apagar os backups de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'Essas cópias privadas serão removidas definitivamente. Seus dados atuais não são afetados.'**
  String get backupSafetyDeleteBody;

  /// Mensagem após salvar um backup de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'Backup de segurança salvo.'**
  String get backupSafetySaved;

  /// Mensagem quando não existe backup de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'Ainda não há backup de segurança.'**
  String get backupSafetyNone;

  /// Mensagem após apagar os backups de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'Backups de segurança apagados.'**
  String get backupSafetyDeleted;

  /// Mensagem de falha ao salvar ou apagar backups de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'Não foi possível concluir. Seus dados não foram alterados.'**
  String get backupSafetyFailed;

  /// Rótulo de progresso durante exportação ou importação
  ///
  /// In pt_BR, this message translates to:
  /// **'Processando…'**
  String get backupWorking;

  /// Título da tela de confirmação de importação
  ///
  /// In pt_BR, this message translates to:
  /// **'Confirmar importação'**
  String get backupConfirmTitle;

  /// Aviso de que a importação substitui dados
  ///
  /// In pt_BR, this message translates to:
  /// **'Isto substitui os dados listados abaixo. Um backup de segurança é criado antes.'**
  String get backupConfirmWarning;

  /// Explica a substituição parcial (por tipo)
  ///
  /// In pt_BR, this message translates to:
  /// **'Somente os tipos de dados presentes nos arquivos são substituídos. O restante é mantido.'**
  String get backupConfirmPartial;

  /// Intervalo de datas coberto pelo arquivo, já formatado
  ///
  /// In pt_BR, this message translates to:
  /// **'Registros de {from} a {to}'**
  String backupConfirmDateRange(String from, String to);

  /// Quando o backup foi exportado, já formatado
  ///
  /// In pt_BR, this message translates to:
  /// **'Exportado em {date}'**
  String backupConfirmExportedAt(String date);

  /// Número de registros excluídos (lixeira) no arquivo
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, one{Inclui {count} registro excluído.} other{Inclui {count} registros excluídos.}}'**
  String backupConfirmDeletedIncluded(int count);

  /// Cabeçalho da lista de avisos na tela de confirmação
  ///
  /// In pt_BR, this message translates to:
  /// **'Avisos'**
  String get backupConfirmWarningsTitle;

  /// Aviso sobre referências a registros ausentes do arquivo
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, one{{count} registro aponta para dados que não estão no arquivo.} other{{count} registros apontam para dados que não estão no arquivo.}}'**
  String backupWarnDanglingLinks(int count);

  /// Botão destrutivo de confirmação
  ///
  /// In pt_BR, this message translates to:
  /// **'Substituir meus dados'**
  String get backupConfirmButton;

  /// Uma linha do resumo da importação: rótulo e quantidade
  ///
  /// In pt_BR, this message translates to:
  /// **'{label}: {count}'**
  String backupCountLine(String label, int count);

  /// Rótulo de entidade do backup: tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefas'**
  String get backupEntityTasks;

  /// Rótulo de entidade do backup: transações
  ///
  /// In pt_BR, this message translates to:
  /// **'Transações'**
  String get backupEntityTransactions;

  /// Rótulo de entidade do backup: categorias
  ///
  /// In pt_BR, this message translates to:
  /// **'Categorias'**
  String get backupEntityCategories;

  /// Rótulo de entidade do backup: orçamentos
  ///
  /// In pt_BR, this message translates to:
  /// **'Orçamentos'**
  String get backupEntityBudgets;

  /// Rótulo de entidade do backup: metas
  ///
  /// In pt_BR, this message translates to:
  /// **'Objetivos'**
  String get backupEntityGoals;

  /// Rótulo de entidade do backup: dívidas
  ///
  /// In pt_BR, this message translates to:
  /// **'Dívidas'**
  String get backupEntityDebts;

  /// Rótulo de entidade do backup: pagamentos recorrentes
  ///
  /// In pt_BR, this message translates to:
  /// **'Pagamentos recorrentes'**
  String get backupEntityPayments;

  /// Mensagem após importação bem-sucedida
  ///
  /// In pt_BR, this message translates to:
  /// **'Importação concluída.'**
  String get backupImportDone;

  /// Resultado da importação com o número de registros
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, one{{count} registro importado.} other{{count} registros importados.}}'**
  String backupImportDoneCount(int count);

  /// Erro de importação: arquivo não reconhecido
  ///
  /// In pt_BR, this message translates to:
  /// **'Este arquivo não é um backup válido do AGENDA.'**
  String get backupErrorUnsupported;

  /// Erro de importação: a seleção está acima do limite de tamanho
  ///
  /// In pt_BR, this message translates to:
  /// **'Esta seleção é grande demais para importar.'**
  String get backupErrorTooLarge;

  /// Erro de importação: backup de versão mais nova que o app
  ///
  /// In pt_BR, this message translates to:
  /// **'Este backup foi criado por uma versão mais nova do AGENDA.'**
  String get backupErrorNewerVersion;

  /// Erro de importação: JSON e CSV selecionados juntos
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolha um backup JSON ou arquivos CSV, não os dois.'**
  String get backupErrorMixed;

  /// Erro de importação: tipo de dado CSV duplicado
  ///
  /// In pt_BR, this message translates to:
  /// **'Dois dos arquivos selecionados contêm o mesmo tipo de dado.'**
  String get backupErrorDuplicate;

  /// Mensagem genérica de falha
  ///
  /// In pt_BR, this message translates to:
  /// **'Algo deu errado. Seus dados não foram alterados.'**
  String get backupErrorGeneric;

  /// Mensagem de falha na importação com o caminho do backup de segurança
  ///
  /// In pt_BR, this message translates to:
  /// **'A importação falhou. Seus dados não foram alterados. Backup de segurança: {path}'**
  String backupErrorImportFailed(String path);

  /// Botão principal da declaração de privacidade no primeiro lançamento (UX-03)
  ///
  /// In pt_BR, this message translates to:
  /// **'Começar'**
  String get privacyGetStarted;

  /// Título e botão principal da criação do PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Criar PIN'**
  String get pinSetupTitle;

  /// Introdução da declaração de privacidade (D-13)
  ///
  /// In pt_BR, this message translates to:
  /// **'O AGENDA guarda suas tarefas e finanças somente aqui, no seu aparelho.'**
  String get privacyIntro;

  /// Item da declaração de privacidade: funciona offline e sem conta (D-13)
  ///
  /// In pt_BR, this message translates to:
  /// **'Funciona sem internet e sem criar conta.'**
  String get privacyBulletOffline;

  /// Item da declaração de privacidade: sem análises nem relatórios de erro (D-13)
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem análises de uso e sem relatórios de erro enviados a ninguém.'**
  String get privacyBulletNoTracking;

  /// Item da declaração de privacidade: sem backup na nuvem, exportar JSON (D-13)
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem backup na nuvem. Exporte um em Configurações.'**
  String get privacyBulletBackup;

  /// Item da declaração de privacidade: PIN opcional (D-13)
  ///
  /// In pt_BR, this message translates to:
  /// **'Proteja o app com um PIN opcional em Configurações > Segurança.'**
  String get privacyBulletPin;

  /// Nome da opção de aparência e título do diálogo
  ///
  /// In pt_BR, this message translates to:
  /// **'Aparência'**
  String get appearanceLabel;

  /// Aparência que segue o aparelho
  ///
  /// In pt_BR, this message translates to:
  /// **'Igual ao aparelho'**
  String get appearanceSystem;

  /// Aparência clara
  ///
  /// In pt_BR, this message translates to:
  /// **'Claro'**
  String get appearanceLight;

  /// Aparência escura
  ///
  /// In pt_BR, this message translates to:
  /// **'Escuro'**
  String get appearanceDark;

  /// Cabeçalho da seção Geral nas configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Geral'**
  String get settingsSectionGeneral;

  /// Cabeçalho da seção Segurança nas configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Segurança'**
  String get settingsSectionSecurity;

  /// Cabeçalho da seção Notificações nas configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Notificações'**
  String get settingsSectionNotifications;

  /// Cabeçalho da seção Dados nas configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Dados'**
  String get settingsSectionData;

  /// Cabeçalho da seção Sobre nas configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Sobre'**
  String get settingsSectionAbout;

  /// Título do diálogo de escolha de idioma
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolher idioma'**
  String get settingsLanguageDialogTitle;

  /// Nome do idioma português (endônimo, nunca traduzido)
  ///
  /// In pt_BR, this message translates to:
  /// **'Português'**
  String get languageNamePtBr;

  /// Nome do idioma inglês (endônimo, nunca traduzido)
  ///
  /// In pt_BR, this message translates to:
  /// **'English'**
  String get languageNameEn;

  /// Interruptor que ativa o bloqueio com PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Bloqueio com PIN'**
  String get lockPinToggle;

  /// Descrição do interruptor de bloqueio com PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Pedir um PIN de 4 dígitos ao abrir o AGENDA'**
  String get lockPinToggleDesc;

  /// Item das configurações para alterar o PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Alterar PIN'**
  String get lockChangePin;

  /// Interruptor que ativa o desbloqueio por biometria
  ///
  /// In pt_BR, this message translates to:
  /// **'Desbloquear com biometria'**
  String get lockBiometricToggle;

  /// Descrição do interruptor de biometria
  ///
  /// In pt_BR, this message translates to:
  /// **'Usar digital ou rosto em vez do PIN'**
  String get lockBiometricToggleDesc;

  /// Aviso quando não há biometria cadastrada no aparelho
  ///
  /// In pt_BR, this message translates to:
  /// **'Cadastre uma digital ou rosto nas configurações do aparelho'**
  String get lockBiometricNotEnrolled;

  /// Rótulo do item de tempo de bloqueio
  ///
  /// In pt_BR, this message translates to:
  /// **'Bloquear após'**
  String get lockTimeoutLabel;

  /// Título do diálogo de tempo de bloqueio
  ///
  /// In pt_BR, this message translates to:
  /// **'Bloquear depois de sair do app'**
  String get lockTimeoutDialogTitle;

  /// Opção de tempo de bloqueio: imediatamente
  ///
  /// In pt_BR, this message translates to:
  /// **'Imediatamente'**
  String get lockTimeoutImmediate;

  /// Opção de tempo de bloqueio: 30 segundos
  ///
  /// In pt_BR, this message translates to:
  /// **'30 segundos'**
  String get lockTimeout30s;

  /// Opção de tempo de bloqueio: 1 minuto
  ///
  /// In pt_BR, this message translates to:
  /// **'1 minuto'**
  String get lockTimeout1m;

  /// Opção de tempo de bloqueio: 5 minutos
  ///
  /// In pt_BR, this message translates to:
  /// **'5 minutos'**
  String get lockTimeout5m;

  /// Opção de tempo de bloqueio: 15 minutos
  ///
  /// In pt_BR, this message translates to:
  /// **'15 minutos'**
  String get lockTimeout15m;

  /// Descrição do item de notificações nas configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Tipos, horários e horário de silêncio'**
  String get settingsNotificationsDesc;

  /// Descrição do item de backup nas configurações
  ///
  /// In pt_BR, this message translates to:
  /// **'Exportar ou importar seus dados'**
  String get settingsDataDesc;

  /// Item da seção Sobre que reabre a declaração de privacidade
  ///
  /// In pt_BR, this message translates to:
  /// **'Privacidade'**
  String get settingsPrivacyLabel;

  /// Item da seção Sobre com a versão do app
  ///
  /// In pt_BR, this message translates to:
  /// **'Versão'**
  String get settingsVersionLabel;

  /// Título da tela de bloqueio
  ///
  /// In pt_BR, this message translates to:
  /// **'Digite seu PIN'**
  String get lockEnterPinTitle;

  /// Instrução da etapa de criação do PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Crie um PIN de 4 dígitos'**
  String get pinCreatePrompt;

  /// Instrução da etapa de confirmação do PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Digite o PIN de novo para confirmar'**
  String get pinConfirmPrompt;

  /// Instrução para digitar o PIN atual
  ///
  /// In pt_BR, this message translates to:
  /// **'Digite o PIN atual'**
  String get pinCurrentPrompt;

  /// Botão de esqueci meu PIN na tela de bloqueio
  ///
  /// In pt_BR, this message translates to:
  /// **'Esqueci meu PIN'**
  String get lockForgotPin;

  /// Motivo exibido na folha de biometria do sistema
  ///
  /// In pt_BR, this message translates to:
  /// **'Desbloqueie o AGENDA'**
  String get lockBiometricReason;

  /// Motivo exibido na verificação do sistema ao redefinir o PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Confirme que é você para criar um novo PIN'**
  String get lockForgotReason;

  /// Dica do botão de apagar no teclado do PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Apagar dígito'**
  String get lockDeleteDigit;

  /// Semântica dos pontos do PIN com a quantidade de dígitos digitados
  ///
  /// In pt_BR, this message translates to:
  /// **'{count} de 4 dígitos digitados'**
  String lockDigitsEntered(int count);

  /// Mensagem após ativar o bloqueio com PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Bloqueio com PIN ativado'**
  String get pinEnabledSnack;

  /// Mensagem após alterar o PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'PIN alterado'**
  String get pinChangedSnack;

  /// Mensagem após desativar o bloqueio com PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Bloqueio com PIN desativado'**
  String get pinDisabledSnack;

  /// Corpo do estado vazio da lista de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicione sua primeira tarefa ou projeto.'**
  String get tasksEmptyBody;

  /// Botão do estado vazio da lista de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionar tarefa'**
  String get tasksEmptyCta;

  /// Título do estado vazio da busca de tarefas
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhum resultado'**
  String get tasksSearchEmptyTitle;

  /// Corpo do estado vazio da busca de tarefas com o termo buscado
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhuma tarefa corresponde a \"{query}\".'**
  String tasksSearchEmptyBody(String query);

  /// Corpo do estado vazio da visão GTD por contexto
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicione contextos como @casa ou @trabalho ao criar ou editar uma tarefa.'**
  String get gtdEmptyBody;

  /// Erro de PIN incorreto com as tentativas restantes antes da espera
  ///
  /// In pt_BR, this message translates to:
  /// **'{remaining, plural, one{PIN incorreto. Resta {remaining} tentativa.} other{PIN incorreto. Restam {remaining} tentativas.}}'**
  String lockWrongPin(int remaining);

  /// Erro de espera após muitas tentativas; time já vem formatado como m:ss
  ///
  /// In pt_BR, this message translates to:
  /// **'Muitas tentativas. Tente de novo em {time}.'**
  String lockCooldown(String time);

  /// Erro quando a confirmação do PIN não coincide
  ///
  /// In pt_BR, this message translates to:
  /// **'Os PINs não coincidem. Crie o PIN de novo.'**
  String get pinMismatch;

  /// Erro genérico ao verificar o PIN (falha do armazenamento seguro)
  ///
  /// In pt_BR, this message translates to:
  /// **'Não foi possível verificar o PIN. Tente de novo.'**
  String get lockErrorGeneric;

  /// Título do diálogo quando não é possível redefinir o PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Não é possível redefinir o PIN'**
  String get lockForgotUnavailableTitle;

  /// Corpo do diálogo quando não é possível redefinir o PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Este aparelho não tem bloqueio de tela, então o AGENDA não consegue confirmar que é você. Se não lembrar o PIN, reinstale o AGENDA e restaure um backup JSON.'**
  String get lockForgotUnavailableBody;

  /// Corpo do diálogo quando o Android não consegue pedir só o PIN, o padrão ou a senha do aparelho
  ///
  /// In pt_BR, this message translates to:
  /// **'Nesta versão do Android, o AGENDA não consegue pedir só o PIN, o padrão ou a senha do aparelho, e o desbloqueio com biometria está desativado. Remova as digitais e os rostos cadastrados nas configurações do aparelho e tente de novo.'**
  String get lockForgotCredentialOnlyBody;

  /// Botão de confirmação de diálogos informativos do bloqueio
  ///
  /// In pt_BR, this message translates to:
  /// **'Entendi'**
  String get lockGotIt;

  /// Título do aviso de aparelho sem bloqueio de tela ao criar o PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Guarde um backup'**
  String get pinNoDeviceLockTitle;

  /// Corpo do aviso de aparelho sem bloqueio de tela ao criar o PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Este aparelho não tem bloqueio de tela. Se esquecer o PIN, não será possível redefini-lo. Exporte um backup JSON depois de criar o PIN.'**
  String get pinNoDeviceLockBody;

  /// Botão para continuar a criação do PIN sem bloqueio de tela no aparelho
  ///
  /// In pt_BR, this message translates to:
  /// **'Criar PIN mesmo assim'**
  String get pinNoDeviceLockContinue;

  /// Título da confirmação para desativar o bloqueio com PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Desativar o bloqueio com PIN?'**
  String get pinDisableTitle;

  /// Corpo da confirmação para desativar o bloqueio com PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Qualquer pessoa com este aparelho poderá abrir o AGENDA e ver suas tarefas e finanças.'**
  String get pinDisableBody;

  /// Botão destrutivo que desativa o bloqueio com PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Desativar'**
  String get pinDisableConfirm;

  /// Título da folha de biometria do Android
  ///
  /// In pt_BR, this message translates to:
  /// **'Desbloquear o AGENDA'**
  String get lockBiometricSheetTitle;

  /// Dica da folha de biometria do Android
  ///
  /// In pt_BR, this message translates to:
  /// **'Use sua digital ou rosto'**
  String get lockBiometricSheetHint;

  /// Botão da folha de biometria do Android que volta ao teclado do PIN
  ///
  /// In pt_BR, this message translates to:
  /// **'Usar PIN'**
  String get lockUsePin;

  /// Grupo da lista: tarefas atrasadas
  ///
  /// In pt_BR, this message translates to:
  /// **'Atrasadas'**
  String get dueOverdue;

  /// Grupo da lista: tarefas de hoje
  ///
  /// In pt_BR, this message translates to:
  /// **'Hoje'**
  String get dueToday;

  /// Grupo da lista: tarefas dos próximos dias
  ///
  /// In pt_BR, this message translates to:
  /// **'Próximas'**
  String get dueUpcoming;

  /// Grupo da lista: tarefas sem prazo
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem prazo'**
  String get dueUndated;

  /// Aviso com opção de desfazer
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefa concluída'**
  String get taskCompleted;

  /// Criar uma tarefa em vez de escolher uma existente
  ///
  /// In pt_BR, this message translates to:
  /// **'Nova tarefa'**
  String get pickNewTask;

  /// Título ao escolher uma tarefa pequena
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolher pequena'**
  String get todayPickSmall;

  /// Aviso depois de pôr uma tarefa no dia, com opção de desfazer
  ///
  /// In pt_BR, this message translates to:
  /// **'{title} está em Hoje'**
  String slotPlaced(String title);

  /// De quem a tarefa está à espera
  ///
  /// In pt_BR, this message translates to:
  /// **'De {name}'**
  String waitingOn(String name);

  /// Mostrar todos os contextos
  ///
  /// In pt_BR, this message translates to:
  /// **'Todos'**
  String get gtdAllContexts;

  /// No description provided for @formPickDate.
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolher data'**
  String get formPickDate;

  /// No description provided for @formPickTime.
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolher hora'**
  String get formPickTime;

  /// No description provided for @formMatrixTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Prioridade na matriz'**
  String get formMatrixTitle;

  /// No description provided for @formMatrixGoesTo.
  ///
  /// In pt_BR, this message translates to:
  /// **'Vai para: {name}'**
  String formMatrixGoesTo(String name);

  /// No description provided for @formFewerOptions.
  ///
  /// In pt_BR, this message translates to:
  /// **'Menos opções'**
  String get formFewerOptions;

  /// No description provided for @formDetails.
  ///
  /// In pt_BR, this message translates to:
  /// **'Detalhes'**
  String get formDetails;

  /// No description provided for @formContextHint.
  ///
  /// In pt_BR, this message translates to:
  /// **'@casa, @computador'**
  String get formContextHint;

  /// No description provided for @gtdSomedayContext.
  ///
  /// In pt_BR, this message translates to:
  /// **'@algum dia'**
  String get gtdSomedayContext;

  /// No description provided for @transactionsAll.
  ///
  /// In pt_BR, this message translates to:
  /// **'Todas'**
  String get transactionsAll;

  /// No description provided for @transactionsIncome.
  ///
  /// In pt_BR, this message translates to:
  /// **'Receitas'**
  String get transactionsIncome;

  /// No description provided for @transactionsExpenses.
  ///
  /// In pt_BR, this message translates to:
  /// **'Despesas'**
  String get transactionsExpenses;

  /// No description provided for @transactionsNoneOfType.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhuma transação deste tipo.'**
  String get transactionsNoneOfType;

  /// No description provided for @dayYesterday.
  ///
  /// In pt_BR, this message translates to:
  /// **'Ontem'**
  String get dayYesterday;

  /// No description provided for @debtMarkPaid.
  ///
  /// In pt_BR, this message translates to:
  /// **'Pago: {title}'**
  String debtMarkPaid(String title);

  /// No description provided for @debtWhoUntil.
  ///
  /// In pt_BR, this message translates to:
  /// **'{who}, até {date}'**
  String debtWhoUntil(String who, String date);

  /// No description provided for @debtsPaid.
  ///
  /// In pt_BR, this message translates to:
  /// **'Pagas'**
  String get debtsPaid;

  /// No description provided for @amountOf.
  ///
  /// In pt_BR, this message translates to:
  /// **'{part} de {total}'**
  String amountOf(String part, String total);

  /// No description provided for @goalLeft.
  ///
  /// In pt_BR, this message translates to:
  /// **'Falta'**
  String get goalLeft;

  /// No description provided for @budgetSpentIn.
  ///
  /// In pt_BR, this message translates to:
  /// **'Gasto em {month}'**
  String budgetSpentIn(String month);

  /// No description provided for @budgetOfLimits.
  ///
  /// In pt_BR, this message translates to:
  /// **'de {amount} em limites'**
  String budgetOfLimits(String amount);

  /// No description provided for @budgetNoLimit.
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem limite'**
  String get budgetNoLimit;

  /// No description provided for @spendingOther.
  ///
  /// In pt_BR, this message translates to:
  /// **'Outras'**
  String get spendingOther;

  /// No description provided for @newTransaction.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nova transação'**
  String get newTransaction;

  /// No description provided for @newDebt.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nova dívida'**
  String get newDebt;

  /// No description provided for @newRecurring.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nova recorrência'**
  String get newRecurring;

  /// No description provided for @editDebt.
  ///
  /// In pt_BR, this message translates to:
  /// **'Editar dívida'**
  String get editDebt;

  /// No description provided for @editGoal.
  ///
  /// In pt_BR, this message translates to:
  /// **'Editar objetivo'**
  String get editGoal;

  /// No description provided for @editRecurring.
  ///
  /// In pt_BR, this message translates to:
  /// **'Editar recorrência'**
  String get editRecurring;

  /// No description provided for @fieldDate.
  ///
  /// In pt_BR, this message translates to:
  /// **'Data'**
  String get fieldDate;

  /// No description provided for @transactionGoal.
  ///
  /// In pt_BR, this message translates to:
  /// **'Conta para um objetivo'**
  String get transactionGoal;

  /// No description provided for @amountErase.
  ///
  /// In pt_BR, this message translates to:
  /// **'Apagar dígito'**
  String get amountErase;

  /// No description provided for @inDays.
  ///
  /// In pt_BR, this message translates to:
  /// **'Em {count} dias'**
  String inDays(int count);

  /// No description provided for @inMonths.
  ///
  /// In pt_BR, this message translates to:
  /// **'{count} meses'**
  String inMonths(int count);

  /// No description provided for @inOneYear.
  ///
  /// In pt_BR, this message translates to:
  /// **'1 ano'**
  String get inOneYear;

  /// Auto-start notice: header
  ///
  /// In pt_BR, this message translates to:
  /// **'Este aparelho'**
  String get autoStartHeader;

  /// Auto-start notice: title
  ///
  /// In pt_BR, this message translates to:
  /// **'Lembretes com o app fechado'**
  String get autoStartTitle;

  /// Auto-start notice: body
  ///
  /// In pt_BR, this message translates to:
  /// **'Este aparelho bloqueia apps fechados, e os lembretes podem não chegar. Permita o início automático do Agenda.'**
  String get autoStartBody;

  /// Auto-start notice: row
  ///
  /// In pt_BR, this message translates to:
  /// **'Permitir o início automático do Agenda'**
  String get autoStartRow;

  /// Auto-start notice: open
  ///
  /// In pt_BR, this message translates to:
  /// **'Permitir'**
  String get autoStartOpen;

  /// Auto-start notice: later
  ///
  /// In pt_BR, this message translates to:
  /// **'Agora não'**
  String get autoStartLater;

  /// No description provided for @paymentRecord.
  ///
  /// In pt_BR, this message translates to:
  /// **'Registrar pagamento'**
  String get paymentRecord;

  /// No description provided for @paymentRecordReceived.
  ///
  /// In pt_BR, this message translates to:
  /// **'Registrar recebimento'**
  String get paymentRecordReceived;

  /// No description provided for @paymentIPaid.
  ///
  /// In pt_BR, this message translates to:
  /// **'Paguei'**
  String get paymentIPaid;

  /// No description provided for @paymentRecorded.
  ///
  /// In pt_BR, this message translates to:
  /// **'Pagamento registrado'**
  String get paymentRecorded;

  /// No description provided for @paymentRemoved.
  ///
  /// In pt_BR, this message translates to:
  /// **'Pagamento removido'**
  String get paymentRemoved;

  /// No description provided for @paymentHistory.
  ///
  /// In pt_BR, this message translates to:
  /// **'Histórico'**
  String get paymentHistory;

  /// No description provided for @paymentOnTime.
  ///
  /// In pt_BR, this message translates to:
  /// **'No prazo'**
  String get paymentOnTime;

  /// No description provided for @paymentDaysLate.
  ///
  /// In pt_BR, this message translates to:
  /// **'{days, plural, =1{1 dia depois do prazo} other{{days} dias depois do prazo}}'**
  String paymentDaysLate(int days);

  /// No description provided for @paymentAddExpense.
  ///
  /// In pt_BR, this message translates to:
  /// **'Criar também a despesa'**
  String get paymentAddExpense;

  /// No description provided for @paymentAddIncome.
  ///
  /// In pt_BR, this message translates to:
  /// **'Criar também a receita'**
  String get paymentAddIncome;

  /// No description provided for @debtLeft.
  ///
  /// In pt_BR, this message translates to:
  /// **'Falta'**
  String get debtLeft;

  /// No description provided for @debtPaidOf.
  ///
  /// In pt_BR, this message translates to:
  /// **'Pago: {paid} de {total}'**
  String debtPaidOf(String paid, String total);

  /// No description provided for @tasksViewCalendar.
  ///
  /// In pt_BR, this message translates to:
  /// **'Calendário'**
  String get tasksViewCalendar;

  /// No description provided for @calendarDay.
  ///
  /// In pt_BR, this message translates to:
  /// **'Dia'**
  String get calendarDay;

  /// No description provided for @calendarWeek.
  ///
  /// In pt_BR, this message translates to:
  /// **'Semana'**
  String get calendarWeek;

  /// No description provided for @calendarMonth.
  ///
  /// In pt_BR, this message translates to:
  /// **'Mês'**
  String get calendarMonth;

  /// No description provided for @calendarYear.
  ///
  /// In pt_BR, this message translates to:
  /// **'Ano'**
  String get calendarYear;

  /// No description provided for @calendarPrevious.
  ///
  /// In pt_BR, this message translates to:
  /// **'Anterior'**
  String get calendarPrevious;

  /// No description provided for @calendarNext.
  ///
  /// In pt_BR, this message translates to:
  /// **'Próximo'**
  String get calendarNext;

  /// No description provided for @calendarMorning.
  ///
  /// In pt_BR, this message translates to:
  /// **'Manhã'**
  String get calendarMorning;

  /// No description provided for @calendarAfternoon.
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarde'**
  String get calendarAfternoon;

  /// No description provided for @calendarEvening.
  ///
  /// In pt_BR, this message translates to:
  /// **'Noite'**
  String get calendarEvening;

  /// No description provided for @calendarUntimed.
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem hora'**
  String get calendarUntimed;

  /// No description provided for @calendarEarly.
  ///
  /// In pt_BR, this message translates to:
  /// **'Antes das 06:00'**
  String get calendarEarly;

  /// No description provided for @calendarRepeats.
  ///
  /// In pt_BR, this message translates to:
  /// **'Repete'**
  String get calendarRepeats;

  /// No description provided for @calendarAdd.
  ///
  /// In pt_BR, this message translates to:
  /// **'Adicionar tarefa: {when}'**
  String calendarAdd(String when);

  /// No description provided for @calendarCount.
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, =0{Nenhuma tarefa} one{{count} tarefa} other{{count} tarefas}}'**
  String calendarCount(int count);

  /// No description provided for @calendarDone.
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, one{{count} concluída} other{{count} concluídas}}'**
  String calendarDone(int count);

  /// No description provided for @calendarMore.
  ///
  /// In pt_BR, this message translates to:
  /// **'+{count}'**
  String calendarMore(int count);

  /// No description provided for @introEyebrow.
  ///
  /// In pt_BR, this message translates to:
  /// **'Você sabia?'**
  String get introEyebrow;

  /// No description provided for @introTry.
  ///
  /// In pt_BR, this message translates to:
  /// **'Experimentar'**
  String get introTry;

  /// No description provided for @introNever.
  ///
  /// In pt_BR, this message translates to:
  /// **'Não mostrar mais'**
  String get introNever;

  /// No description provided for @introTile.
  ///
  /// In pt_BR, this message translates to:
  /// **'Conhecer as funções'**
  String get introTile;

  /// No description provided for @introTileDesc.
  ///
  /// In pt_BR, this message translates to:
  /// **'Uma função que você ainda não usou, uma vez por semana'**
  String get introTileDesc;

  /// No description provided for @introCalendarTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Veja seu tempo no calendário'**
  String get introCalendarTitle;

  /// No description provided for @introCalendarBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Suas tarefas por hora, por semana, por mês e por ano. Toque em uma hora vazia para criar uma tarefa ali mesmo.'**
  String get introCalendarBody;

  /// No description provided for @introRecurringTaskTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Tarefas que voltam sozinhas'**
  String get introRecurringTaskTitle;

  /// No description provided for @introRecurringTaskBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Crie uma tarefa e escolha com que frequência ela se repete. Ao concluir, a próxima já fica marcada.'**
  String get introRecurringTaskBody;

  /// No description provided for @introPlannerTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Um dia que cabe: 1-3-5'**
  String get introPlannerTitle;

  /// No description provided for @introPlannerBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolha uma tarefa grande, três médias e cinco pequenas. O dia termina com o essencial feito.'**
  String get introPlannerBody;

  /// No description provided for @introBudgetTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Um limite para cada categoria'**
  String get introBudgetTitle;

  /// No description provided for @introBudgetBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Defina quanto quer gastar com comida, transporte ou o que quiser. O AGENDA avisa ao chegar a 80% e a 100%.'**
  String get introBudgetBody;

  /// No description provided for @introMatrixTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'O que fazer primeiro?'**
  String get introMatrixTitle;

  /// No description provided for @introMatrixBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'A matriz separa o urgente do importante. Segure uma tarefa e arraste para o lugar certo.'**
  String get introMatrixBody;

  /// No description provided for @introRecurringPaymentTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'O dinheiro que entra e sai todo mês'**
  String get introRecurringPaymentTitle;

  /// No description provided for @introRecurringPaymentBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Cadastre salário, aluguel e assinaturas uma vez só. O AGENDA pergunta no dia e estima quanto você terá no fim do mês.'**
  String get introRecurringPaymentBody;

  /// No description provided for @introGoalTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Guarde dinheiro com um objetivo'**
  String get introGoalTitle;

  /// No description provided for @introGoalBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Dê ao objetivo um nome, um valor e uma data. Cada contribuição mostra quanto falta.'**
  String get introGoalBody;

  /// No description provided for @introBackupTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Guarde uma cópia de tudo'**
  String get introBackupTitle;

  /// No description provided for @introBackupBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Seus dados ficam só neste aparelho. Exporte um arquivo de vez em quando para não perder tudo junto com o celular.'**
  String get introBackupBody;

  /// No description provided for @introProjectTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Coisas grandes, em passos pequenos'**
  String get introProjectTitle;

  /// No description provided for @introProjectBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Ao criar uma tarefa, escolha o tipo projeto e divida em passos. O progresso é contado sozinho.'**
  String get introProjectBody;

  /// No description provided for @introDebtTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Quem deve a quem'**
  String get introDebtTitle;

  /// No description provided for @introDebtBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Anote o que você deve e o que devem a você. Registre cada pagamento e veja quanto falta.'**
  String get introDebtBody;

  /// No description provided for @introGtdTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'A tarefa certa para onde você está'**
  String get introGtdTitle;

  /// No description provided for @introGtdBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Dê um contexto às tarefas, como @casa ou @trabalho, e veja só o que dá para fazer agora.'**
  String get introGtdBody;

  /// No description provided for @introPinTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Só para os seus olhos'**
  String get introPinTitle;

  /// No description provided for @introPinBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Proteja o app com um PIN ou com sua digital, em Configurações > Segurança.'**
  String get introPinBody;

  /// No description provided for @tourTodayTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Comece por hoje'**
  String get tourTodayTitle;

  /// No description provided for @tourTodayBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'A tela Hoje mostra o que precisa ser feito e quanto dinheiro você tem. Toque em + para criar uma tarefa.'**
  String get tourTodayBody;

  /// No description provided for @tourTasksTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'As mesmas tarefas, do seu jeito'**
  String get tourTasksTitle;

  /// No description provided for @tourTasksBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Lista, matriz, 1-3-5, GTD ou calendário. Comece pela lista e experimente as outras quando quiser.'**
  String get tourTasksBody;

  /// No description provided for @tourFinanceTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Seu dinheiro em um só lugar'**
  String get tourFinanceTitle;

  /// No description provided for @tourFinanceBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'Registre receitas e despesas e acompanhe orçamentos, objetivos, dívidas e contas. Tudo fica neste aparelho.'**
  String get tourFinanceBody;

  /// No description provided for @tourRemindersTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Um aviso na hora certa'**
  String get tourRemindersTitle;

  /// No description provided for @tourRemindersBody.
  ///
  /// In pt_BR, this message translates to:
  /// **'O AGENDA lembra você das tarefas e das contas mesmo fechado. Para isso, precisa da sua permissão.'**
  String get tourRemindersBody;

  /// No description provided for @tourNext.
  ///
  /// In pt_BR, this message translates to:
  /// **'Avançar'**
  String get tourNext;

  /// No description provided for @tourSkip.
  ///
  /// In pt_BR, this message translates to:
  /// **'Pular'**
  String get tourSkip;

  /// No description provided for @tourAllow.
  ///
  /// In pt_BR, this message translates to:
  /// **'Permitir notificações'**
  String get tourAllow;

  /// No description provided for @tourStep.
  ///
  /// In pt_BR, this message translates to:
  /// **'Passo {step} de {total}'**
  String tourStep(int step, int total);

  /// No description provided for @currencyWritten.
  ///
  /// In pt_BR, this message translates to:
  /// **'Escrita'**
  String get currencyWritten;

  /// No description provided for @currencyPosition.
  ///
  /// In pt_BR, this message translates to:
  /// **'Posição'**
  String get currencyPosition;

  /// No description provided for @paymentIReceived.
  ///
  /// In pt_BR, this message translates to:
  /// **'Recebi'**
  String get paymentIReceived;

  /// No description provided for @dueOtherAmount.
  ///
  /// In pt_BR, this message translates to:
  /// **'Outro valor'**
  String get dueOtherAmount;

  /// No description provided for @dueNotYet.
  ///
  /// In pt_BR, this message translates to:
  /// **'Ainda não'**
  String get dueNotYet;

  /// No description provided for @dueIncomeToday.
  ///
  /// In pt_BR, this message translates to:
  /// **'A receber hoje'**
  String get dueIncomeToday;

  /// No description provided for @dueBillToday.
  ///
  /// In pt_BR, this message translates to:
  /// **'Vence hoje'**
  String get dueBillToday;

  /// No description provided for @dueAskTomorrow.
  ///
  /// In pt_BR, this message translates to:
  /// **'O AGENDA pergunta de novo amanhã'**
  String get dueAskTomorrow;

  /// No description provided for @restHeading.
  ///
  /// In pt_BR, this message translates to:
  /// **'E o resto?'**
  String get restHeading;

  /// No description provided for @restPending.
  ///
  /// In pt_BR, this message translates to:
  /// **'Pendente'**
  String get restPending;

  /// No description provided for @restForgiven.
  ///
  /// In pt_BR, this message translates to:
  /// **'Perdoado'**
  String get restForgiven;

  /// No description provided for @nextIncome.
  ///
  /// In pt_BR, this message translates to:
  /// **'Próximo recebimento'**
  String get nextIncome;

  /// No description provided for @estimateIncoming.
  ///
  /// In pt_BR, this message translates to:
  /// **'A receber'**
  String get estimateIncoming;

  /// No description provided for @estimateOutgoing.
  ///
  /// In pt_BR, this message translates to:
  /// **'A pagar'**
  String get estimateOutgoing;

  /// No description provided for @estimateMonthEnd.
  ///
  /// In pt_BR, this message translates to:
  /// **'Fim do mês'**
  String get estimateMonthEnd;

  /// No description provided for @notifIncomeDueTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Dinheiro a receber amanhã'**
  String get notifIncomeDueTitle;

  /// No description provided for @notifPaymentAskTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Você já pagou?'**
  String get notifPaymentAskTitle;

  /// No description provided for @notifIncomeAskTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Você já recebeu?'**
  String get notifIncomeAskTitle;

  /// No description provided for @dueAskAgainAt.
  ///
  /// In pt_BR, this message translates to:
  /// **'O AGENDA pergunta de novo às {time}'**
  String dueAskAgainAt(String time);

  /// No description provided for @restLeft.
  ///
  /// In pt_BR, this message translates to:
  /// **'Faltam {amount}'**
  String restLeft(String amount);

  /// No description provided for @restForgivenAmount.
  ///
  /// In pt_BR, this message translates to:
  /// **'{amount} perdoados'**
  String restForgivenAmount(String amount);

  /// No description provided for @changeUp.
  ///
  /// In pt_BR, this message translates to:
  /// **'{amount} a mais que na última vez'**
  String changeUp(String amount);

  /// No description provided for @changeDown.
  ///
  /// In pt_BR, this message translates to:
  /// **'{amount} a menos que na última vez'**
  String changeDown(String amount);

  /// No description provided for @paymentDaysEarly.
  ///
  /// In pt_BR, this message translates to:
  /// **'{days, plural, =1{1 dia antes do prazo} other{{days} dias antes do prazo}}'**
  String paymentDaysEarly(int days);

  /// No description provided for @formLinks.
  ///
  /// In pt_BR, this message translates to:
  /// **'Faz parte de'**
  String get formLinks;

  /// No description provided for @projectNone.
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem projeto'**
  String get projectNone;

  /// No description provided for @projectPick.
  ///
  /// In pt_BR, this message translates to:
  /// **'Escolher projeto'**
  String get projectPick;

  /// No description provided for @linkGoalOrDebt.
  ///
  /// In pt_BR, this message translates to:
  /// **'Objetivo ou dívida'**
  String get linkGoalOrDebt;

  /// No description provided for @guidesTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Guias'**
  String get guidesTitle;

  /// No description provided for @guidesDesc.
  ///
  /// In pt_BR, this message translates to:
  /// **'Passo a passo, no navegador'**
  String get guidesDesc;

  /// No description provided for @guidesFailed.
  ///
  /// In pt_BR, this message translates to:
  /// **'Não foi possível abrir o navegador'**
  String get guidesFailed;

  /// No description provided for @recurringIncomeMonthly.
  ///
  /// In pt_BR, this message translates to:
  /// **'Receitas (MRR)'**
  String get recurringIncomeMonthly;

  /// No description provided for @recurringExpenseMonthly.
  ///
  /// In pt_BR, this message translates to:
  /// **'Despesas'**
  String get recurringExpenseMonthly;

  /// No description provided for @recurringMonthlyNet.
  ///
  /// In pt_BR, this message translates to:
  /// **'Lucro líquido por mês'**
  String get recurringMonthlyNet;

  /// No description provided for @recurringIncomes.
  ///
  /// In pt_BR, this message translates to:
  /// **'Receitas'**
  String get recurringIncomes;

  /// No description provided for @recurringExpenses.
  ///
  /// In pt_BR, this message translates to:
  /// **'Despesas'**
  String get recurringExpenses;

  /// No description provided for @goalsSaved.
  ///
  /// In pt_BR, this message translates to:
  /// **'Guardado'**
  String get goalsSaved;

  /// No description provided for @goalsReached.
  ///
  /// In pt_BR, this message translates to:
  /// **'Alcançados'**
  String get goalsReached;

  /// No description provided for @goalsMonthlyPace.
  ///
  /// In pt_BR, this message translates to:
  /// **'Por mês'**
  String get goalsMonthlyPace;

  /// No description provided for @goalDaysLeft.
  ///
  /// In pt_BR, this message translates to:
  /// **'{count, plural, =0{Último dia} one{Falta 1 dia} other{Faltam {count} dias}}'**
  String goalDaysLeft(int count);

  /// No description provided for @goalPlanTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Como chegar lá'**
  String get goalPlanTitle;

  /// No description provided for @goalPlanNone.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhuma receita antes do prazo.'**
  String get goalPlanNone;

  /// No description provided for @goalPlanCovered.
  ///
  /// In pt_BR, this message translates to:
  /// **'As suas receitas cobrem.'**
  String get goalPlanCovered;

  /// No description provided for @goalPlanGap.
  ///
  /// In pt_BR, this message translates to:
  /// **'Falta {amount}'**
  String goalPlanGap(String amount);

  /// No description provided for @goalPlanGapDaily.
  ///
  /// In pt_BR, this message translates to:
  /// **'Falta {amount} · {daily} por dia'**
  String goalPlanGapDaily(String amount, String daily);

  /// No description provided for @amountPerDay.
  ///
  /// In pt_BR, this message translates to:
  /// **'{amount} por dia'**
  String amountPerDay(String amount);

  /// No description provided for @wallet.
  ///
  /// In pt_BR, this message translates to:
  /// **'Carteira'**
  String get wallet;

  /// No description provided for @wallets.
  ///
  /// In pt_BR, this message translates to:
  /// **'Carteiras'**
  String get wallets;

  /// No description provided for @walletDefault.
  ///
  /// In pt_BR, this message translates to:
  /// **'Carteira'**
  String get walletDefault;

  /// No description provided for @walletNew.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nova carteira'**
  String get walletNew;

  /// No description provided for @walletEdit.
  ///
  /// In pt_BR, this message translates to:
  /// **'Editar carteira'**
  String get walletEdit;

  /// No description provided for @walletSave.
  ///
  /// In pt_BR, this message translates to:
  /// **'Salvar'**
  String get walletSave;

  /// No description provided for @walletDelete.
  ///
  /// In pt_BR, this message translates to:
  /// **'Excluir carteira'**
  String get walletDelete;

  /// No description provided for @walletName.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nome'**
  String get walletName;

  /// No description provided for @walletHint.
  ///
  /// In pt_BR, this message translates to:
  /// **'M-Pesa, e-Mola, banco…'**
  String get walletHint;

  /// No description provided for @walletNameRequired.
  ///
  /// In pt_BR, this message translates to:
  /// **'Informe um nome.'**
  String get walletNameRequired;

  /// No description provided for @moveMoney.
  ///
  /// In pt_BR, this message translates to:
  /// **'Mover dinheiro'**
  String get moveMoney;

  /// No description provided for @moveAction.
  ///
  /// In pt_BR, this message translates to:
  /// **'Mover'**
  String get moveAction;

  /// No description provided for @moveFrom.
  ///
  /// In pt_BR, this message translates to:
  /// **'De'**
  String get moveFrom;

  /// No description provided for @moveTo.
  ///
  /// In pt_BR, this message translates to:
  /// **'Para'**
  String get moveTo;

  /// No description provided for @moveGoal.
  ///
  /// In pt_BR, this message translates to:
  /// **'Objetivo'**
  String get moveGoal;

  /// No description provided for @moveBill.
  ///
  /// In pt_BR, this message translates to:
  /// **'Conta'**
  String get moveBill;

  /// No description provided for @moveDone.
  ///
  /// In pt_BR, this message translates to:
  /// **'Dinheiro movido'**
  String get moveDone;

  /// No description provided for @moveNowhere.
  ///
  /// In pt_BR, this message translates to:
  /// **'Crie antes um objetivo, uma conta ou outra carteira.'**
  String get moveNowhere;

  /// No description provided for @outsideBalance.
  ///
  /// In pt_BR, this message translates to:
  /// **'Fora do saldo'**
  String get outsideBalance;

  /// No description provided for @savedToGoal.
  ///
  /// In pt_BR, this message translates to:
  /// **'Objetivo'**
  String get savedToGoal;

  /// No description provided for @walletTransfer.
  ///
  /// In pt_BR, this message translates to:
  /// **'Transferir'**
  String get walletTransfer;

  /// No description provided for @walletsTotal.
  ///
  /// In pt_BR, this message translates to:
  /// **'Saldo em todas as carteiras'**
  String get walletsTotal;

  /// No description provided for @transferFee.
  ///
  /// In pt_BR, this message translates to:
  /// **'Taxa de transferência'**
  String get transferFee;

  /// No description provided for @transferFeeFrom.
  ///
  /// In pt_BR, this message translates to:
  /// **'Descontar a taxa de'**
  String get transferFeeFrom;

  /// No description provided for @transferFeeTooHigh.
  ///
  /// In pt_BR, this message translates to:
  /// **'A taxa é maior que o valor.'**
  String get transferFeeTooHigh;

  /// No description provided for @transferSummary.
  ///
  /// In pt_BR, this message translates to:
  /// **'Sai de {from}: {out}\nChega a {to}: {arrives}'**
  String transferSummary(String from, String out, String to, String arrives);

  /// No description provided for @walletDeposit.
  ///
  /// In pt_BR, this message translates to:
  /// **'Depositar'**
  String get walletDeposit;

  /// No description provided for @walletWithdraw.
  ///
  /// In pt_BR, this message translates to:
  /// **'Levantar'**
  String get walletWithdraw;

  /// No description provided for @walletDeposited.
  ///
  /// In pt_BR, this message translates to:
  /// **'Depósito registrado'**
  String get walletDeposited;

  /// No description provided for @walletWithdrawn.
  ///
  /// In pt_BR, this message translates to:
  /// **'Levantamento registrado'**
  String get walletWithdrawn;

  /// No description provided for @noteOptional.
  ///
  /// In pt_BR, this message translates to:
  /// **'Descrição (opcional)'**
  String get noteOptional;

  /// No description provided for @budgetLeftOf.
  ///
  /// In pt_BR, this message translates to:
  /// **'Orçamento: restam {left} de {limit}'**
  String budgetLeftOf(String left, String limit);

  /// No description provided for @budgetOver.
  ///
  /// In pt_BR, this message translates to:
  /// **'Orçamento: {over} acima do limite'**
  String budgetOver(String over);

  /// No description provided for @goalKeepsMoney.
  ///
  /// In pt_BR, this message translates to:
  /// **'Fica guardado no objetivo e sai do saldo.'**
  String get goalKeepsMoney;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
