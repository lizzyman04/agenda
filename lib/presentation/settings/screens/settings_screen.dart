import 'dart:async';

import 'package:agenda/application/settings/security_settings_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/config/app_config.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/backup/screens/backup_screen.dart';
import 'package:agenda/presentation/notifications/screens/notification_settings_screen.dart';
import 'package:agenda/presentation/onboarding/screens/privacy_statement_screen.dart';
import 'package:agenda/presentation/settings/security/security_section.dart';
import 'package:agenda/presentation/settings/widgets/appearance_dialog.dart';
import 'package:agenda/presentation/settings/widgets/currency_tile.dart';
import 'package:agenda/presentation/settings/widgets/daily_quote_tile.dart';
import 'package:agenda/presentation/settings/widgets/feature_intro_tile.dart';
import 'package:agenda/presentation/settings/widgets/guides_tile.dart';
import 'package:agenda/presentation/settings/widgets/language_dialog.dart';
import 'package:agenda/presentation/settings/widgets/settings_link_tile.dart';
import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// One scrollable Settings list (D-10), opened from the gear on Hoje.
///
/// General, Security, Notifications, Data, About. Feature pages are mounted
/// unchanged; the screen owns only the [SecuritySettingsCubit].
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with WidgetsBindingObserver {
  late final SecuritySettingsCubit _security;

  @override
  void initState() {
    super.initState();
    _security = getIt<SecuritySettingsCubit>();
    unawaited(_security.start());
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_security.close());
    super.dispose();
  }

  /// Enrolling a fingerprint in device settings shows up on return (D-08).
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_security.refreshAvailability());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 32),
        children: [
          CardSection(
            title: l10n.settingsSectionGeneral,
            children: const [
              LanguageTile(),
              CurrencyTile(),
              AppearanceTile(),
              DailyQuoteTile(),
              FeatureIntroTile(),
            ],
          ),
          BlocProvider<SecuritySettingsCubit>.value(
            value: _security,
            child: const SecuritySection(),
          ),
          CardSection(
            title: l10n.settingsSectionNotifications,
            children: [
              SettingsLinkTile(
                icon: Icons.notifications_outlined,
                title: l10n.notifSettingsTitle,
                subtitle: l10n.settingsNotificationsDesc,
                builder: (_) => const NotificationSettingsScreen(),
              ),
            ],
          ),
          CardSection(
            title: l10n.settingsSectionData,
            children: [
              SettingsLinkTile(
                icon: Icons.backup_outlined,
                title: l10n.backupMenuLabel,
                subtitle: l10n.settingsDataDesc,
                builder: (_) => const BackupScreen(),
              ),
            ],
          ),
          const _About(),
        ],
      ),
    );
  }
}

/// About: the guides, the read-only privacy statement (D-14) and the app version.
class _About extends StatelessWidget {
  const _About();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return CardSection(
      title: l10n.settingsSectionAbout,
      children: [
        const GuidesTile(),
        SettingsLinkTile(
          icon: Icons.privacy_tip_outlined,
          title: l10n.settingsPrivacyLabel,
          subtitle: l10n.privacyStatement,
          builder: (_) => const PrivacyStatementScreen(readOnly: true),
        ),
        ListTile(
          leading: const RowIcon(Icons.info_outline),
          title: Text(l10n.settingsVersionLabel),
          subtitle: const Text(AppConfig.version),
        ),
      ],
    );
  }
}
