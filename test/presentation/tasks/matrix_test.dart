import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/screens/eisenhower_screen.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_drop_area.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_full.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/app_fonts.dart';

class _Tasks extends MockCubit<TaskListState> implements TaskListCubit {}

Item _item(int id, String title, EisenhowerQuadrant q) => Item(
  id: id,
  type: ItemType.task,
  title: title,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
).inQuadrant(q);

void main() {
  late _Tasks tasks;
  late List<Item> items;

  setUpAll(() async {
    registerFallbackValue(_item(0, '', EisenhowerQuadrant.doNow));
    await loadAppFonts();
  });

  setUp(() {
    tasks = _Tasks();
    items = [
      _item(1, 'Fechar proposta', EisenhowerQuadrant.doNow),
      for (var i = 2; i <= 6; i++)
        _item(i, 'Planear $i', EisenhowerQuadrant.schedule),
      _item(7, 'Responder emails', EisenhowerQuadrant.delegate),
    ];
    when(() => tasks.state).thenAnswer((_) => TaskListLoaded(items: items));
    when(() => tasks.completeItem(any())).thenAnswer((_) async {});
    when(() => tasks.updateItem(any())).thenAnswer((call) async {
      final saved = call.positionalArguments.single as Item;
      items = [for (final i in items) i.id == saved.id ? saved : i];
      return true;
    });
  });

  Future<AppLocalizations> pump(
    WidgetTester tester, {
    Size size = const Size(375, 900),
    double text = 1,
    Locale locale = const Locale('pt', 'BR'),
    ThemeData? theme,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      BlocProvider<TaskListCubit>.value(
        value: tasks,
        child: MaterialApp(
          theme: theme ?? AgendaTheme.light,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder:
              (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(text)),
                child: child!,
              ),
          home: const EisenhowerScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(tester.element(find.byType(EisenhowerScreen)));
  }

  Finder area(EisenhowerQuadrant q) => find.byWidgetPredicate(
    (w) => w is QuadrantDropArea && w.quadrant == q,
  );

  Item lastSaved() =>
      verify(() => tasks.updateItem(captureAny())).captured.last as Item;

  Future<void> drag(WidgetTester tester, String title, Finder to) async {
    final gesture = await tester.startGesture(
      tester.getCenter(find.text(title)),
    );
    await tester.pump(const Duration(milliseconds: 400));
    await gesture.moveTo(tester.getCenter(to));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('shows both axes, a count per quadrant and three tasks', (
    tester,
  ) async {
    final l10n = await pump(tester);

    for (final axis in [
      l10n.matrixUrgent,
      l10n.matrixNotUrgent,
      l10n.matrixImportant,
      l10n.matrixNotImportant,
    ]) {
      expect(find.text(axis), findsOneWidget);
    }
    expect(
      find.bySemanticsLabel(
        l10n.matrixOpenQuadrant(l10n.eisenhowerSchedule, 5),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('Planear'), findsNWidgets(3));
    expect(find.text(l10n.matrixMore(2)), findsOneWidget);
    expect(find.text(l10n.matrixEliminateEmpty), findsOneWidget);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('hold and drag moves a task, and undo puts it back', (
    tester,
  ) async {
    final l10n = await pump(tester);
    await drag(
      tester,
      'Fechar proposta',
      area(EisenhowerQuadrant.eliminate),
    );
    expect(lastSaved().eisenhowerQuadrant, EisenhowerQuadrant.eliminate);
    expect(
      find.text(l10n.matrixMoved(l10n.eisenhowerEliminate)),
      findsOneWidget,
    );

    items = [
      for (final i in items) i.id == 1 ? i.copyWith(title: 'Editada') : i,
    ];
    await tester.tap(find.text(l10n.undo));
    await tester.pump();
    final back = lastSaved();
    expect(back.eisenhowerQuadrant, EisenhowerQuadrant.doNow);
    expect(back.title, 'Editada', reason: 'an edit made meanwhile is kept');
  });

  testWidgets('undo leaves a task completed meanwhile alone', (tester) async {
    final l10n = await pump(tester);
    await drag(tester, 'Fechar proposta', area(EisenhowerQuadrant.schedule));
    clearInteractions(tasks);
    items = [for (final i in items) if (i.id != 1) i];

    await tester.tap(find.text(l10n.undo));
    await tester.pump();
    verifyNever(() => tasks.updateItem(any()));
  });

  testWidgets('dropping on its own quadrant changes nothing', (tester) async {
    await pump(tester);
    await drag(tester, 'Fechar proposta', area(EisenhowerQuadrant.doNow));
    verifyNever(() => tasks.updateItem(any()));
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('a move that could not be saved offers no undo', (tester) async {
    when(() => tasks.updateItem(any())).thenAnswer((_) async => false);
    await pump(tester);
    await drag(tester, 'Fechar proposta', area(EisenhowerQuadrant.schedule));
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('a quadrant opens at full width and moves with the button', (
    tester,
  ) async {
    final l10n = await pump(tester);
    await tester.tap(find.text(l10n.eisenhowerSchedule));
    await tester.pumpAndSettle();
    expect(find.byType(QuadrantFull), findsOneWidget);
    expect(find.byType(QuadrantMini), findsNWidgets(3));
    expect(find.textContaining('Planear'), findsNWidgets(5));
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));

    await tester.tap(find.byTooltip(l10n.matrixMoveTask('Planear 4')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, l10n.eisenhowerDoNow));
    await tester.pumpAndSettle();
    final saved = lastSaved();
    expect(saved.id, 4);
    expect(saved.eisenhowerQuadrant, EisenhowerQuadrant.doNow);

    await tester.tap(find.byTooltip(l10n.matrixShowAll));
    await tester.pumpAndSettle();
    expect(find.byType(QuadrantFull), findsNothing);
  });

  testWidgets('the check completes a task', (tester) async {
    final l10n = await pump(tester);
    await tester.tap(
      find.bySemanticsLabel(l10n.todayComplete('Fechar proposta')),
    );
    verify(() => tasks.completeItem(any())).called(1);
  });

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('320 px and 200% text do not overflow: $name $locale', (
        tester,
      ) async {
        final l10n = await pump(
          tester,
          size: const Size(320, 568),
          text: 2,
          locale: locale,
          theme: theme,
        );
        expect(find.text(l10n.matrixDoNowMeaning), findsOneWidget);
        await tester.tap(find.text(l10n.eisenhowerDoNow));
        await tester.pumpAndSettle();
        await tester.tap(
          find.byTooltip(l10n.matrixMoveTask('Fechar proposta')),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
