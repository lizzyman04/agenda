import 'package:agenda/application/backup/backup_cubit.dart';
import 'package:agenda/application/backup/backup_state.dart';
import 'package:agenda/application/backup/safety_backups_cubit.dart';
import 'package:agenda/application/backup/safety_backups_state.dart';
import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/lock_screen_cubit.dart';
import 'package:agenda/application/lock/setup/pin_setup_cubit.dart';
import 'package:agenda/application/lock/setup/pin_setup_state.dart';
import 'package:agenda/application/notifications/auto_start_cubit.dart';
import 'package:agenda/application/notifications/notification_settings_cubit.dart';
import 'package:agenda/application/notifications/notification_settings_state.dart';
import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/application/settings/security_settings_cubit.dart';
import 'package:agenda/application/shared/appearance/appearance_cubit.dart';
import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/application/shared/locale/locale_cubit.dart';
import 'package:agenda/application/tasks/project/project_cubit.dart';
import 'package:agenda/application/tasks/project/project_state.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/core/constants/storage_keys.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/backup/backup_entity.dart';
import 'package:agenda/domain/backup/import_preview.dart';
import 'package:agenda/domain/lock/device_auth_gateway.dart';
import 'package:agenda/domain/lock/lock_attempts.dart';
import 'package:agenda/domain/notifications/model/notification_kind.dart';
import 'package:agenda/domain/notifications/model/notification_prefs.dart';
import 'package:agenda/domain/notifications/notification_permission_service.dart';
import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/infrastructure/lock/excursion_guard_impl.dart';
import 'package:agenda/presentation/backup/screens/backup_screen.dart';
import 'package:agenda/presentation/backup/screens/import_confirm_screen.dart';
import 'package:agenda/presentation/backup/widgets/delete_safety_backups_dialog.dart';
import 'package:agenda/presentation/finance/goals/widgets/delete_goal_dialog.dart';
import 'package:agenda/presentation/lock/screens/forgot_pin_dialog.dart';
import 'package:agenda/presentation/lock/screens/lock_screen.dart';
import 'package:agenda/presentation/lock/screens/pin_setup_screen.dart';
import 'package:agenda/presentation/notifications/screens/notification_settings_screen.dart';
import 'package:agenda/presentation/onboarding/intro/feature_intro_sheet.dart';
import 'package:agenda/presentation/onboarding/screens/privacy_statement_screen.dart';
import 'package:agenda/presentation/onboarding/screens/tour_screen.dart';
import 'package:agenda/presentation/settings/screens/currency_screen.dart';
import 'package:agenda/presentation/settings/screens/settings_screen.dart';
import 'package:agenda/presentation/settings/security/no_device_lock_dialog.dart';
import 'package:agenda/presentation/settings/security/pin_disable_dialog.dart';
import 'package:agenda/presentation/settings/security/timeout_dialog.dart';
import 'package:agenda/presentation/settings/widgets/appearance_dialog.dart';
import 'package:agenda/presentation/settings/widgets/language_dialog.dart';
import 'package:agenda/presentation/tasks/form/gtd/screens/gtd_guide_sheet.dart';
import 'package:agenda/presentation/tasks/form/gtd/widgets/gtd_cancel_dialog.dart';
import 'package:agenda/presentation/tasks/form/widgets/finance_link_sheet.dart';
import 'package:agenda/presentation/tasks/widgets/add_subtask_sheet.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/move_task_sheet.dart';
import 'package:agenda/presentation/tasks/widgets/pick_task_sheet.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/app_fonts.dart';
import '../support/auto_start_fake.dart';
import '../support/feature_intro_fake.dart';
import '../support/lock_fakes.dart';
import '../support/screen_check.dart';

class _Backup extends MockCubit<BackupState> implements BackupCubit {}

class _Safety extends MockCubit<SafetyBackupsState>
    implements SafetyBackupsCubit {}

class _Notifications extends MockCubit<NotificationSettingsState>
    implements NotificationSettingsCubit {}

class _Project extends MockCubit<ProjectState> implements ProjectCubit {}

