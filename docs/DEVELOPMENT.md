# Development

## Commands

| Task | Command |
|------|---------|
| Run | `flutter run` |
| Analyze | `flutter analyze --no-fatal-infos --fatal-warnings` |
| Check the house rules | `dart run tool/check_architecture.dart` |
| Test | `flutter test --no-pub` |
| Generate Isar and DI code | `dart run build_runner build --delete-conflicting-outputs` |
| Generate translations | `flutter gen-l10n` |

Commit generated files together with the change that caused them, and never edit
them by hand. Format only the files you touch: `dart format <files>`.

## Adding a feature

Work from the inside out. The transactions feature is a good model.

1. **Domain** (`lib/domain/finance/transaction/`): the entity and the
   repository interface, in pure Dart.
2. **Data** (`lib/data/finance/transaction/`): the `@Collection` model, a DAO
   and a mapper. Run `build_runner`. A new collection also needs a schema
   version, a `MigrationRunner` case and an entry in `lib/main.dart`.
3. **Infrastructure** (`lib/infrastructure/finance/`): the implementation, with
   `@LazySingleton(as: TransactionRepository)`. Register the DAO and the mapper
   in the module in `lib/config/di/`.
4. **Application** (`lib/application/finance/transaction/`): an `@injectable`
   cubit and a sealed state.
5. **Presentation** (`lib/presentation/finance/`): screens in `screens/`,
   widgets in `widgets/`.

If the data belongs in a backup, add it to `lib/data/backup/` too. Add or update
the README of each folder you touch, and write tests for each layer.

## Results and failures

Anything that can fail returns `Result<T>`:

```dart
AsyncResult<List<Item>> getItems() async {
  try {
    final items = await _dao.getAll();
    return Success(items.map(_mapper.toDomain).toList());
  } catch (e) {
    return Err(DatabaseFailure(e.toString()));
  }
}

switch (await repository.getItems()) {
  case Success(:final value):
    emit(TaskListLoaded(value));
  case Err(:final failure):
    emit(TaskListError(failure.message));
}
```

## Translations

1. Add the key to `lib/config/l10n/app_pt_BR.arb`, the template.
2. Add it to `app_pt.arb` and `app_en.arb`. A test checks that the keys match.
3. Run `flutter gen-l10n`.
4. Use it with `AppLocalizations.of(context).yourKey`.

## Injectable annotations

| Annotation | Use it for |
|------------|------------|
| `@injectable` | Cubits: a new one each time |
| `@LazySingleton(as: Interface)` | Repository implementations |
| `@module` | Objects built by hand, such as DAOs and plugins |
| `@preResolve` | Async objects needed at startup |

## Signing a release

Google Play needs a build signed with the upload key. Create it once, outside
the project folder:

```bash
keytool -genkeypair -v -keystore ~/agenda-upload.jks -alias upload \
  -keyalg RSA -keysize 4096 -validity 10000
```

Then write `android/key.properties`, which git ignores:

```properties
storeFile=/home/you/agenda-upload.jks
storePassword=...
keyAlias=upload
keyPassword=...
```

`flutter build appbundle --release` now signs with that key. Without the file,
release builds use the debug key and only serve for testing. Keep a copy of the
key and its password somewhere safe, and never commit them.
