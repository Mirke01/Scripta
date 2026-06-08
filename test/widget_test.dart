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
}
