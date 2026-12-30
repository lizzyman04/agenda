import 'dart:async';

import 'package:agenda/application/notifications/reminder_access_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/notifications/widgets/permission_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Says on Hoje that reminders cannot arrive, or may arrive late, and offers
/// the fix. Takes no space while everything is allowed.
class ReminderAccessCard extends StatefulWidget {
  const ReminderAccessCard({super.key});

  @override
  State<ReminderAccessCard> createState() => _ReminderAccessCardState();
}

class _ReminderAccessCardState extends State<ReminderAccessCard> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<ReminderAccessCubit>();
    unawaited(cubit.refresh());
    _lifecycle = AppLifecycleListener(
      onResume: () => unawaited(cubit.refresh()),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<ReminderAccessCubit>();
    final access = context.watch<ReminderAccessCubit>().state;
    if (access == ReminderAccess.ok) return const SizedBox.shrink();
    final off = access == ReminderAccess.notificationsOff;
    return PermissionBanner(
      title:
          off
              ? l10n.notifSettingsPermissionDeniedTitle
              : l10n.notifSettingsExactTitle,
      body:
          off
              ? l10n.notifSettingsPermissionDeniedBody
              : l10n.notifSettingsExactBody,
      actionLabel:
          off ? l10n.notifSettingsAllowButton : l10n.notifSettingsExactButton,
      onAction: () => unawaited(cubit.allow()),
      onLater: () => unawaited(cubit.later()),
    );
  }
}
