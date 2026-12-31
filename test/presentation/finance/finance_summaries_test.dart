import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/goals/widgets/goals_summary.dart';
import 'package:agenda/presentation/finance/widgets/recurring/recurring_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _day = DateTime(2026);

RecurringPayment _entry(int id, int cents, {required bool income}) =>
    RecurringPayment(
      id: id,
      title: 'x',
      amountCents: cents,
      isIncome: income,
      categoryId: 1,
      cycle: RecurringCycle.monthly,
      nextDueDate: DateTime(2027, 1, 12),
      isActive: true,
      createdAt: _day,
      updatedAt: _day,
    );

SavingsGoal _goal(int id, int target) => SavingsGoal(
  id: id,
  title: 'g$id',
  targetAmountCents: target,
  contributions: const [],
  isCompleted: false,
  createdAt: _day,
  updatedAt: _day,
);

void main() {
  Future<void> pump(WidgetTester tester, Widget child, double scale) =>
      tester.pumpWidget(
        MaterialApp(
          locale: const Locale('pt', 'BR'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder:
                (context) => MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.linear(scale)),
                  child: Scaffold(
                    body: SizedBox(
                      width: 320,
                      child: SingleChildScrollView(child: child),
                    ),
                  ),
                ),
          ),
        ),
      );

  for (final scale in [1.0, 2.0]) {
    testWidgets('monthly income, expenses and the rest at $scale', (t) async {
      await pump(
        t,
        RecurringSummary(
          payments: [
            _entry(1, 200000, income: true),
            _entry(2, 200000, income: true),
            _entry(3, 135000, income: false),
          ],
        ),
        scale,
      );
      expect(find.text('Receita recorrente mensal (MRR)'), findsOneWidget);
      expect(find.textContaining('4.000,00'), findsOneWidget);
      expect(find.textContaining('1.350,00'), findsOneWidget);
      expect(find.textContaining('2.650,00'), findsOneWidget);
      expect(t.takeException(), isNull);
    });

    testWidgets('all goals together at $scale', (t) async {
      await pump(
        t,
        GoalsSummary(
          goals: [_goal(1, 100000), _goal(2, 300000)],
          taggedCents: const {1: 100000, 2: 40000},
        ),
        scale,
      );
      expect(find.textContaining('1.400,00'), findsOneWidget);
      expect(find.textContaining('2.600,00'), findsOneWidget);
      expect(find.text('35%'), findsOneWidget);
      expect(find.text('1 de 2'), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  }
}
