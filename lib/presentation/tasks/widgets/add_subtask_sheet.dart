import 'package:agenda/application/tasks/project/project_cubit.dart';
import 'package:agenda/application/tasks/project/project_state.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Bottom sheet for adding a subtask to a project.
///
/// Owns its [TextEditingController], so it lives as long as the field.
class AddSubtaskSheet extends StatefulWidget {
  const AddSubtaskSheet({
    required this.projectId,
    required this.cubit,
    super.key,
  });

  final int projectId;
  final ProjectCubit cubit;

  @override
  State<AddSubtaskSheet> createState() => AddSubtaskSheetState();
}

class AddSubtaskSheetState extends State<AddSubtaskSheet> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _controller.text.trim();
    if (title.isEmpty) return;
    await widget.cubit.addSubtask(projectId: widget.projectId, title: title);
    if (!mounted) return;
    final state = widget.cubit.state;
    if (state is ProjectError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).errorSaveFailed)),
      );
      return; // keep sheet open so user can retry
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(labelText: l10n.subtaskTitleHint),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _submit,
            child: Text(l10n.addSubtask),
          ),
        ],
      ),
    );
  }
}
