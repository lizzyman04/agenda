import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/transaction_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Regression suite: the card shows the note once.
///
/// Before the fix, `TransactionCard` put `transaction.note ?? categoryName`
/// in the `ListTile` title AND repeated the same note in a `Chip` below the
/// subtitle, so a transaction with a note rendered that note twice on one
/// card. The subtitle additionally repeated the category as
/// `'$categoryName · $formattedDate'`, which is what put `#10` on screen
/// twice.

Transaction _transaction({String? note}) => Transaction(
      id: 7,
      type: TransactionType.expense,
      amountCents: 120000,
      categoryId: 10,
      date: DateTime(2026, 8, 10),
      note: note,
      createdAt: DateTime(2026, 8, 10),
      updatedAt: DateTime(2026, 8, 10),
    );

Widget _app({required Transaction transaction, required String categoryName}) {
  return MaterialApp(
    locale: const Locale('pt', 'BR'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: TransactionCard(
        transaction: transaction,
        categoryName: categoryName,
        locale: const Locale('pt', 'BR'),
        onDelete: () {},
        onTap: () {},
      ),
    ),
  );
}

void main() {
  group('TransactionCard', () {
    testWidgets('renders the category name as the title', (tester) async {
      await tester.pumpWidget(
        _app(
          transaction: _transaction(),
          categoryName: 'Alimentação',
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Alimentação'), findsOneWidget);
    });

    testWidgets('shows the note and the category, once each', (tester) async {
      await tester.pumpWidget(
        _app(
          transaction: _transaction(note: 'Mercado semana'),
          categoryName: 'Alimentação',
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Mercado semana'),
        findsOneWidget,
      );
      expect(
        find.text('Alimentação'),
        findsOneWidget,
      );
    });

    testWidgets('a blank note leaves the category as the title', (tester) async {
      await tester.pumpWidget(
        _app(
          transaction: _transaction(note: '   '),
          categoryName: 'Alimentação',
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Alimentação'), findsOneWidget);
    });
  });
}
