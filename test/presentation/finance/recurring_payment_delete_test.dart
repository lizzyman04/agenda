import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment_repository.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/screens/recurring_payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

/// Keeps payments in memory, deleted ones included, like the database does.
class _Repository implements RecurringPaymentRepository {
  _Repository(List<RecurringPayment> payments)
    : rows = {for (final p in payments) p.id: p};

  final Map<int, RecurringPayment> rows;

  @override
  Future<Result<List<RecurringPayment>>> getPayments() async =>
      Success(rows.values.where((p) => p.deletedAt == null).toList());

  @override
  Future<Result<RecurringPayment>> getPayment(int id) async =>
      Success(rows[id]!);

  @override
  Future<Result<RecurringPayment>> updatePayment(RecurringPayment p) async =>
      Success(rows[p.id] = p);

  @override
  Future<Result<RecurringPayment>> softDelete(int id) async => Success(
    rows[id] = rows[id]!.copyWith(deletedAt: DateTime(2027)),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

RecurringPayment _payment(int id, String title) => RecurringPayment(
  id: id,
  title: title,
  amountCents: 45000,
  categoryId: 1,
  cycle: RecurringCycle.monthly,
  nextDueDate: DateTime(2027, 1, 10),
  isActive: true,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

void main() {
  Future<_Repository> pump(WidgetTester tester, Locale locale) async {
    final repository = _Repository([_payment(1, 'Luz'), _payment(2, 'Net')]);
    final cubit = RecurringPaymentCubit(repository);
    addTearDown(cubit.close);
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BlocProvider<RecurringPaymentCubit>.value(
          value: cubit,
          child: const Scaffold(body: RecurringPaymentScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return repository;
  }

  Future<void> swipe(WidgetTester tester, int id) async {
    await tester.drag(find.byKey(Key('recurring-$id')), const Offset(-600, 0));
    await tester.pumpAndSettle();
  }

  testWidgets('a swipe deletes and Desfazer brings it back', (tester) async {
    final repository = await pump(tester, const Locale('pt', 'BR'));
    expect(find.text('Mensal · Próximo: 10 de jan. de 2027'), findsNWidgets(2));
    await swipe(tester, 1);
    expect(find.text('Luz'), findsNothing);
    expect(repository.rows[1]!.deletedAt, isNotNull);

    await tester.tap(find.text('Desfazer'));
    await tester.pumpAndSettle();
    expect(find.text('Luz'), findsOneWidget);
    expect(repository.rows[1]!.deletedAt, isNull);
  });

  testWidgets('Undo belongs to the last delete', (tester) async {
    final repository = await pump(tester, const Locale('en'));
    expect(find.text('Monthly · Next: Jan 10, 2027'), findsNWidgets(2));
    await swipe(tester, 1);
    await swipe(tester, 2);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(repository.rows[1]!.deletedAt, isNotNull);
    expect(repository.rows[2]!.deletedAt, isNull);
  });
}
