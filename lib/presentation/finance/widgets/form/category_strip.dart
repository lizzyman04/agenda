import 'dart:async';

import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';

/// The categories as pills. One is required.
///
/// They stay on one line that scrolls sideways; with large text they wrap.
class CategoryStrip extends StatefulWidget {
  const CategoryStrip({
    required this.categories,
    required this.selectedId,
    required this.onSelected,
    super.key,
  });

  final List<TransactionCategory> categories;
  final int? selectedId;
  final ValueChanged<int> onSelected;

  @override
  State<CategoryStrip> createState() => _CategoryStripState();
}

class _CategoryStripState extends State<CategoryStrip> {
  final GlobalKey _selectedKey = GlobalKey();

  @override
  void didUpdateWidget(CategoryStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The record being edited arrives with a category that may be off screen.
    if (oldWidget.categories.isEmpty && widget.categories.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final pill = _selectedKey.currentContext;
        if (pill == null || !pill.mounted) return;
        // Only the strip moves, not the page.
        unawaited(
          Scrollable.of(
            pill,
          ).position.ensureVisible(pill.findRenderObject()!, alignment: 0.5),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final missing = widget.selectedId == null;
    return FormField<int>(
      validator: (_) => missing ? l10n.errorCategoryRequired : null,
      builder: (field) {
        final pills = [
          for (final c in widget.categories)
            KeyedSubtree(
              key: c.id == widget.selectedId ? _selectedKey : ValueKey(c.id),
              child: ChoicePills<int?>(
                options: [(c.id, c.nameIn(language))],
                selected: widget.selectedId,
                onSelected: (_) => widget.onSelected(c.id),
              ),
            ),
        ];
        final wrap = MediaQuery.textScalerOf(context).scale(10) > 14;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FormHeading(l10n.fieldCategory),
            if (wrap)
              Wrap(spacing: 8, children: pills)
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(spacing: 8, children: pills),
              ),
            if (field.errorText case final error? when missing)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
                child: Text(
                  error,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
