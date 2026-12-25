import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Explains why the PIN cannot be reset now and what to do about it
/// (UI-SPEC "Forgot PIN", D-06: fail closed). [body] names the reason: no
/// screen lock on the device, or an Android version that cannot ask for the
/// device credential alone. The app stays locked.
Future<void> showForgotPinUnavailableDialog(
  BuildContext context, {
  required String body,
}) {
  final l10n = AppLocalizations.of(context);
  return showDialog<void>(
    context: context,
    builder:
        (ctx) => AlertDialog(
          title: Text(l10n.lockForgotUnavailableTitle),
          // Title and body scroll together, so large text always fits.
          scrollable: true,
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.lockGotIt),
            ),
          ],
        ),
  );
}
