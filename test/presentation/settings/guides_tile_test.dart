import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/help/guide_opener.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/settings/widgets/guides_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Opener implements GuideOpener {
  bool works = true;
  final List<bool> calls = [];

  @override
  Future<bool> open({required bool portuguese}) async {
    calls.add(portuguese);
    return works;
  }
}

void main() {
  late _Opener opener;
  setUp(() => getIt.registerSingleton<GuideOpener>(opener = _Opener()));
  tearDown(getIt.reset);

  Future<void> tapIn(WidgetTester tester, Locale locale) async {
    await tester.pumpWidget(
      MaterialApp(
        key: UniqueKey(),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: GuidesTile()),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();
  }

  testWidgets('opens the guides in the language of the app', (tester) async {
    await tapIn(tester, const Locale('pt', 'BR'));
    await tapIn(tester, const Locale('en'));
    expect(opener.calls, [true, false]);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('says so when there is no browser', (tester) async {
    opener.works = false;
    await tapIn(tester, const Locale('pt', 'BR'));
    expect(find.text('Não foi possível abrir o navegador'), findsOneWidget);
  });
}
