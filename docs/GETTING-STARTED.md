# Getting Started

## Prerequisites

| Tool | Version |
|------|---------|
| Flutter | 3.38.1 or newer; CI uses 3.41.4 |
| Dart | 3.7.0 or newer, included with Flutter |
| Android | Android SDK and JDK 17 |
| iOS | macOS with Xcode and CocoaPods |

Run `flutter doctor` and fix what it reports before going on.

## Install and run

```bash
git clone https://github.com/lizzyman04/agenda.git
cd agenda
flutter pub get
flutter run
```

Generated code is committed, so no extra step is needed. After changing an
annotated class or a translation, see [Development](DEVELOPMENT.md).

On first launch the app shows a short privacy statement and then opens on
Tarefas. The database starts with 13 transaction categories. The interface is
in Portuguese; change it to English in Settings.

## Check your setup

```bash
flutter analyze --no-fatal-infos
flutter test --no-pub
```

The first test run downloads the Isar Core library, so it needs a connection
once.

## Common problems

| Problem | Fix |
|---------|-----|
| `build_runner` reports conflicting outputs | `dart run build_runner build --delete-conflicting-outputs` |
| `app_localizations.dart` not found | `flutter gen-l10n` |
| Android licenses not accepted | `flutter doctor --android-licenses` |
| Pod install fails on iOS | `cd ios && pod install --repo-update` |
| Gradle reports a Java version error | Point `JAVA_HOME` to JDK 17 |
