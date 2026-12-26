import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A small heading above a group of fields.
class FormHeading extends StatelessWidget {
  const FormHeading(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 20, 8, 8),
    child: Semantics(
      header: true,
      child: Text(text, style: Theme.of(context).textTheme.titleSmall),
    ),
  );
}

/// A filled text field with its label inside.
class FormInput extends StatelessWidget {
  const FormInput({
    required this.controller,
    required this.label,
    this.hint,
    this.style,
    this.autofocus = false,
    this.maxLines = 1,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final TextStyle? style;
  final bool autofocus;
  final int maxLines;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    OutlineInputBorder line(Color color, [double width = 2]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(AgendaRadii.field),
          borderSide: BorderSide(color: color, width: width),
        );
    return TextFormField(
      controller: controller,
      autofocus: autofocus,
      style: style,
      minLines: 1,
      maxLines: maxLines,
      textCapitalization: TextCapitalization.sentences,
      validator: validator,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: cs.surfaceContainerLow,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 14,
        ),
        enabledBorder: line(Colors.transparent, 0),
        focusedBorder: line(cs.primary),
        errorBorder: line(cs.error),
        focusedErrorBorder: line(cs.error),
      ),
    );
  }
}

/// Refuses an empty field with [message].
FormFieldValidator<String> requiredText(String message) =>
    (text) => text == null || text.trim().isEmpty ? message : null;

/// One choice out of a few, as pills that wrap.
class ChoicePills<T> extends StatelessWidget {
  const ChoicePills({
    required this.options,
    required this.selected,
    required this.onSelected,
    this.onCard = false,
    super.key,
  });

  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  /// Pills on a card are darker than it, not the same.
  final bool onCard;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = AgendaColors.of(context);
    return Wrap(
      spacing: 8,
      children: [
        for (final (value, label) in options)
          ChoiceChip(
            label: Text(label),
            selected: value == selected,
            onSelected: (_) => onSelected(value),
            showCheckmark: false,
            side: BorderSide.none,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            backgroundColor:
                onCard ? cs.surfaceContainerHighest : cs.surfaceContainerLow,
            selectedColor: colors.fill,
            labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: value == selected ? colors.onFill : cs.onSurface,
            ),
          ),
      ],
    );
  }
}
