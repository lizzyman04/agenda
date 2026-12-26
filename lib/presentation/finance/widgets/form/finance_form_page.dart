import 'dart:async';

import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// The page of a finance form: title, fields and the save button below them.
///
/// It closes only once [onSave] says the record is saved. Otherwise it stays
/// open, with everything typed, and says so.
class FinanceFormPage extends StatefulWidget {
  const FinanceFormPage({
    required this.title,
    required this.saveLabel,
    required this.onSave,
    required this.children,
    this.keypad,
    super.key,
  });

  final String title;
  final String saveLabel;

  /// Called with every field valid. False when it could not be saved.
  final Future<bool> Function() onSave;
  final List<Widget> children;

  /// Stays above the save button, and leaves while the system keyboard is
  /// open.
  final Widget? keypad;

  @override
  State<FinanceFormPage> createState() => _FinanceFormPageState();
}

class _FinanceFormPageState extends State<FinanceFormPage> {
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;
  bool _tried = false;

  Future<void> _save() async {
    setState(() => _tried = true);
    if (!_formKey.currentState!.validate()) return;
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).errorSaveFailed;
    setState(() => _saving = true);
    final saved = await widget.onSave();
    if (!mounted) return;
    if (saved) {
      navigator.pop();
      return;
    }
    setState(() => _saving = false);
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: _formKey,
              autovalidateMode:
                  _tried
                      ? AutovalidateMode.onUserInteraction
                      : AutovalidateMode.disabled,
              // Not a lazy list: every field must exist to be checked.
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: widget.children,
                ),
              ),
            ),
          ),
          if (widget.keypad case final keypad? when keyboard == 0)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
              child: keypad,
            ),
        ],
      ),
      // Down here so that a message shows above it, not over it.
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: keyboard),
        child: SafeArea(
          minimum: const EdgeInsets.fromLTRB(14, 8, 14, 14),
          child: FilledButton(
            onPressed: _saving ? null : () => unawaited(_save()),
            child: Text(widget.saveLabel),
          ),
        ),
      ),
    );
  }
}
