import 'dart:io';

import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/budget/budget_progress_bar.dart';
import 'package:agenda/presentation/finance/widgets/dashboard/dashboard_summary_card.dart';
import 'package:agenda/presentation/finance/widgets/dashboard/spending_bar_chart.dart';
import 'package:agenda/presentation/finance/widgets/dashboard/spending_pie_chart.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _pt = Locale('pt', 'BR');
final _food = TransactionCategory(
  id: 1,
  namePtBr: 'Comida',
  type: TransactionType.expense,
  isDefault: true,
  createdAt: DateTime(2026),
);

class _Host extends StatefulWidget {
  const _Host();

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  bool _hidden = false;

  @override
  Widget build(BuildContext context) => MaterialApp(
    locale: _pt,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder:
        (context, child) => AmountVisibility(
          currencySymbol: 'MT',
          hidden: _hidden,
          onToggle: () => setState(() => _hidden = !_hidden),
          child: child!,
        ),
    home: Scaffold(
      body: ListView(
        children: [
          const HideAmountsButton(),
          DashboardSummaryCard(
            onTap: () {},
            balanceCents: 4825050,
            netWorthCents: 6000000,
            estimate: const (incomingCents: 400000, outgoingCents: 135000),
            locale: _pt,
          ),
          BudgetProgressBar(
            onTap: () {},
            categoryName: 'Comida',
            spentCents: 123400,
            limitCents: 567800,
            locale: _pt,
          ),
          SpendingPieChart(
            categorySpend: const {1: 98700},
            categories: [_food],
            locale: _pt,
            emptyChartMessage: '',
          ),
          SpendingBarChart(
            categorySpend: const {1: 98700},
            categories: [_food],
            locale: _pt,
            emptyChartMessage: '',
          ),
        ],
      ),
    ),
  );
}

Iterable<String> _texts(WidgetTester tester) => tester
    .widgetList<RichText>(find.byType(RichText))
    .map((t) => t.text.toPlainText());

String _tooltip(WidgetTester tester) {
  final data = tester.widget<BarChart>(find.byType(BarChart)).data;
  final group = data.barGroups.first;
  return data.barTouchData.touchTooltipData
      .getTooltipItem(group, 0, group.barRods.first, 0)!
      .text;
}

void main() {
  testWidgets('the eye hides every amount, charts included, and back', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const _Host());
    await tester.pumpAndSettle();
    final l10n = AppLocalizations.of(tester.element(find.byType(Scaffold)));
    const amounts = [
      '48.250,50',
      '60.000,00',
      '4.000,00',
      '1.350,00',
      '62.650,00',
      '1.234,00',
      '5.678,00',
      '987,00',
    ];
    for (final a in amounts) {
      expect(_texts(tester).any((t) => t.contains(a)), isTrue, reason: a);
    }
    expect(_tooltip(tester), contains('987,00'));

    await tester.tap(find.byTooltip(l10n.hideAmounts));
    await tester.pumpAndSettle();
    for (final a in amounts) {
      expect(_texts(tester).any((t) => t.contains(a)), isFalse, reason: a);
    }
    expect(_tooltip(tester), 'MT •••••');

    await tester.tap(find.byTooltip(l10n.showAmounts));
    await tester.pumpAndSettle();
    expect(_texts(tester).any((t) => t.contains('48.250,50')), isTrue);
  });

  test('no screen prints an amount past the setting', () {
    final offenders = [
      for (final f in Directory('lib/presentation').listSync(recursive: true))
        if (f is File &&
            f.path.endsWith('.dart') &&
            !f.path.endsWith('amount_visibility.dart') &&
            f.readAsStringSync().contains('formatAmount('))
          f.path,
    ];
    expect(offenders, isEmpty);
  });
}