final _task = Item(
  id: 1,
  type: ItemType.task,
  title: 'Fechar proposta do cliente',
  dueDate: DateTime(2026, 3, 10),
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
).inQuadrant(EisenhowerQuadrant.doNow);

final _preview = ImportPreview(
  source: ImportSource.json,
  counts: const {BackupEntity.tasks: 3, BackupEntity.recurringPayments: 2},
  softDeletedCount: 2,
  earliest: DateTime(2026),
  latest: DateTime(2026, 12),
  exportedAt: DateTime(2026, 12, 20),
  danglingLinks: 1,
  replaced: const {BackupEntity.tasks, BackupEntity.recurringPayments},
);

/// Opens a dialog or a sheet as soon as it is built.
class _Opens extends StatefulWidget {
  const _Opens(this.open);

  final void Function(BuildContext context, AppLocalizations l10n) open;

  @override
  State<_Opens> createState() => _OpensState();
}

class _OpensState extends State<_Opens> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => widget.open(context, AppLocalizations.of(context)),
    );
  }

  @override
  Widget build(BuildContext context) => const Scaffold();
}

void _sheet(BuildContext context, Widget child) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => child,
).ignore();

/// The screens, dialogs and sheets that the finance, task and Hoje tests do
/// not already check.
final _pages = <String, Widget>{
  'settings': const SettingsScreen(),
  'currency': const CurrencyScreen(),
  'notifications': const NotificationSettingsScreen(),
  'backup': const BackupScreen(),
  'import': ImportConfirmScreen(preview: _preview),
  'welcome': PrivacyStatementScreen(onGetStarted: () async {}),
  'tour': TourScreen(onDone: () async {}),
  'introduction': _Opens(
    (c, _) => showFeatureIntro(c, AppFeature.recurringPayment).ignore(),
  ),
  'privacy': const PrivacyStatementScreen(readOnly: true),
  'lock': const LockScreen(),
  'create PIN': const PinSetupScreen(mode: PinSetupMode.create),
  'language': _Opens((c, _) => showLanguageDialog(c).ignore()),
  'appearance': _Opens((c, _) => showAppearanceDialog(c).ignore()),
  'timeout': _Opens(
    (c, _) =>
        showLockTimeoutDialog(c, current: 60, onSelected: (_) {}).ignore(),
  ),
  'no device lock': _Opens((c, _) => showNoDeviceLockDialog(c).ignore()),
  'PIN off': _Opens((c, _) => showPinDisableDialog(c).ignore()),
  'forgot PIN': _Opens(
    (c, l10n) =>
        showForgotPinUnavailableDialog(
          c,
          body: l10n.lockForgotCredentialOnlyBody,
        ).ignore(),
  ),
  'delete goal': _Opens((c, _) => showDeleteGoalDialog(c).ignore()),
  'delete copies': _Opens((c, _) => confirmDeleteSafetyBackups(c).ignore()),
  'leave the guide': _Opens((c, l10n) => showGtdCancelDialog(c, l10n).ignore()),
  'move task': _Opens((c, _) => showMoveTaskSheet(c, _task).ignore()),
  'pick task': _Opens(
    (c, _) => showPickTaskSheet(c, SizeCategory.medium, [_task]).ignore(),
  ),
  'subtask': _Opens(
    (c, _) => _sheet(c, AddSubtaskSheet(projectId: 1, cubit: _Project())),
  ),
  'link': _Opens(
    (c, l10n) => _sheet(
      c,
      FinanceLinkSheet(
        l10n: l10n,
        activeGoals: const [],
        activeDebts: const [],
        linkedGoalId: null,
        linkedDebtId: null,
      ),
    ),
  ),
  'guide': _Opens((c, l10n) => _sheet(c, GtdGuideSheet(l10n: l10n))),
};

