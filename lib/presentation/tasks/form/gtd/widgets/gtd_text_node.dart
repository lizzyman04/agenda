import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/gtd/gtd_models.dart';
import 'package:agenda/presentation/tasks/form/gtd/widgets/gtd_question.dart';
import 'package:flutter/material.dart';

/// Renders a [GtdTextSpec]: the question, a text field and Next.
///
/// The controller belongs to the sheet, so the text survives going back and
/// forth.
class GtdTextNode extends StatelessWidget {
  const GtdTextNode({required this.spec, super.key});

  final GtdTextSpec spec;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GtdQuestion(spec.question),
        TextField(
          controller: spec.controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          maxLength: spec.maxLength,
          decoration: InputDecoration(
            hintText: spec.hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: cs.surfaceContainerLow,
          ),
          onSubmitted: (_) => spec.onNext(),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: spec.onNext,
          child: Text(AppLocalizations.of(context).gtdNext),
        ),
      ],
    );
  }
}
