import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/material.dart';

/// Rows on one card, with an optional title above.
class CardSection extends StatelessWidget {
  const CardSection({required this.children, this.title, super.key});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (title case final title?) TaskGroupTitle(title),
      ListTileTheme.merge(
        minTileHeight: 60,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
        child: DetailCard(children: children),
      ),
    ],
  );
}

/// The icon at the start of a row.
class RowIcon extends StatelessWidget {
  const RowIcon(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, size: 20, color: cs.primary),
    );
  }
}
