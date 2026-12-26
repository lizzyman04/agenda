import 'package:flutter/material.dart';

/// The body of a finance page: its sections and the button that adds.
class FinanceList extends StatelessWidget {
  const FinanceList({
    required this.children,
    this.addLabel,
    this.onAdd,
    super.key,
  });

  final List<Widget> children;
  final String? addLabel;

  /// Null on a page where nothing is added.
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      ListView.builder(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 96),
        itemCount: children.length,
        itemBuilder: (_, i) => children[i],
      ),
      if (onAdd != null)
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton(
            tooltip: addLabel,
            onPressed: onAdd,
            child: const Icon(Icons.add),
          ),
        ),
    ],
  );
}
