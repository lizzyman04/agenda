import 'dart:async';

import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/open_projects.dart';
import 'package:agenda/presentation/tasks/form/task_form_fields_model.dart';
import 'package:agenda/presentation/tasks/form/task_form_gtd_entry.dart';
import 'package:agenda/presentation/tasks/form/task_form_logic.dart';
import 'package:agenda/presentation/tasks/form/task_form_save_feedback.dart';
import 'package:agenda/presentation/tasks/form/widgets/task_form_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({super.key, this.item, this.draft});

  /// The task to edit, or null to create one.
  final Item? item;

  /// Starting values for a new task.
  final Item? draft;

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _gtdContextController;
  late final TextEditingController _waitingForController;
  late TaskFormFieldsModel _f;

  bool get _isEditing => widget.item != null;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _titleController = TextEditingController(text: item?.title ?? '');
    _descriptionController = TextEditingController(
      text: item?.description ?? '',
    );
    _gtdContextController = TextEditingController(text: item?.gtdContext ?? '');
    _waitingForController = TextEditingController(text: item?.waitingFor ?? '');
    _f = TaskFormFieldsModel.fromItem(item ?? widget.draft);
    unawaited(_loadLinks());
  }

  Future<void> _loadLinks() async {
    final (finance, projects) =
        await (
          loadFinanceLinks(
            getIt<GoalRepository>(),
            getIt<DebtRepository>(),
            linkedGoalId: _f.linkedGoalId,
            linkedDebtId: _f.linkedDebtId,
          ),
          loadOpenProjects(getIt<ItemRepository>(), selectedId: _f.parentId),
        ).wait;
    if (!mounted) return;
    setState(() => _f..applySnapshot(finance)..projects = projects);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _gtdContextController.dispose();
    _waitingForController.dispose();
    super.dispose();
  }

  static String? _textOf(TextEditingController field) {
    final text = field.text.trim();
    return text.isEmpty ? null : text;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final item = buildFormItem(
      isEditing: _isEditing,
      original: widget.item,
      fields: _f,
      title: _titleController.text.trim(),
      description: _textOf(_descriptionController),
      gtdContext: _textOf(_gtdContextController),
      waitingFor: _textOf(_waitingForController),
      now: DateTime.now(),
    );
    final cubit = context.read<TaskListCubit>();
    final ok = await (_isEditing ? cubit.updateItem : cubit.createItem)(item);
    if (!mounted) return;
    ok ? Navigator.of(context).pop() : showTaskSaveFailure(context);
  }

  Future<void> _openGtdGuide() async {
    final result = await showGtdGuide(context);
    if (result == null || !mounted) return;
    final v = applyGtdResult(
      result,
      currentDescription: _descriptionController.text,
    );
    setState(() {
      if (v.title.isNotEmpty) _titleController.text = v.title;
      if (v.description != null) _descriptionController.text = v.description!;
      if (v.waitingFor != null) _waitingForController.text = v.waitingFor!;
      if (v.gtdContext != null) _gtdContextController.text = v.gtdContext!;
      _f.applyGtd(v);
    });
    // The guide ends in "Save task".
    await _save();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? l10n.taskFormTitleEdit : l10n.taskFormTitleCreate,
        ),
      ),
      body: Form(
        key: _formKey,
        child: TaskFormFields(
          model: _f,
          onModelChanged: (mutate) => setState(() => mutate(_f)),
          titleController: _titleController,
          descriptionController: _descriptionController,
          gtdContextController: _gtdContextController,
          waitingForController: _waitingForController,
          isEditing: _isEditing,
          onOpenGtdGuide: _openGtdGuide,
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(14, 8, 14, 14),
        child: FilledButton(onPressed: _save, child: Text(l10n.saveButton)),
      ),
    );
  }
}
