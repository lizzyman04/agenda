import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

/// Deletes [child] with a swipe to the left; screen readers get the same as
/// an action.
class SwipeToDelete extends StatelessWidget {
  const SwipeToDelete({
    required this.id,
    required this.onDelete,
    required this.child,
    super.key,
  });

  /// Unique in its list.
  final String id;
  final VoidCallback onDelete;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Dismissible(
      key: Key(id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: cs.error,
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 20),
        child: Icon(Icons.delete, color: cs.onError),
      ),
      // The list drops the row once the delete is saved; if it fails, the
      // row is still there.
      confirmDismiss: (_) async {
        onDelete();
        return false;
      },
      child: Semantics(
        customSemanticsActions: {
          CustomSemanticsAction(
                label: AppLocalizations.of(context).deleteButton,
              ):
              onDelete,
        },
        child: child,
      ),
    );
  }
}
