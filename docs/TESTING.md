# Testing

## Running tests

```bash
flutter test --no-pub                         # everything
flutter test --no-pub test/application/       # one folder
flutter test --no-pub --coverage              # writes coverage/lcov.info
```

`test/` mirrors `lib/`. `test/support/` has the shared helpers, and `test/tool/`
tests the architecture guard.

## Which test to write

| Testing | Use |
|---------|-----|
| Rules in `domain` | Plain `test()` |
| A cubit | `blocTest()`, with repositories mocked by `mocktail` |
| A DAO query | A real database with `IsarTestHarness` |
| A screen | `testWidgets()` with a `MockCubit` |

A bug fix comes with a test that fails without the fix.

## Cubits

```dart
class MockItemRepository extends Mock implements ItemRepository {}

class FakeItem extends Fake implements Item {}

setUpAll(() => registerFallbackValue(FakeItem()));

blocTest<TaskListCubit, TaskListState>(
  'shows an error when loading fails',
  build: () => TaskListCubit(repository),
  act: (cubit) => cubit.start(),
  expect: () => [isA<TaskListError>()],
);
```

Register a fallback for every type used with `any()` or `captureAny()`. Use
fixed dates such as `DateTime(2026)`, never `DateTime.now()`.

## Real database

A mocked DAO never runs its query, so sorting, filters and limits need a real
Isar. `test/support/isar_test_harness.dart` opens one in a temporary folder and
removes it on `close()`.

The harness downloads Isar Core on first use. That download is not safe in
parallel, so CI fetches it first:

```bash
flutter test --no-pub -j 1 test/support/_warm_isar_core_test.dart
```

Keep it a `flutter test` command: `dart run` stores the library elsewhere.

## Widgets

- Wrap the screen in a `MaterialApp` with the `AppLocalizations` delegates
- Stub `cubit.state` and call `whenListen` for `MockCubit`
- If the screen uses `getIt`, register the mocks in `setUp` and call
  `GetIt.instance.reset()` in `tearDown`
- Never call `pumpAndSettle` with a focused text field: the cursor blinks
  forever. Pump a fixed duration instead
- Default test fonts are wider than real ones. To check whether text fits, load
  the font in `test/support/fonts/`

## Checks on a phone

Notifications, biometrics and the app switcher need a real device. The pending
checks are in `04-UAT.md` and `05-UAT.md` under `.planning/phases/`.
