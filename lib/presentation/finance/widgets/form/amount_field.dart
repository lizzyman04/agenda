import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A text field for an amount above zero; with [label] it may stay empty.
class AmountField extends StatelessWidget {
  const AmountField({
    required this.controller,
    this.autofocus = false,
    this.label,
    this.validator,
    super.key,
  });

  final TextEditingController controller;
  final bool autofocus;

  /// Names an amount that is optional.
  final String? label;

  /// Checked once the text is empty or a clear amount.
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FormInput(
      controller: controller,
      autofocus: autofocus,
      label: '${label ?? l10n.fieldAmount} (${currencySymbolOf(context)})',
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d,.]'))],
      validator:
          (text) =>
              parseAmountCentsOrNull(text ?? '') == null &&
                      (label == null || _isTyped(text))
                  ? l10n.errorAmountRequired
                  : validator?.call(text),
    );
  }

  /// Zero is as good as empty.
  bool _isTyped(String? text) =>
      !RegExp(r'^[0.,\s]*$').hasMatch(text ?? '');
}
