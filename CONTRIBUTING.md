# Contributing to AGENDA

Issues, ideas and pull requests are welcome. By taking part you agree to the
[Code of Conduct](CODE_OF_CONDUCT.md).

- **Bug:** [open an issue](https://github.com/lizzyman04/agenda/issues) with the
  steps, what you expected, what happened, your device and its system version
- **Idea:** open an issue that describes the problem, not only the solution
- **Question:** start a [discussion](https://github.com/lizzyman04/agenda/discussions)
  or write to **agenda@lizzyman04.com**
- **Security problem:** follow [SECURITY.md](SECURITY.md), not a public issue

## Fixed rules

1. No data leaves the device: no analytics, crash reporting, cloud sync or
   network package
2. Every feature works offline
3. The stack is Flutter, `isar_community`, BLoC/Cubit and GetIt
4. Android and iOS only
5. Code, comments and commits in English; UI text in Portuguese (Brazil) and
   English, through the ARB files

The code rules are in [Architecture](docs/ARCHITECTURE.md#house-rules).

## Pull requests

1. Branch from `main`.
2. Make the change, with tests. A bug fix needs a test that fails without it.
3. Check it:

   ```bash
   flutter analyze --no-fatal-infos --fatal-warnings
   dart run tool/check_architecture.dart
   flutter test --no-pub
   ```

4. Use [Conventional Commits](https://www.conventionalcommits.org/), for example
   `fix(finance): keep paused payments in the list`.
5. In the pull request, describe the problem, the solution and how you tested it.

See [Development](docs/DEVELOPMENT.md) for code generation and
[Testing](docs/TESTING.md) for test patterns.
