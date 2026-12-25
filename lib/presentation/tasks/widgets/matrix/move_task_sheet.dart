import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_look.dart';
import 'package:flutter/material.dart';

/// Asks for the quadrant [item] should go to; null when dismissed.
Future<EisenhowerQuadrant?> showMoveTaskSheet(
  BuildContext context,
  Item item,
) => showModalBottomSheet<EisenhowerQuadrant>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => _MoveTaskSheet(item),
);

class _MoveTaskSheet extends StatelessWidget {
  const _MoveTaskSheet(this.item);

  final Item item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(l10n.matrixMoveTitle, style: text.headlineSmall),
          Text(item.title, style: text.bodyMedium),
          const SizedBox(height: 4),
          for (final q in EisenhowerQuadrant.values)
            _Choice(q, current: q == item.eisenhowerQuadrant),
        ],
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice(this.quadrant, {required this.current});

  final EisenhowerQuadrant quadrant;
  final bool current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ink = quadrant.ink(context);
    return ListTile(
      selected: current,
      tileColor: quadrant.fill(context),
      selectedTileColor: quadrant.fill(context),
      textColor: ink,
      selectedColor: ink,
      iconColor: ink,
      minTileHeight: 64,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: Text(quadrant.title(l10n)),
      subtitle: Text(quadrant.meaning(l10n)),
      trailing: current ? const Icon(Icons.check) : null,
      onTap: () => Navigator.of(context).pop(quadrant),
    );
  }
}
