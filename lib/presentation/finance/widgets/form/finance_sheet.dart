import 'package:flutter/material.dart';

/// A bottom sheet with a few fields and one button.
class FinanceSheet extends StatefulWidget {
  const FinanceSheet({
    required this.title,
    required this.actionLabel,
    required this.onSubmit,
    required this.children,
    this.footer,
    super.key,
  });

  final String title;
  final String actionLabel;

  /// Called with every field valid.
  final VoidCallback onSubmit;
  final List<Widget> children;

  /// Shown below the button, for a second action.
  final Widget? footer;

  @override
  State<FinanceSheet> createState() => _FinanceSheetState();
}

class _FinanceSheetState extends State<FinanceSheet> {
  final _formKey = GlobalKey<FormState>();
  bool _tried = false;

  void _submit() {
    setState(() => _tried = true);
    if (_formKey.currentState!.validate()) widget.onSubmit();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Form(
      key: _formKey,
      autovalidateMode:
          _tried
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          14,
          12,
          14,
          14 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(widget.title, style: theme.textTheme.titleLarge),
            ),
            ...widget.children,
            FilledButton(onPressed: _submit, child: Text(widget.actionLabel)),
            if (widget.footer case final footer?) footer,
          ],
        ),
      ),
    );
  }
}
