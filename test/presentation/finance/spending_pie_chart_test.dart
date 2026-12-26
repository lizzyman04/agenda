import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/dashboard/spending_pie_chart.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final categories = <TransactionCategory>[
    TransactionCategory(
      id: 1,
      namePtBr: 'Alimentação',
      nameEn: 'Food',
      type: TransactionType.expense,
      isDefault: true,
      createdAt: DateTime(2026, 5),
    ),
  ];

  Widget buildSubject({
    required Map<int, int> categorySpend,
    String emptyChartMessage = 'Sem gastos',
    Locale locale = const Locale('pt', 'BR'),
  }) {
    return MaterialApp(
      home: Scaffold(
        body: SpendingPieChart(
          categorySpend: categorySpend,
          categories: categories,
          locale: locale,
          emptyChartMessage: emptyChartMessage,
        ),
      ),
    );
  }

  testWidgets('empty categorySpend renders empty message, no PieChart',
      (tester) async {
    await tester.pumpWidget(
      buildSubject(categorySpend: const {}, emptyChartMessage: 'Sem gastos'),
    );

    expect(find.byType(PieChart), findsNothing);
    expect(find.text('Sem gastos'), findsOneWidget);
  });

  testWidgets('one category renders a PieChart with one section value=100.0',
      (tester) async {
    await tester.pumpWidget(buildSubject(categorySpend: const {1: 10000}));

    expect(find.byType(PieChart), findsOneWidget);

    final pieChart = tester.widget<PieChart>(find.byType(PieChart));
    final sections = pieChart.data.sections;
    expect(sections.length, 1);
    expect(sections.first.value, 100.0);
  });

  testWidgets('legend below chart shows category name text', (tester) async {
    await tester.pumpWidget(buildSubject(categorySpend: const {1: 10000}));

    expect(find.textContaining('Alimentação'), findsOneWidget);
  });

  testWidgets('the legend follows the language', (tester) async {
    await tester.pumpWidget(
      buildSubject(
        categorySpend: const {1: 10000},
        locale: const Locale('en'),
      ),
    );

    expect(find.textContaining('Food'), findsOneWidget);
    expect(find.textContaining('Alimentação'), findsNothing);
  });

  testWidgets('no colour repeats; the smallest categories are added up', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: SingleChildScrollView(
            child: SpendingPieChart(
              categorySpend: {for (var i = 1; i <= 17; i++) i * 8: i * 100},
              categories: categories,
              locale: const Locale('en'),
              emptyChartMessage: '',
            ),
          ),
        ),
      ),
    );
    final chart = tester.widget<PieChart>(find.byType(PieChart));
    final sections = chart.data.sections;
    expect(sections.map((s) => s.color).toSet(), hasLength(8));
    // Every cent is still there: 1 + 2 + … + 17.
    expect(sections.fold<double>(0, (sum, s) => sum + s.value), 153);
    expect(find.textContaining('Other'), findsOneWidget);
  });
}
