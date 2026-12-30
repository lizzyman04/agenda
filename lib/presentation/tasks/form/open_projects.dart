import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';

/// A project a task can belong to, and how many of its tasks are done.
typedef OpenProject = ({Item project, int done, int total});

/// The projects still open, the nearest deadline first. The one with
/// [selectedId] is included even when completed.
Future<List<OpenProject>> loadOpenProjects(
  ItemRepository items, {
  int? selectedId,
}) async {
  final found = await items.getItemsByType(ItemType.project);
  if (found is! Success<List<Item>>) return const [];
  final projects =
      found.value.where((p) => !p.isCompleted || p.id == selectedId).toList()
        ..sort((a, b) {
          final (x, y) = (a.dueDate, b.dueDate);
          if (x != null && y != null && x != y) return x.compareTo(y);
          if ((x == null) != (y == null)) return x == null ? 1 : -1;
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        });
  return Future.wait([
    for (final project in projects)
      items.getSubtaskCounts(project.id).then((counts) {
        final (done, total) =
            counts is Success<(int, int)> ? counts.value : (0, 0);
        return (project: project, done: done, total: total);
      }),
  ]);
}
