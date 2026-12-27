import 'package:agenda/data/database/isar_service.dart';
import 'package:agenda/data/finance/budget/budget_dao.dart';
import 'package:agenda/data/finance/budget/budget_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/isar_test_harness.dart';

class MockIsarService extends Mock implements IsarService {}

BudgetModel _budget(int categoryId, int month) =>
    BudgetModel()
      ..categoryId = categoryId
      ..month = month
      ..year = 2026
      ..limitCents = 1000
      ..createdAt = DateTime(2026, 3)
      ..updatedAt = DateTime(2026, 3);

void main() {
  late IsarTestHarness harness;
  late BudgetDao dao;

  setUp(() async {
    harness = IsarTestHarness();
    final isar = await harness.open([BudgetModelSchema]);
    final service = MockIsarService();
    when(() => service.db).thenReturn(isar);
    dao = BudgetDao(service);
  });

  tearDown(() => harness.close());

  test('deleteWhere removes only that category and month', () async {
    await dao.save(_budget(1, 3));
    await dao.save(_budget(1, 4));
    await dao.save(_budget(2, 3));

    await dao.deleteWhere(1, 3, 2026);

    expect(await dao.findByCategoryMonthYear(1, 3, 2026), isNull);
    expect(await dao.findByMonth(4, 2026), hasLength(1));
    expect(
      (await dao.findByMonth(3, 2026)).map((b) => b.categoryId),
      [2],
    );
  });

  test('a removed limit can be set again', () async {
    await dao.save(_budget(1, 3));
    await dao.deleteWhere(1, 3, 2026);
    await dao.deleteWhere(1, 3, 2026); // nothing left: no error
    await dao.save(_budget(1, 3));

    expect(await dao.findByMonth(3, 2026), hasLength(1));
  });
}
