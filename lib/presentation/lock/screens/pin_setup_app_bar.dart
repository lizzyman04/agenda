import 'package:agenda/application/lock/setup/pin_setup_cubit.dart';
import 'package:agenda/application/lock/setup/pin_setup_state.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The PIN setup app bar: the title of [mode] and a close button, disabled
/// while a check or a save runs ([PinSetupState.canCancel]).
///
/// Reset mode has no app bar; the screen does not build this then.
class PinSetupAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PinSetupAppBar({
    required this.mode,
    required this.cubit,
    required this.onCancel,
    super.key,
  });

  final PinSetupMode mode;
  final PinSetupCubit cubit;
  final VoidCallback onCancel;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppBar(
      title: Text(switch (mode) {
        PinSetupMode.create || PinSetupMode.reset => l10n.pinSetupTitle,
        PinSetupMode.change => l10n.lockChangePin,
        PinSetupMode.verify => l10n.lockPinToggle,
      }),
      leading: BlocBuilder<PinSetupCubit, PinSetupState>(
        bloc: cubit,
        buildWhen: (a, b) => a.canCancel != b.canCancel,
        builder:
            (_, state) => IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.cancelButton,
              onPressed: state.canCancel ? onCancel : null,
            ),
      ),
    );
  }
}
