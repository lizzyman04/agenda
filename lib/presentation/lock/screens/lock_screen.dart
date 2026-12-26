import 'dart:async';

import 'package:agenda/application/lock/lock_screen_cubit.dart';
import 'package:agenda/application/lock/lock_screen_state.dart';
import 'package:agenda/application/lock/setup/pin_setup_state.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/lock/device_auth_gateway.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/lock/keypad/biometric_key.dart';
import 'package:agenda/presentation/lock/keypad/lock_status_line.dart';
import 'package:agenda/presentation/lock/keypad/pin_dots.dart';
import 'package:agenda/presentation/lock/keypad/pin_keypad.dart';
import 'package:agenda/presentation/lock/screens/forgot_pin_button.dart';
import 'package:agenda/presentation/lock/screens/pin_setup_screen.dart';
import 'package:agenda/presentation/lock/widgets/lock_page_layout.dart';
import 'package:agenda/presentation/lock/widgets/lock_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The PIN lock screen (UI-SPEC "Lock screen", DATA-05).
///
/// Lives in the lock layer's own Navigator inside `LockGate`, above every
/// app route. Owns its [LockScreenCubit], one per lock episode. When
/// biometrics are offered it opens the OS prompt once, after the first frame
/// and only while the app is resumed (D-08).
class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  late final LockScreenCubit _cubit;
  AppLifecycleListener? _resumeListener;

  @override
  void initState() {
    super.initState();
    _cubit = getIt<LockScreenCubit>();
    unawaited(_startThenPrompt());
  }

  Future<void> _startThenPrompt() async {
    await _cubit.start();
    if (!mounted) return;
    WidgetsBinding.instance
      ..addPostFrameCallback((_) => _autoPrompt())
      ..ensureVisualUpdate();
  }

  /// Prompts now if the app is resumed, else on the next `resumed`; a
  /// prompt before the app is active fails on iOS.
  void _autoPrompt() {
    if (!mounted) return;
    final state = WidgetsBinding.instance.lifecycleState;
    if (state == AppLifecycleState.resumed) {
      unawaited(_cubit.autoPromptBiometric(_prompt()));
    } else {
      _resumeListener ??= AppLifecycleListener(
        onResume: () {
          if (mounted) unawaited(_cubit.autoPromptBiometric(_prompt()));
        },
      );
    }
  }

  void _requestBiometric() => unawaited(_cubit.requestBiometric(_prompt()));

  DeviceAuthPrompt _prompt() {
    final l10n = AppLocalizations.of(context);
    return lockAuthPrompt(l10n, l10n.lockBiometricReason);
  }

  @override
  void dispose() {
    _resumeListener?.dispose();
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopScope(
      canPop: false,
      child: Theme(
        data: lockTheme(Theme.of(context)),
        child: Scaffold(
          body: BlocBuilder<LockScreenCubit, LockScreenState>(
            bloc: _cubit,
            builder:
                (context, state) => LockPageLayout(
                  top: [
                    Text(l10n.appName),
                    const SizedBox(height: 8),
                    Text(
                      l10n.lockEnterPinTitle,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 26),
                    PinDots(
                      count: state.digitCount,
                      errorTick: state.errorTick,
                    ),
                    const SizedBox(height: 12),
                    LockStatusLine(message: state.message),
                    const SizedBox(height: 8),
                  ],
                  bottom: [
                    PinKeypad(
                      digitCount: state.digitCount,
                      // Disabled while loading, checking and waiting after
                      // wrong entries.
                      enabled: state.phase == LockEntryPhase.ready,
                      onDigit: _cubit.addDigit,
                      onBackspace: _cubit.removeDigit,
                      onClear: _cubit.clearDigits,
                      leading:
                          state.biometricOffered
                              ? BiometricKey(onPressed: _requestBiometric)
                              : null,
                    ),
                    const SizedBox(height: 10),
                    ForgotPinButton(
                      onConfirm: _cubit.confirmForgotPin,
                      resetPage: const PinSetupScreen(mode: PinSetupMode.reset),
                    ),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}
