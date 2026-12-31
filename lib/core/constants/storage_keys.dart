/// SharedPreferences key strings.
///
/// Centralised here so typos in key names are caught at compile time.
abstract final class StorageKeys {
  /// Isar schema version integer — read by MigrationRunner before Isar opens.
  static const String schemaVersion = 'schema_version';

  /// IETF language tag of the active locale ('en' or 'pt').
  /// Written by LocaleCubit; read on cold start before runApp.
  static const String locale = 'locale';

  /// Chosen appearance, a ThemeMode name (UX-07). Absent means system.
  static const String appearance = 'appearance';

  /// Whether amounts are hidden on screen (UX-08). Absent means shown.
  static const String hideAmounts = 'hide_amounts';

  /// ISO 4217 code of the app-wide currency. Absent means MZN.
  static const String currency = 'currency';

  /// Whether amounts show the ISO code (MZN) instead of the symbol (MT).
  static const String currencyAsCode = 'currency_as_code';

  /// Whether the currency comes after the amount.
  static const String currencyAfter = 'currency_after';

  /// Whether the app opens with a quote once a day (UX-10). Absent means yes.
  static const String dailyQuoteEnabled = 'daily_quote_enabled';

  /// The day the quote was last shown, `yyyy-MM-dd`.
  static const String dailyQuoteShownOn = 'daily_quote_shown_on';

  /// Id of the wallet used last, offered first on the next transaction.
  static const String lastWalletId = 'last_wallet_id';

  /// Whether the first-launch privacy statement has been shown (UX-03).
  static const String privacyStatementShown = 'privacy_statement_shown';

  /// Whether app lock PIN is configured (DATA-05).
  ///
  /// A non-secret flag only: the PIN record itself lives in secure storage
  /// under `SecureStorageKeys` and never here (D-05).
  static const String pinConfigured = 'pin_configured';

  /// Whether biometric unlock is switched on (D-08). Absent means the D-08
  /// default, which the settings reader resolves.
  static const String biometricUnlockEnabled = 'biometric_unlock_enabled';

  /// First-run marker: true once stale secure-storage entries from a
  /// previous install were wiped (iOS Keychain survives uninstall).
  static const String secureStorageInitialized = 'secure_storage_initialized';

  /// App lock timeout in seconds (0 = lock immediately on background).
  static const String lockTimeoutSeconds = 'lock_timeout_seconds';

  /// Quiet hours enabled flag (NOTF-10).
  static const String quietHoursEnabled = 'quiet_hours_enabled';

  /// Quiet hours start, minutes since midnight 0-1439 (NOTF-10, D-08).
  static const String quietHoursStart = 'quiet_hours_start';

  /// Quiet hours end, minutes since midnight 0-1439 (NOTF-10, D-08).
  static const String quietHoursEnd = 'quiet_hours_end';

  /// Prefix of the per-kind enabled flags (NOTF-09).
  ///
  /// The full key is this prefix plus the kind's two-letter code, for
  /// example `notif_enabled_tk`.
  static const String notifEnabledPrefix = 'notif_enabled_';

  /// Morning briefing time, minutes since midnight 0-1439 (D-03).
  static const String notifBriefingMinutes = 'notif_briefing_minutes';

  /// Quote frequency name, 'daily' or 'weekly' (D-07).
  static const String notifQuoteFrequency = 'notif_quote_frequency';

  /// Quote time, minutes since midnight 0-1439 (D-07).
  static const String notifQuoteMinutes = 'notif_quote_minutes';

  /// Positive random seed that keeps the quote order stable (D-07).
  static const String notifQuoteSeed = 'notif_quote_seed';

  /// Whether the notification permission prompt was already shown.
  static const String notifPermissionAsked = 'notif_permission_asked';

  /// Whether the user was told that the device may block closed apps.
  static const String autoStartTold = 'auto_start_told';

  /// Whether the first tour was seen or skipped.
  static const String tourShown = 'tour_shown';

  /// Whether unused features are introduced; on until switched off.
  static const String featureIntroEnabled = 'feature_intro_enabled';

  /// When the last feature was introduced, epoch milliseconds.
  static const String featureIntroLast = 'feature_intro_last';

  /// Names of the features already introduced, oldest first (string list).
  static const String featuresIntroduced = 'features_introduced';

  /// Names of the features opened at least once, for those that leave no data
  /// behind (string list).
  static const String featuresOpened = 'features_opened';

  /// Until when the reminder card of Hoje stays hidden, epoch milliseconds.
  static const String reminderCardHiddenUntil = 'reminder_card_hidden_until';

  /// De-duplicated list of fired alert keys, such as goal-week markers
  /// (string list).
  static const String notifAlertState = 'notif_alert_state';
}
