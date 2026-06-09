import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/views/intro_scene_view.dart';
import 'package:scripta/views/scene_one_view.dart';

void main() {
  testWidgets('intro scene uses the selected locale', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('sr'),
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: IntroSceneView(),
      ),
    );

    expect(find.text('Prolog'), findsWidgets);
    expect(
      find.textContaining(
        'Postoje mesta koja dugo ne priznaju da se nešto promenilo.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('scene one uses the selected locale', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('sr'),
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: SceneOneView(),
      ),
    );

    expect(find.text('Scena 1 - Buđenje u donjoj sobi'), findsWidgets);
    expect(find.textContaining('Budiš se na kamenu.'), findsOneWidget);
  });

  testWidgets('scene one choices update the scene state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('sr'),
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: SceneOneView(),
      ),
    );

    final lookAtSelf = find.text('Pogledaj sebe');
    await tester.ensureVisible(lookAtSelf);
    await tester.tap(lookAtSelf);
    await tester.pump();

    expect(find.text('Pogledaj sebe'), findsNothing);
    expect(find.textContaining('Možda nisi samo žrtva.'), findsOneWidget);

    final searchRoom = find.text('Pretraži prostoriju');
    await tester.ensureVisible(searchRoom);
    await tester.tap(searchRoom);
    await tester.pump();

    expect(find.text('Pregledaj leš kod zida'), findsOneWidget);
    expect(find.text('Pregledaj leš kod vrata'), findsOneWidget);
  });
}
