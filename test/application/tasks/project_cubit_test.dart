import 'dart:async';

import 'package:agenda/application/tasks/project/project_cubit.dart';
import 'package:agenda/application/tasks/project/project_state.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockItemRepository extends Mock implements ItemRepository {}

class FakeItem extends Fake implements Item {}

Item makeProject({int id = 10}) {
  final now = DateTime(2026);
  return Item(
    id: id,
    type: ItemType.project,
    title: 'Project',
    createdAt: now,
    updatedAt: now,
  );
}

Item makeSubtask({int id = 1, int parentId = 10, bool completed = false}) {
  final now = DateTime(2026);
  return Item(
    id: id,
    type: ItemType.subtask,
    title: 'Subtask $id',
    parentId: parentId,
    isCompleted: completed,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  late MockItemRepository repository;

  setUpAll(() {
    registerFallbackValue(FakeItem());
  });

  setUp(() {
    repository = MockItemRepository();
    when(
      () => repository.watchChanges(),
    ).thenAnswer((_) => const Stream<void>.empty());
  });

  group('ProjectCubit', () {
    test('initial state is ProjectInitial', () {
      expect(
        ProjectCubit(repository).state,
        const ProjectInitial(),
      );
    });

    blocTest<ProjectCubit, ProjectState>(
      'loadProject() emits ProjectLoaded with correct subtask list and rollup',
      build: () {
        final project = makeProject();
        final subtasks = [
          makeSubtask(completed: true),
          makeSubtask(id: 2),
        ];
        when(() => repository.getItem(10))
            .thenAnswer((_) async => Success<Item>(project));
        when(() => repository.getSubtaskCounts(10))
            .thenAnswer((_) async => const Success<(int, int)>((1, 2)));
        when(() => repository.getSubtasks(10))
            .thenAnswer((_) async => Success<List<Item>>(subtasks));
        return ProjectCubit(repository);
      },
      act: (cubit) => cubit.loadProject(10),
      expect: () => [
        const ProjectLoading(),
        isA<ProjectLoaded>()
            .having((s) => s.subtasks.length, 'subtasks.length', 2)
            .having((s) => s.completedCount, 'completedCount', 1)
            .having((s) => s.totalCount, 'totalCount', 2),
      ],
    );



    test('follows changes and keeps the page while it reads', () async {
      final changes = StreamController<void>.broadcast();
      addTearDown(changes.close);
      when(() => repository.watchChanges()).thenAnswer((_) => changes.stream);
      when(
        () => repository.getItem(10),
      ).thenAnswer((_) async => Success<Item>(makeProject()));
      when(
        () => repository.getSubtaskCounts(10),
      ).thenAnswer((_) async => const Success<(int, int)>((0, 0)));
      when(
        () => repository.getSubtasks(10),
      ).thenAnswer((_) async => const Success<List<Item>>([]));
      final cubit = ProjectCubit(repository);
      addTearDown(cubit.close);
      await cubit.loadProject(10);
      final states = <ProjectState>[];
      cubit.stream.listen(states.add);

      when(() => repository.getItem(10)).thenAnswer(
        (_) async => Success<Item>(makeProject().copyWith(title: 'Renamed')),
      );
      changes.add(null);
      await pumpEventQueue();

      expect(states, hasLength(1));
      expect((states.single as ProjectLoaded).project.title, 'Renamed');
    });


    blocTest<ProjectCubit, ProjectState>(
      'deleteSubtask() calls repository.softDelete and refreshes rollup',
      build: () {
        final project = makeProject();
        when(() => repository.getItem(10))
            .thenAnswer((_) async => Success<Item>(project));
        when(() => repository.getSubtaskCounts(10))
            .thenAnswer((_) async => const Success<(int, int)>((0, 0)));
        when(() => repository.getSubtasks(10))
            .thenAnswer((_) async => const Success<List<Item>>([]));
        when(() => repository.softDelete(any()))
            .thenAnswer((_) async => Success<Item>(makeSubtask()));
        return ProjectCubit(repository);
      },
      act: (cubit) async {
        await cubit.loadProject(10);
        await cubit.deleteSubtask(1);
      },
      verify: (_) {
        verify(() => repository.softDelete(1)).called(1);
        verify(() => repository.getSubtaskCounts(10)).called(greaterThan(1));
      },
    );
  });
}
