import 'package:agenda/presentation/tasks/form/task_form_fields_model.dart';
import 'package:agenda/presentation/tasks/form/task_form_pickers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the keyboard stays closed after picking a time', (tester) async {
    final model = TaskFormFieldsModel.fromItem(null)..dueDate = DateTime(2026, 3, 10);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              const TextField(autofocus: true),
              Builder(
                builder: (context) => TextButton(
                  onPressed: () => pickTaskDueTime(
                    context: context,
                    model: model,
                    mutator: (change) => change(model),
                  ),
                  child: const Text('time'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tap(find.text('time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(model.dueTime, isNotNull);
    expect(tester.testTextInput.isVisible, isFalse);
  });
}
