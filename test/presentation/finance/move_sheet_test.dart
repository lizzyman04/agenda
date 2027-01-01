import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/screens/wallet_list_screen.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_answer.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_wallets.dart';

const _targets = {
  MoveKind.goal: [(id: 7, title: 'Viagem', amountCents: null)],
  MoveKind.bill: [(id: 3, title: 'Internet', amountCents: 250000)],
  MoveKind.wallet: [
    (id: 1, title: 'Carteira', amountCents: null),
    (id: 2, title: 'M-Pesa', amountCents: null),
  ],
};

void main() {
  late MoveAnswer? answer;

  Future<void> open(
    WidgetTester tester, [
    Map<MoveKind, List<MoveTarget>> targets = _targets,
  ]) async {
    answer = null;
    tester.view
      ..physicalSize = const Size(400, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      walletsProviderApp(
        Builder(
          builder:
              (context) => TextButton(
                onPressed:
                    () async =>
                        answer = await showModalBottomSheet<MoveAnswer>(
                          context: context,
                          isScrollControlled: true,
                          builder:
                              (_) => MoveSheet(fromId: 2, targets: targets),
                        ),
                child: const Text('open'),
              ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(FilledButton, 'Mover'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('a goal comes first and needs an amount', (tester) async {
    await open(tester);
    await submit(tester);
    expect(answer, isNull);
    await tester.enterText(find.byType(TextField).first, '500');
    await submit(tester);
    expect(answer, (
      fromId: 2,
      amountCents: 50000,
      kind: MoveKind.goal,
      toId: 7,
      fee: null,
    ));
  });

  testWidgets('a bill offers what is left to pay', (tester) async {
    await open(tester);
    await tester.tap(find.text('Conta'));
    await tester.pump();
    await submit(tester);
    expect(answer, (
      fromId: 2,
      amountCents: 250000,
      kind: MoveKind.bill,
      toId: 3,
      fee: null,
    ));
  });

  testWidgets('between two wallets only the amount is asked', (tester) async {
    await open(tester, {MoveKind.wallet: _targets[MoveKind.wallet]!});
    expect(find.text('Objetivo'), findsNothing);
    await tester.enterText(find.byType(TextField).first, '25');
    await tester.tap(find.widgetWithText(FilledButton, 'Transferir'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(answer, (
      fromId: 2,
      amountCents: 2500,
      kind: MoveKind.wallet,
      toId: 1,
      fee: null,
    ));
  });

  testWidgets('the origin pays the fee unless told otherwise', (tester) async {
    await open(tester, {MoveKind.wallet: _targets[MoveKind.wallet]!});
    await tester.enterText(find.byType(TextField).first, '6000');
    await tester.enterText(find.byType(TextField).last, '35');
    await tester.pump();
    expect(find.textContaining('6.035,00'), findsOneWidget);
    // Offered once as the destination and once as the one who pays.
    await tester.tap(find.text('Carteira').last);
    await tester.pump();
    expect(find.textContaining('5.965,00'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Transferir'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(answer, (
      fromId: 2,
      amountCents: 600000,
      kind: MoveKind.wallet,
      toId: 1,
      fee: (cents: 3500, walletId: 1),
    ));
  });

  testWidgets('the wallets page adds every wallet up', (tester) async {
    await tester.pumpWidget(walletsProviderApp(const WalletListScreen()));
    await tester.pump();
    expect(find.text('Saldo em todas as carteiras'), findsOneWidget);
    expect(find.textContaining('1.700,00'), findsOneWidget);
    expect(find.textContaining('1.200,00'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Transferir'), findsOneWidget);
    // The balance is under the name, which has the whole line.
    expect(
      tester.getTopLeft(find.textContaining('1.200,00')).dx,
      tester.getTopLeft(find.text('M-Pesa')).dx,
    );
  });

  testWidgets('a wallet never moves into itself', (tester) async {
    await open(tester);
    await tester.tap(find.text('Carteira').last);
    await tester.pump();
    // Only the "from" pill is left for the source.
    expect(find.text('M-Pesa'), findsOneWidget);
    await tester.tap(find.text('M-Pesa'));
    await tester.enterText(find.byType(TextField).first, '10');
    await submit(tester);
    expect(answer?.toId, 1);
  });
}

Widget walletsProviderApp(Widget child) {
  return MaterialApp(
    locale: const Locale('pt'),
    theme: AgendaTheme.light,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder:
        (_, page) => MultiBlocProvider(
          providers: [walletsProvider(twoWallets)],
          child: page!,
        ),
    home: Scaffold(body: child),
  );
}
