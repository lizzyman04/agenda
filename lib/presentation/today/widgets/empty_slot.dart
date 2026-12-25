import 'package:flutter/material.dart';

/// A free 1-3-5 slot: an outlined button that adds a task of that size.
class EmptySlot extends StatelessWidget {
  const EmptySlot({
    required this.label,
    required this.minHeight,
    required this.radius,
    required this.onTap,
    super.key,
  });

  final String label;
  final double minHeight;
  final double radius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        minimumSize: Size(0, minHeight),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        foregroundColor: cs.onSurfaceVariant,
        side: BorderSide(color: cs.outlineVariant, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 6,
        runSpacing: 6,
        children: [
          const Icon(Icons.add, size: 20),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall,
          ),
        ],
      ),
    );
  }
}
