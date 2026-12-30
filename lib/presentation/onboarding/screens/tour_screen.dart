import 'dart:async';

import 'package:agenda/application/notifications/reminder_access_cubit.dart';
import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The first tour (UX-12): Hoje, Tarefas, Finanças and the reminders, one page
/// each. The last page asks for the notification permission, now that the user
/// knows what it is for.
class TourScreen extends StatefulWidget {
  const TourScreen({required this.onDone, super.key});

  final Future<void> Function() onDone;

  @override
  State<TourScreen> createState() => _TourScreenState();
}

class _TourScreenState extends State<TourScreen> {
  int _page = 0;
  bool _busy = false;

  Future<void> _finish({bool allow = false}) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      if (allow) {
        final access = context.read<ReminderAccessCubit>();
        await access.refresh();
        if (access.state == ReminderAccess.notificationsOff) {
          await access.allow();
        }
      }
      await widget.onDone();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AgendaColors.of(context);
    final theme = Theme.of(context);
    final pages = [
      (
        Icons.wb_sunny_outlined,
        colors.sun,
        l10n.tourTodayTitle,
        l10n.tourTodayBody,
      ),
      (
        Icons.check_circle_outline,
        colors.mint,
        l10n.tourTasksTitle,
        l10n.tourTasksBody,
      ),
      (
        Icons.account_balance_wallet_outlined,
        colors.coral,
        l10n.tourFinanceTitle,
        l10n.tourFinanceBody,
      ),
      (
        Icons.notifications_outlined,
        colors.sun,
        l10n.tourRemindersTitle,
        l10n.tourRemindersBody,
      ),
    ];
    final (icon, fill, title, body) = pages[_page];
    final last = _page == pages.length - 1;
    const wide = Size.fromHeight(56);
    return PopScope(
      canPop: _page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _page--);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 24, 22, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 180,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: fill,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Icon(icon, size: 84, color: colors.onBlock),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        l10n.tourStep(_page + 1, pages.length),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Semantics(
                        header: true,
                        liveRegion: true,
                        child: Text(
                          title,
                          style: theme.textTheme.headlineLarge,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(body, style: theme.textTheme.bodyLarge),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
                child: Column(
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(minimumSize: wide),
                      onPressed:
                          _busy
                              ? null
                              : last
                              ? () => unawaited(_finish(allow: true))
                              : () => setState(() => _page++),
                      child: Text(last ? l10n.tourAllow : l10n.tourNext),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(minimumSize: wide),
                      onPressed: _busy ? null : () => unawaited(_finish()),
                      child: Text(last ? l10n.autoStartLater : l10n.tourSkip),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
