import 'package:agenda/presentation/tasks/form/gtd/gtd_models.dart';
import 'package:agenda/presentation/tasks/form/gtd/widgets/gtd_question.dart';
import 'package:flutter/material.dart';

/// Renders a [GtdOptionSpec]: the question and one card per answer.
class GtdOptionNode extends StatelessWidget {
  const GtdOptionNode({required this.spec, super.key});

  final GtdOptionSpec spec;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GtdQuestion(spec.question, hint: spec.subtitle),
        for (final (icon, label, onTap) in spec.options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: cs.surfaceContainerLow,
              borderRadius: BorderRadius.circular(20),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                minTileHeight: 60,
                leading: Icon(icon, color: cs.primary),
                title: Text(label, style: theme.textTheme.bodyLarge),
                onTap: onTap,
              ),
            ),
          ),
      ],
    );
  }
}
