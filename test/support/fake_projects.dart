import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:mocktail/mocktail.dart';

class _Items extends Mock implements ItemRepository {}

/// An open project, or a completed one.
Item fakeProject(int id, String title, {DateTime? due, bool done = false}) =>
    Item(
      id: id,
      type: ItemType.project,
      title: title,
      dueDate: due,
      isCompleted: done,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

/// A repository that only knows [projects], each with 1 of 3 tasks done.
ItemRepository fakeProjects([List<Item> projects = const []]) {
  registerFallbackValue(ItemType.project);
  final items = _Items();
  when(
    () => items.getItemsByType(any()),
  ).thenAnswer((_) async => Success(projects));
  when(
    () => items.getSubtaskCounts(any()),
  ).thenAnswer((_) async => const Success((1, 3)));
  when(() => items.getItem(any())).thenAnswer(
    (call) async => Success(
      projects.firstWhere(
        (p) => p.id == call.positionalArguments.first,
        orElse: () => fakeProject(0, 'Projeto'),
      ),
    ),
  );
  return items;
}