void main() {
  setUpAll(() async {
    registerLockFallbacks();
    await loadAppFonts();
  });

  late SharedPreferences prefs;
  late AppLockCubit lock;
  late _Backup backup;

  setUp(() async {
    SharedPreferences.setMockInitialValues({StorageKeys.pinConfigured: true});
    prefs = await SharedPreferences.getInstance();
    lock = AppLockCubit(prefs, ExcursionGuardImpl());
    final gateway = MockDeviceAuthGateway();
    when(
      gateway.biometricAvailability,
    ).thenAnswer((_) async => BiometricAvailability.enrolled);
    final verifier = MockPinVerifier();
    when(
      verifier.loadAttempts,
    ).thenAnswer((_) async => const Success(LockAttempts.none));
    final auth = MockLockDeviceAuth();
    when(auth.biometricOffered).thenAnswer((_) async => true);
    when(
      () => auth.unlockWithBiometrics(any()),
    ).thenAnswer((_) async => DeviceAuthResult.cancelled);
    backup = _Backup();
    when(() => backup.state).thenReturn(const BackupIdle());
    final safety = _Safety();
    when(safety.load).thenAnswer((_) async {});
    when(() => safety.state).thenReturn(const SafetyBackupsState(count: 2));
    final notifications = _Notifications();
    when(notifications.start).thenAnswer((_) async {});
    when(() => notifications.state).thenReturn(
      NotificationSettingsLoaded(
        prefs: NotificationPrefs.defaults().copyWith(
          enabled: {for (final kind in NotificationKind.values) kind: true},
        ),
        permission: NotificationPermission.denied,
        canScheduleExact: false,
        waitingCount: 3,
        permissionRequested: false,
      ),
    );
    getIt
      ..registerFactory<SecuritySettingsCubit>(
        () => SecuritySettingsCubit(prefs, lock, gateway),
      )
      ..registerFactory<BackupCubit>(() => backup)
      ..registerFactory<SafetyBackupsCubit>(() => safety)
      ..registerFactory<NotificationSettingsCubit>(() => notifications)
      ..registerFactory<LockScreenCubit>(
        () => LockScreenCubit(verifier, lock, auth),
      )
      ..registerFactory<PinSetupCubit>(
        () => PinSetupCubit(MockPinLifecycle(), verifier),
      );
  });

  tearDown(() async {
    await lock.close();
    await getIt.reset();
  });

  Future<void> pump(
    WidgetTester tester,
    Widget page, {
    required ThemeData theme,
    Size size = const Size(400, 2400),
    double text = 1,
    Locale locale = const Locale('pt', 'BR'),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiBlocProvider(
        key: UniqueKey(),
        providers: [
          BlocProvider(create: (_) => LocaleCubit(prefs)),
          BlocProvider(create: (_) => AppearanceCubit(prefs)),
          BlocProvider(create: (_) => DailyQuoteCubit(prefs)),
          BlocProvider(create: (_) => CurrencyCubit(prefs)),
          BlocProvider(
            create:
                (_) => AutoStartCubit(FakeAutoStartService(), prefs)..start().ignore(),
          ),
          BlocProvider<FeatureIntroCubit>(
            create: (_) => quietFeatureIntro(),
          ),
          BlocProvider<AppLockCubit>.value(value: lock),
          BlocProvider<BackupCubit>.value(value: backup),
        ],
        child: MaterialApp(
          theme: theme,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder:
              (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(text)),
                child: child!,
              ),
          home: page,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    testWidgets('every screen can be read and tapped: $name', (tester) async {
      final problems = <String>[];
      for (final MapEntry(key: page, value: widget) in _pages.entries) {
        await pump(tester, widget, theme: theme);
        problems.addAll(await screenProblems(tester, page));
      }
      expect(problems, isEmpty, reason: problems.join('\n'));
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('320 px and 200% text do not overflow: $name $locale', (
        tester,
      ) async {
        final broken = <String>[];
        for (final MapEntry(key: page, value: widget) in _pages.entries) {
          await pump(
            tester,
            widget,
            theme: theme,
            locale: locale,
            size: const Size(320, 568),
            text: 2,
          );
          final scrollable = find.byType(Scrollable);
          if (scrollable.evaluate().isNotEmpty) {
            await tester.drag(
              scrollable.last,
              const Offset(0, -3000),
              warnIfMissed: false,
            );
            await tester.pumpAndSettle();
          }
          if (tester.takeException() != null) broken.add(page);
        }
        expect(broken, isEmpty);
      });
    }
  }
}
