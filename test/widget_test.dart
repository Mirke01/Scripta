import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/views/intro_scene_view.dart';
import 'package:scripta/views/scene_one_view.dart';
import 'package:scripta/views/scene_two_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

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
    expect(find.text('Pogledaj sebe'), findsOneWidget);
    expect(find.text('Pregledaj leš kod zida'), findsNothing);
    expect(find.text('Pregledaj leš kod vrata'), findsNothing);
  });

  testWidgets('scene one ignores saved progress unless requested', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'chapter_game_state_mp_ch1': '{"lookedAtSelf":true,"roomSearched":true}',
    });

    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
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

    expect(find.text('Look at yourself'), findsOneWidget);
    expect(find.text('Inspect the corpse by the wall'), findsNothing);
    expect(find.text('Inspect the corpse by the door'), findsNothing);
    expect(find.textContaining('Two bodies. Two dead.'), findsNothing);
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
  testWidgets('scene one can navigate to scene two', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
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

    expect(find.text('Inspect the corpse by the wall'), findsNothing);
    expect(find.text('Inspect the corpse by the door'), findsNothing);
    expect(find.textContaining('Two bodies. Two dead.'), findsNothing);

    final searchRoom = find.text('Search the room');
    await tester.ensureVisible(searchRoom);
    await tester.tap(searchRoom);
    await tester.pump();

    expect(find.textContaining('Two bodies. Two dead.'), findsOneWidget);

    final inspectWallCorpse = find.text('Inspect the corpse by the wall');
    await tester.ensureVisible(inspectWallCorpse);
    await tester.tap(inspectWallCorpse);
    await tester.pumpAndSettle();

    expect(find.text('Scene 2 - The corpse by the wall'), findsWidgets);
    expect(find.text('Search the coat'), findsOneWidget);
  });

  testWidgets('scene two coat search unlocks letter reading', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: SceneTwoView(),
      ),
    );

    final searchCoat = find.text('Search the coat');
    await tester.ensureVisible(searchCoat);
    await tester.tap(searchCoat);
    await tester.pump();

    expect(find.textContaining('A letter. Opened many times.'), findsOneWidget);
    expect(find.text('Read the letter'), findsOneWidget);
  });
}
