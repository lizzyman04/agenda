import 'dart:async';

import 'package:agenda/application/finance/dashboard/home_dashboard_cubit.dart';
import 'package:agenda/application/finance/dashboard/home_dashboard_state.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/screens/finance_section_screen.dart';
import 'package:agenda/presentation/finance/wallets/screens/wallet_list_screen.dart';
import 'package:agenda/presentation/finance/widgets/dashboard/dashboard_figures.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The Finanças tab: where the money stands, and the way to every list
/// (UX-06). The sections stay reachable while the figures load or fail.
class FinanceOverviewScreen extends StatefulWidget {
  const FinanceOverviewScreen({super.key});

  @override
  State<FinanceOverviewScreen> createState() => _FinanceOverviewScreenState();
}

class _FinanceOverviewScreenState extends State<FinanceOverviewScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(context.read<HomeDashboardCubit>().start());
    unawaited(context.read<WalletCubit>().start());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(14, 20, 14, 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 0, 14),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        l10n.financeTabLabel,
                        style: text.headlineLarge,
                      ),
                    ),
                  ),
                  const HideAmountsButton(),
                ],
              ),
            ),
            BlocBuilder<HomeDashboardCubit, HomeDashboardState>(
              builder:
                  (context, state) => switch (state) {
                    HomeDashboardInitial() || HomeDashboardLoading() =>
                      const SizedBox(
                        height: 160,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    HomeDashboardError() => Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(l10n.errorLoadFailed),
                    ),
                    final HomeDashboardLoaded loaded => DashboardFigures(
                      state: loaded,
                    ),
                  },
            ),
            const SizedBox(height: 24),
            const MoveMoneyButton(),
            const SizedBox(height: 12),
            const _Sections(),
          ],
        ),
      ),
    );
  }
}

class _Sections extends StatelessWidget {
  const _Sections();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (final section in FinanceSection.values)
            ListTile(
              minTileHeight: 60,
              leading: Icon(section.icon),
              title: Text(section.title(l10n)),
              trailing: const Icon(Icons.chevron_right),
              onTap:
                  () => FinanceSectionScreen.open(
                    Navigator.of(context),
                    section,
                  ),
            ),
        ],
      ),
    );
  }
}
