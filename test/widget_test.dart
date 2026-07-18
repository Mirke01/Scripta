import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/l10n/app_localizations_en.dart';
import 'package:scripta/l10n/app_localizations_sr.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/models/narrative_choice_history_group.dart';
import 'package:scripta/models/narrative_history_localizer.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/mp_chapter1_views/game_over_view.dart';
import 'package:scripta/views/mp_chapter1_views/intro_scene_view.dart';
import 'package:scripta/views/mp_chapter1_views/mp_travel_view.dart';
import 'package:scripta/views/mp_chapter1_views/mp_story_flags.dart';
import 'package:scripta/views/mp_chapter1_views/scene_five_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_four_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_one_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_seven_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_eight_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_six_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_three_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_two_view.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(NarrativeHistoryLocalizer.ensureInitialized);

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('MP chapter one progress follows completed state, not scene order', () {
    const initialState = GameState.initial();
    final sceneThreeFirstState = initialState.copyWith(
      roomSearched: true,
      doorCorpseHandOpened: true,
    );
    final sceneTwoAfterSceneThreeState = sceneThreeFirstState.copyWith(
      wallCorpseCoatSearched: true,
    );

    final initialProgress = calculateMpChapterOneProgress(initialState);
    final sceneThreeFirstProgress = calculateMpChapterOneProgress(
      sceneThreeFirstState,
    );
    final sceneTwoAfterSceneThreeProgress = calculateMpChapterOneProgress(
      sceneTwoAfterSceneThreeState,
    );

    expect(initialProgress, 0);
    expect(sceneThreeFirstProgress, greaterThan(initialProgress));
    expect(
      sceneTwoAfterSceneThreeProgress,
      greaterThan(sceneThreeFirstProgress),
    );
  });

  test(
    'local storage keeps autosave separate from manual save slots',
    () async {
      await LocalStorageService.startNewGameSlot(2);

      final autosave = GameSaveSnapshot(
        gameSlot: 2,
        chapterId: 'mp_ch1',
        routeName: '/sceneOne/',
        progress: 0.25,
        gameState: const GameState(lookedAtSelf: true),
        savedAt: DateTime(2026, 6, 13, 12),
        isAutosave: true,
      );

      await LocalStorageService.saveChapterAutosave(autosave);
      final manualPreviewBeforeSave =
          await LocalStorageService.getLatestManualSaveSnapshotForGameSlot(2);

      await LocalStorageService.saveManualGame(3, autosave);

      final activeSlot = await LocalStorageService.getActiveGameSlot();
      final restoredAutosave =
          await LocalStorageService.getChapterAutosaveSnapshot(2, 'mp_ch1');
      final manualSaves = await LocalStorageService.getManualSaveSnapshots(2);
      final latestSnapshot =
          await LocalStorageService.getLatestSnapshotForGameSlot(2);
      final manualPreviewAfterSave =
          await LocalStorageService.getLatestManualSaveSnapshotForGameSlot(2);

      expect(activeSlot, 2);
      expect(restoredAutosave?.isAutosave, isTrue);
      expect(restoredAutosave?.manualSaveSlot, isNull);
      expect(manualPreviewBeforeSave, isNull);
      expect(manualSaves, hasLength(LocalStorageService.manualSaveSlotCount));
      expect(manualSaves[2]?.isAutosave, isFalse);
      expect(manualSaves[2]?.manualSaveSlot, 3);
      expect(latestSnapshot, isNotNull);
      expect(manualPreviewAfterSave, isNotNull);
      expect(manualPreviewAfterSave?.isAutosave, isFalse);
    },
  );

  test(
    'local storage deletes one manual save without touching others',
    () async {
      await LocalStorageService.startNewGameSlot(2);

      final autosave = GameSaveSnapshot(
        gameSlot: 2,
        chapterId: 'mp_ch1',
        routeName: '/sceneOne/',
        progress: 0.25,
        gameState: const GameState(roomSearched: true),
        savedAt: DateTime(2026, 6, 13, 12),
        isAutosave: true,
      );
      final laterSave = autosave.copyWith(
        progress: 0.5,
        savedAt: DateTime(2026, 6, 13, 13),
      );

      await LocalStorageService.saveChapterAutosave(autosave);
      await LocalStorageService.saveManualGame(1, autosave);
      await LocalStorageService.saveManualGame(2, laterSave);

      await LocalStorageService.deleteManualSave(2, 1);

      final deletedManualSave = await LocalStorageService.getManualSaveSnapshot(
        2,
        1,
      );
      final remainingManualSave =
          await LocalStorageService.getManualSaveSnapshot(2, 2);
      final remainingAutosave =
          await LocalStorageService.getChapterAutosaveSnapshot(2, 'mp_ch1');

      expect(deletedManualSave, isNull);
      expect(remainingManualSave?.manualSaveSlot, 2);
      expect(remainingManualSave?.progress, 0.5);
      expect(remainingAutosave?.isAutosave, isTrue);
      expect(remainingAutosave?.progress, 0.25);
    },
  );

  test(
    'local storage requires deleting a game slot before reusing it',
    () async {
      await LocalStorageService.startNewGameSlot(1);

      final firstSnapshot = GameSaveSnapshot(
        gameSlot: 1,
        chapterId: 'mp_ch1',
        routeName: '/sceneOne/',
        progress: 0.4,
        gameState: const GameState(roomSearched: true),
        savedAt: DateTime(2026, 6, 13, 12),
        isAutosave: true,
      );
      await LocalStorageService.saveChapterAutosave(firstSnapshot);

      await LocalStorageService.startNewGameSlot(1);
      final snapshotAfterBlockedReuse =
          await LocalStorageService.getChapterAutosaveSnapshot(1, 'mp_ch1');

      await LocalStorageService.deleteGameSlot(1);
      final snapshotAfterDelete =
          await LocalStorageService.getChapterAutosaveSnapshot(1, 'mp_ch1');

      await LocalStorageService.startNewGameSlot(1);
      final activeSlot = await LocalStorageService.getActiveGameSlot();

      expect(snapshotAfterBlockedReuse?.progress, 0.4);
      expect(snapshotAfterDelete, isNull);
      expect(activeSlot, 1);
    },
  );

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

  testWidgets('scene history follows a language change during play', (
    WidgetTester tester,
  ) async {
    final appKey = GlobalKey<_LocaleSwitchTestAppState>();
    final english = AppLocalizationsEn();
    final serbian = AppLocalizationsSr();

    await tester.pumpWidget(_LocaleSwitchTestApp(key: appKey));

    final searchRoom = find.text(serbian.sceneOneChoiceSearchRoom);
    await tester.ensureVisible(searchRoom);
    await tester.tap(searchRoom);
    await tester.pump();

    expect(
      find.textContaining(serbian.sceneOneSearchRoomFirstOutput),
      findsOneWidget,
    );

    appKey.currentState!.changeLocale(const Locale('en'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining(english.sceneOneSearchRoomFirstOutput),
      findsOneWidget,
    );
    expect(
      find.textContaining(serbian.sceneOneSearchRoomFirstOutput),
      findsNothing,
    );

    final previousChoices = find.text(english.previousChoicesButton);
    await tester.ensureVisible(previousChoices);
    await tester.tap(previousChoices);
    await tester.pumpAndSettle();

    expect(find.text(english.sceneOneChoiceSearchRoom), findsWidgets);
    expect(find.text(serbian.sceneOneChoiceSearchRoom), findsNothing);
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
    expect(find.textContaining('tup, tinjajući bol u boku'), findsOneWidget);

    final searchRoom = find.text('Pretraži prostoriju');
    await tester.ensureVisible(searchRoom);
    await tester.tap(searchRoom);
    await tester.pump();

    expect(find.text('Pregledaj leš kod zida'), findsOneWidget);
    expect(find.text('Pregledaj leš kod vrata'), findsOneWidget);
  });

  testWidgets('previous choices button lists selected choices', (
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

    final lookAtSelf = find.text('Look at yourself');
    await tester.ensureVisible(lookAtSelf);
    await tester.tap(lookAtSelf);
    await tester.pump();

    final previousChoices = find.text('See previous choices');
    expect(previousChoices, findsOneWidget);
    await tester.ensureVisible(previousChoices);
    await tester.tap(previousChoices);
    await tester.pumpAndSettle();

    expect(find.text('Previous choices'), findsOneWidget);
    expect(find.text('Scene 1 - Awakening in the lower room'), findsWidgets);
    expect(find.text('Look at yourself'), findsOneWidget);
  });

  testWidgets('previous choices pauses and resets narrative auto scroll', (
    WidgetTester tester,
  ) async {
    final longBody = List.generate(
      80,
      (index) => 'Narrative line $index',
    ).join('\n');

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: NarrativeSceneView(
          title: 'Long scene',
          body: longBody,
          previousChoiceGroups: const [
            NarrativeChoiceHistoryGroup(
              sceneTitle: 'Scene 1',
              choices: ['Look at yourself'],
            ),
          ],
        ),
      ),
    );
    await tester.pump();

    final scrollView = tester.widget<SingleChildScrollView>(
      find.byType(SingleChildScrollView).first,
    );
    final scrollController = scrollView.controller!;
    expect(scrollController.position.maxScrollExtent, greaterThan(0));

    final previousChoices = find.text('See previous choices');
    await tester.ensureVisible(previousChoices);
    await tester.tap(previousChoices);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('Previous choices'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    expect(scrollController.offset, 0);

    Navigator.of(tester.element(find.byType(NarrativeSceneView))).pop();
    await tester.pumpAndSettle();

    await tester.pump(const Duration(seconds: 5));
    expect(scrollController.offset, 0);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 100));
    expect(scrollController.offset, greaterThan(0));
  });

  testWidgets('new choice output scrolls to the start of appended text', (
    WidgetTester tester,
  ) async {
    final initialBody = List.generate(
      70,
      (index) => 'Initial narrative line $index',
    ).join('\n');
    final appendedOutput = List.generate(
      40,
      (index) => 'Selected choice output line $index',
    ).join('\n');
    var body = initialBody;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: StatefulBuilder(
          builder: (context, setState) {
            return NarrativeSceneView(
              title: 'Long scene',
              body: body,
              choices: [
                NarrativeChoice(
                  label: 'Append output',
                  onSelected: () {
                    setState(() {
                      body = '$initialBody\n\n$appendedOutput';
                    });
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
    await tester.pump();

    final scrollView = tester.widget<SingleChildScrollView>(
      find.byType(SingleChildScrollView).first,
    );
    final scrollController = scrollView.controller!;
    expect(scrollController.offset, 0);

    final appendOutput = find.text('Append output');
    await tester.ensureVisible(appendOutput);
    await tester.tap(appendOutput);
    await tester.pump();
    await tester.pump();

    expect(scrollController.offset, greaterThan(0));
    expect(
      scrollController.offset,
      lessThan(scrollController.position.maxScrollExtent),
    );

    expect(find.byKey(const Key('new-body-start-indicator')), findsOneWidget);
    expect(
      tester
          .widget<AnimatedOpacity>(
            find.byKey(const Key('new-body-start-indicator-opacity')),
          )
          .opacity,
      1,
    );

    await tester.pump(const Duration(seconds: 1));
    expect(
      tester
          .widget<AnimatedOpacity>(
            find.byKey(const Key('new-body-start-indicator-opacity')),
          )
          .opacity,
      1,
    );

    await tester.pump(const Duration(seconds: 1));
    expect(
      tester
          .widget<AnimatedOpacity>(
            find.byKey(const Key('new-body-start-indicator-opacity')),
          )
          .opacity,
      0,
    );

    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byKey(const Key('new-body-start-indicator')), findsNothing);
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

  testWidgets('scene one stops force door attempts after two injuries', (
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

    for (var attempt = 0; attempt < 4; attempt++) {
      final forceDoor = find.text('Try to force the door');
      await tester.ensureVisible(forceDoor);
      await tester.tap(forceDoor);
      await tester.pump();
    }

    expect(find.textContaining('no strength left'), findsOneWidget);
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

  testWidgets('scene two does not offer a separate leave knife choice', (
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

    final searchBoots = find.text('Search the boots');
    await tester.ensureVisible(searchBoots);
    await tester.tap(searchBoots);
    await tester.pump();

    expect(find.text('Take the knife'), findsOneWidget);
    expect(find.text('Leave the knife'), findsNothing);
    expect(find.text('Leave the body'), findsOneWidget);

    final takeKnife = find.text('Take the knife');
    await tester.ensureVisible(takeKnife);
    await tester.tap(takeKnife);
    await tester.pump();

    expect(find.text('Take the knife'), findsNothing);
  });

  testWidgets('keys on the second corpse do not unlock the door', (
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

    final searchRoom = find.text('Search the room');
    await tester.ensureVisible(searchRoom);
    await tester.tap(searchRoom);
    await tester.pump();

    final inspectDoorCorpse = find.text('Inspect the corpse by the door');
    await tester.ensureVisible(inspectDoorCorpse);
    await tester.tap(inspectDoorCorpse);
    await tester.pumpAndSettle();

    expect(find.text('Scene 3 - The corpse by the door'), findsWidgets);

    final openHand = find.text('Open his hand');
    await tester.ensureVisible(openHand);
    await tester.tap(openHand);
    await tester.pump();

    expect(find.textContaining('Keys.'), findsOneWidget);

    final leaveBody = find.text('Leave the body');
    await tester.ensureVisible(leaveBody);
    await tester.tap(leaveBody);
    await tester.pumpAndSettle();

    expect(find.text('Try to unlock the door'), findsNothing);
    expect(find.text('Try to force the door'), findsOneWidget);
  });

  testWidgets('scene history is restored when returning to a scene', (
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

    final searchRoom = find.text('Search the room');
    await tester.ensureVisible(searchRoom);
    await tester.tap(searchRoom);
    await tester.pump();

    final inspectDoorCorpse = find.text('Inspect the corpse by the door');
    await tester.ensureVisible(inspectDoorCorpse);
    await tester.tap(inspectDoorCorpse);
    await tester.pumpAndSettle();

    final openHand = find.text('Open his hand');
    await tester.ensureVisible(openHand);
    await tester.tap(openHand);
    await tester.pump();

    expect(find.textContaining('Keys.'), findsOneWidget);

    final leaveBody = find.text('Leave the body');
    await tester.ensureVisible(leaveBody);
    await tester.tap(leaveBody);
    await tester.pumpAndSettle();

    final inspectDoorCorpseAgain = find.text('Inspect the corpse by the door');
    await tester.ensureVisible(inspectDoorCorpseAgain);
    await tester.tap(inspectDoorCorpseAgain);
    await tester.pumpAndSettle();

    expect(find.textContaining('Keys.'), findsOneWidget);

    final previousChoices = find.text('See previous choices');
    await tester.ensureVisible(previousChoices);
    await tester.tap(previousChoices);
    await tester.pumpAndSettle();

    expect(find.text('Scene 1 - Awakening in the lower room'), findsWidgets);
    expect(find.text('Scene 3 - The corpse by the door'), findsWidgets);
    expect(find.text('Search the room'), findsOneWidget);
    expect(find.text('Inspect the corpse by the door'), findsWidgets);
    expect(find.text('Open his hand'), findsOneWidget);
    expect(find.text('Leave the body'), findsWidgets);
  });

  testWidgets('scene three crafts a lockpick from knife wire and wax', (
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
        home: SceneThreeView(initialGameState: GameState(hasKnife: true)),
      ),
    );

    expect(find.text('Craft a lockpick'), findsNothing);

    final searchBelt = find.text('Search the belt');
    await tester.ensureVisible(searchBelt);
    await tester.tap(searchBelt);
    await tester.pump();

    final craftLockpick = find.text('Craft a lockpick');
    expect(craftLockpick, findsOneWidget);
    await tester.ensureVisible(craftLockpick);
    await tester.tap(craftLockpick);
    await tester.pump();

    expect(
      find.textContaining('It is crude, but it will serve'),
      findsOneWidget,
    );

    final leaveBody = find.text('Leave the body');
    await tester.ensureVisible(leaveBody);
    await tester.tap(leaveBody);
    await tester.pumpAndSettle();

    final pickLock = find.text('Try to pick the lock');
    await tester.ensureVisible(pickLock);
    await tester.tap(pickLock);
    await tester.pump();

    expect(find.textContaining('The lock gives.'), findsOneWidget);
    expect(find.textContaining('the crude lockpick snaps'), findsOneWidget);
    expect(find.text('Go outside'), findsOneWidget);
    expect(find.text('Try to pick the lock'), findsNothing);

    final scene = tester.widget<NarrativeSceneView>(
      find.byType(NarrativeSceneView),
    );
    expect(scene.saveGameData?.gameState?.doorOpened, isTrue);
    expect(scene.saveGameData?.gameState?.hasBobbyPin, isFalse);
  });

  testWidgets('player can choose the lockpick while carrying a valid key', (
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
        home: SceneOneView(
          initialGameState: GameState(
            hasKey: true,
            hasStrangeThinKey: true,
            hasBobbyPin: true,
          ),
        ),
      ),
    );

    expect(find.text('Try to unlock the door'), findsOneWidget);
    final pickLock = find.text('Try to pick the lock');
    expect(pickLock, findsOneWidget);

    await tester.ensureVisible(pickLock);
    await tester.tap(pickLock);
    await tester.pump();

    expect(find.textContaining('the crude lockpick snaps'), findsOneWidget);
    expect(find.textContaining('The door unlocks.'), findsNothing);

    final scene = tester.widget<NarrativeSceneView>(
      find.byType(NarrativeSceneView),
    );
    expect(scene.saveGameData?.gameState?.doorOpened, isTrue);
    expect(scene.saveGameData?.gameState?.hasBobbyPin, isFalse);
    expect(scene.saveGameData?.gameState?.hasKey, isTrue);
  });

  testWidgets('stale generic key flag does not offer door unlocking', (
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
        home: SceneOneView(
          initialGameState: GameState(hasKey: true, hasBobbyPin: true),
        ),
      ),
    );

    expect(find.text('Try to unlock the door'), findsNothing);
    expect(find.text('Try to pick the lock'), findsOneWidget);
  });

  testWidgets('lockpick crafting is available outside scene three', (
    WidgetTester tester,
  ) async {
    const craftReadyState = GameState(
      hasKnife: true,
      hasBentWire: true,
      hasDarkWax: true,
    );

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
        home: SceneOneView(initialGameState: craftReadyState),
      ),
    );

    final sceneOneCraft = find.text('Craft a lockpick');
    expect(sceneOneCraft, findsOneWidget);
    await tester.ensureVisible(sceneOneCraft);
    await tester.tap(sceneOneCraft);
    await tester.pump();

    expect(
      find.textContaining('It is crude, but it will serve'),
      findsOneWidget,
    );
    expect(find.text('Craft a lockpick'), findsNothing);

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
        home: SceneTwoView(initialGameState: craftReadyState),
      ),
    );

    expect(find.text('Craft a lockpick'), findsOneWidget);
  });

  testWidgets('scene one can navigate to scene four after potion reveal', (
    WidgetTester tester,
  ) async {
    const thirdBodyReadyState = GameState(
      roomSearched: true,
      potionIngested: true,
      thirdBodyRevealed: true,
    );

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
        home: SceneOneView(initialGameState: thirdBodyReadyState),
      ),
    );

    final inspectThirdCorpse = find.text('Inspect the corpse under the table');
    await tester.ensureVisible(inspectThirdCorpse);
    await tester.tap(inspectThirdCorpse);
    await tester.pumpAndSettle();

    expect(find.text('Scene 4 - The body under the table'), findsWidgets);
    expect(find.text('Inspect her hands'), findsOneWidget);
    expect(find.text('Inspect the belt and pouch'), findsOneWidget);
  });

  testWidgets('scene four hand search unlocks the cloth clue', (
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
        home: SceneFourView(),
      ),
    );

    final inspectHands = find.text('Inspect her hands');
    await tester.ensureVisible(inspectHands);
    await tester.tap(inspectHands);
    await tester.pump();

    expect(find.text('Take the piece of cloth from her hand'), findsOneWidget);

    final takeCloth = find.text('Take the piece of cloth from her hand');
    await tester.ensureVisible(takeCloth);
    await tester.tap(takeCloth);
    await tester.pump();

    expect(find.textContaining('It is not the well.'), findsOneWidget);
  });

  testWidgets(
    'scene five entry asks identity once and uses dialogue to inspect',
    (WidgetTester tester) async {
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
          home: SceneFiveView(),
        ),
      );

      expect(find.text('Scene 5 - The guard and the child'), findsWidgets);
      expect(find.textContaining('Who are you?'), findsOneWidget);
      expect(find.text('“I do not know.”'), findsOneWidget);
      expect(find.text('“I woke up below.”'), findsOneWidget);

      final dontKnow = find.text('“I do not know.”');
      await tester.ensureVisible(dontKnow);
      await tester.tap(dontKnow);
      await tester.pump();

      expect(find.text('“I do not know.”'), findsNothing);
      expect(find.text('“I woke up below.”'), findsNothing);

      final askChild = find.text('“What did the child do?”');
      await tester.ensureVisible(askChild);
      await tester.tap(askChild);
      await tester.pump();

      expect(find.text('Look at the child\'s hand'), findsOneWidget);
    },
  );

  testWidgets('scene five forced entry removes observation', (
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
        home: SceneFiveView(
          initialGameState: GameState(doorOpenedByForce: true),
        ),
      ),
    );

    expect(find.textContaining('You made too much noise.'), findsOneWidget);
    expect(find.text('Stay silent and observe'), findsNothing);
  });

  testWidgets('scene five ointment clue can save Una nonviolently', (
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
        home: SceneFiveView(
          initialGameState: GameState(hasElanorOintment: true),
        ),
      ),
    );

    final askChild = find.text('“What did the child do?”');
    await tester.ensureVisible(askChild);
    await tester.tap(askChild);
    await tester.pump();

    final inspectHand = find.text('Look at the child\'s hand');
    await tester.ensureVisible(inspectHand);
    await tester.tap(inspectHand);
    await tester.pump();

    final proveOintment = find.text('“That is not sickness. It is salve.”');
    await tester.ensureVisible(proveOintment);
    await tester.tap(proveOintment);
    await tester.pump();

    expect(find.text('Try to calm him'), findsOneWidget);

    final calmGuard = find.text('Try to calm him');
    await tester.ensureVisible(calmGuard);
    await tester.tap(calmGuard);
    await tester.pump();

    expect(
      find.textContaining('The guard slowly lowers the knife.'),
      findsOneWidget,
    );
  });

  testWidgets(
    'scene five successful attack leaves only guard outcome choices',
    (WidgetTester tester) async {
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
          home: SceneFiveView(
            initialGameState: GameState(
              hasKnife: true,
              potionIngested: true,
              bandageApplied: true,
              sceneFiveKnifeDrawn: true,
              sceneFiveKnifeDrawnOnce: true,
            ),
          ),
        ),
      );

      final attackGuard = find.text('Attack the guard');
      await tester.ensureVisible(attackGuard);
      await tester.tap(attackGuard);
      await tester.pump();

      expect(find.text('Spare the guard'), findsOneWidget);
      expect(find.text('Kill the guard'), findsOneWidget);
      expect(find.text('Take his weapon and leave him'), findsOneWidget);
      expect(find.text('Help the guard'), findsNothing);

      final spareGuard = find.text('Spare the guard');
      await tester.ensureVisible(spareGuard);
      await tester.tap(spareGuard);
      await tester.pump();

      expect(find.text('Ask Una about the nearby roads'), findsOneWidget);
      expect(find.text('Take Una with you'), findsNothing);
    },
  );

  testWidgets('a fatal choice opens the game over actions', (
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
        home: SceneFiveView(
          initialGameState: GameState(sceneFiveKnifeDrawn: true),
        ),
      ),
    );

    final attackGuard = find.text('Attack the guard');
    await tester.ensureVisible(attackGuard);
    await tester.tap(attackGuard);
    await tester.pumpAndSettle();

    expect(find.text('Game Over'), findsWidgets);
    expect(
      find.textContaining('His knife finds the weak place'),
      findsOneWidget,
    );
    expect(find.text('Reload last save'), findsOneWidget);
    expect(find.text('Start over'), findsOneWidget);
    expect(find.text('Quit'), findsWidgets);
  });

  testWidgets('game over reloads the newest autosave or manual save', (
    WidgetTester tester,
  ) async {
    await LocalStorageService.startNewGameSlot(1);
    await LocalStorageService.saveChapterAutosave(
      GameSaveSnapshot(
        gameSlot: 1,
        chapterId: 'mp_ch1',
        routeName: sceneOneRoute,
        progress: 0.1,
        gameState: const GameState(lookedAtSelf: true),
        savedAt: DateTime(2026),
        isAutosave: true,
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await LocalStorageService.saveManualGame(
      1,
      GameSaveSnapshot(
        gameSlot: 1,
        chapterId: 'mp_ch1',
        routeName: sceneTwoRoute,
        progress: 0.2,
        gameState: const GameState(wallCorpseCoatSearched: true),
        savedAt: DateTime(2026),
        isAutosave: false,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routes: {
          sceneOneRoute: (_) => const Scaffold(body: Text('autosave loaded')),
          sceneTwoRoute: (context) {
            final snapshot =
                ModalRoute.of(context)?.settings.arguments as GameSaveSnapshot?;
            return Scaffold(
              body: Text(
                snapshot?.gameState.wallCorpseCoatSearched == true
                    ? 'newest manual save loaded'
                    : 'wrong save loaded',
              ),
            );
          },
        },
        home: const GameOverView(deathText: 'You died.'),
      ),
    );

    await tester.tap(find.text('Reload last save'));
    await tester.pumpAndSettle();

    expect(find.text('newest manual save loaded'), findsOneWidget);
    expect(find.text('autosave loaded'), findsNothing);
  });

  testWidgets('game over supports all four closing messages', (
    WidgetTester tester,
  ) async {
    const messages = [
      'The dark takes the rest.',
      'The road does not mourn you.',
      'No song carries your name',
      'the quiet voice continues without you',
    ];

    for (var index = 0; index < messages.length; index++) {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: GameOverView(
            key: ValueKey(index),
            deathText: 'You died.',
            closingMessageIndex: index,
          ),
        ),
      );

      expect(find.textContaining(messages[index]), findsOneWidget);
    }
  });

  testWidgets('game over start over clears the active game slot', (
    WidgetTester tester,
  ) async {
    await LocalStorageService.startNewGameSlot(1);
    await LocalStorageService.saveChapterAutosave(
      GameSaveSnapshot(
        gameSlot: 1,
        chapterId: 'mp_ch1',
        routeName: sceneFiveRoute,
        progress: 0.5,
        gameState: const GameState(sceneFiveKnifeDrawn: true),
        savedAt: DateTime(2026),
        isAutosave: true,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routes: {
          introSceneRoute: (_) => const Scaffold(body: Text('fresh prologue')),
        },
        home: const GameOverView(deathText: 'You died.'),
      ),
    );

    await tester.tap(find.text('Start over'));
    await tester.pumpAndSettle();

    expect(find.text('fresh prologue'), findsOneWidget);
    expect(await LocalStorageService.getActiveGameSlot(), 1);
    expect(await LocalStorageService.hasGameSlotData(1), isTrue);
    expect(await LocalStorageService.getLatestSnapshotForGameSlot(1), isNull);
  });

  testWidgets('travel scene offers only old mill as the next destination', (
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
        home: MpTravelView(
          initialGameState: GameState(
            dryCreekRouteKnown: true,
            oldMillRouteKnown: true,
            ravnicaRouteKnown: true,
          ),
        ),
      ),
    );

    expect(find.text('Travelling - Leaving the village'), findsWidgets);
    expect(find.text('Go to the old mill'), findsOneWidget);
    expect(find.text('Follow the main road'), findsNothing);
    expect(find.text('Take the dry creek'), findsNothing);
    expect(find.text('Go toward the Valley'), findsNothing);
  });

  testWidgets('travel scene opens the old mill scene', (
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
        home: MpTravelView(
          initialGameState: GameState(oldMillRouteKnown: true),
        ),
      ),
    );

    await tester.tap(find.text('Go to the old mill'));
    await tester.pumpAndSettle();

    expect(find.text('Scene 6 - The Old Mill'), findsWidgets);
    expect(find.text('"Who are you?"'), findsOneWidget);
  });

  testWidgets('old mill starts Bitter Water when Una is present', (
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
        home: SceneSixView(
          initialGameState: GameState(
            empathy: 5,
            sceneFiveChildTravelsWithPlayer: true,
            knowsEleanorName: true,
          ),
        ),
      ),
    );

    expect(find.text('Scene 6 - The Old Mill'), findsWidgets);
    expect(find.text('Reassure Una'), findsOneWidget);

    final knewEleanor = find.text('"You knew Eleanor?"');
    await tester.ensureVisible(knewEleanor);
    await tester.tap(knewEleanor);
    await tester.pump();

    expect(
      find.textContaining('Feverbark under the old wheel'),
      findsOneWidget,
    );
    expect(find.textContaining('Quest started'), findsNothing);
  });

  testWidgets('old mill gates sickness and entry until Una worsens', (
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
        home: SceneSixView(
          initialGameState: GameState(
            empathy: 5,
            sceneFiveChildTravelsWithPlayer: true,
          ),
        ),
      ),
    );

    expect(find.text('Reassure Una'), findsOneWidget);
    expect(find.text('"I have heard that today."'), findsNothing);
    expect(find.text('Ask about the sickness'), findsNothing);
    expect(find.text('Enter the mill'), findsNothing);

    final whoAreYou = find.text('"Who are you?"');
    await tester.ensureVisible(whoAreYou);
    await tester.tap(whoAreYou);
    await tester.pump();

    expect(find.text('Reassure Una'), findsNothing);
    expect(find.text('Ask about the sickness'), findsNothing);
    expect(find.text('Enter the mill'), findsNothing);

    final knewEleanor = find.text('"You knew Eleanor?"');
    await tester.ensureVisible(knewEleanor);
    await tester.tap(knewEleanor);
    await tester.pump();

    expect(find.text('Ask about the sickness'), findsOneWidget);
    expect(find.text('Enter the mill'), findsOneWidget);
  });

  testWidgets('Mara asks about missing Una before related choices appear', (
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
        home: SceneSixView(),
      ),
    );

    expect(find.text('"She chose another path."'), findsNothing);
    expect(find.text('"Help me, and I may still help her."'), findsNothing);
    expect(find.text('Ask about the sickness'), findsNothing);
    expect(find.text('Ask what waits behind the mill'), findsNothing);

    final whoAreYou = find.text('"Who are you?"');
    await tester.ensureVisible(whoAreYou);
    await tester.tap(whoAreYou);
    await tester.pump();

    expect(find.textContaining('And where is Una?'), findsOneWidget);
    expect(find.text('"She chose another path."'), findsOneWidget);
    expect(find.text('"Help me, and I may still help her."'), findsOneWidget);
    expect(find.text('Ask about the sickness'), findsNothing);
    expect(find.text('Ask what waits behind the mill'), findsNothing);

    final offerHelp = find.text('"Help me, and I may still help her."');
    await tester.ensureVisible(offerHelp);
    await tester.tap(offerHelp);
    await tester.pump();

    expect(find.textContaining('If Una still breathes'), findsOneWidget);
    expect(find.text('"She chose another path."'), findsNothing);
    expect(find.text('Ask about the sickness'), findsOneWidget);
    expect(find.text('Ask what waits behind the mill'), findsOneWidget);
  });

  testWidgets('old mill remedy stabilizes Una before the forest path', (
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
        home: SceneSixView(
          initialGameState: GameState(
            sceneFiveChildTravelsWithPlayer: true,
            knowsEleanorName: true,
          ),
        ),
      ),
    );

    final knewEleanor = find.text('"You knew Eleanor?"');
    await tester.ensureVisible(knewEleanor);
    await tester.tap(knewEleanor);
    await tester.pump();

    final enterMill = find.text('Enter the mill');
    await tester.ensureVisible(enterMill);
    await tester.tap(enterMill);
    await tester.pump();

    for (final label in [
      'Kill the giant rat with your bare hands',
      'Cut feverbark from under the wheel',
      'Boil clean cloth in bitter water',
    ]) {
      final choice = find.text(label);
      await tester.ensureVisible(choice);
      await tester.tap(choice);
      await tester.pump();
    }

    final exitMill = find.text('Go back outside');
    await tester.ensureVisible(exitMill);
    await tester.tap(exitMill);
    await tester.pump();

    final gatherYarrow = find.text('Gather silver yarrow by the sluice');
    await tester.ensureVisible(gatherYarrow);
    await tester.tap(gatherYarrow);
    await tester.pump();

    final prepareRemedy = find.text('Prepare the bitter-water remedy');
    await tester.ensureVisible(prepareRemedy);
    await tester.tap(prepareRemedy);
    await tester.pump();

    expect(find.textContaining('The remedy is working'), findsOneWidget);
    expect(find.textContaining('I will cure her completely'), findsOneWidget);
    expect(find.textContaining('Goodbye, Una.'), findsOneWidget);
    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData
        ?.gameState;
    final remedyWrapUp = state!
        .narrativeHistoryForScene(sceneSixRoute)
        .last
        .output;
    expect(
      remedyWrapUp,
      contains('Una will not continue down the road with you'),
    );
    expect(find.text('Follow Eleanor\'s path behind the mill'), findsOneWidget);
    expect(find.textContaining('Quest started'), findsNothing);
  });

  testWidgets('old mill cave cache leads toward the Valley', (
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
        home: SceneSixView(
          initialGameState: GameState(sceneSixEnteredMill: true),
        ),
      ),
    );

    for (final label in [
      'Follow Eleanor\'s path behind the mill',
      'Back away from the bear slowly',
      'Inspect the hidden cave mouth',
      'Enter the cave',
      'Open the swollen cache',
      'Stand still and let it pass',
    ]) {
      final choice = find.text(label);
      await tester.ensureVisible(choice);
      await tester.tap(choice);
      await tester.pump();
    }

    expect(find.textContaining('rusted sword'), findsOneWidget);

    final leaveForValley = find.text(
      'Continue from the cave toward the Valley',
    );
    await tester.ensureVisible(leaveForValley);
    await tester.tap(leaveForValley);
    await tester.pumpAndSettle();

    expect(find.text('Scene 7 - The Roadside Tavern'), findsWidgets);
    expect(find.text('Stand up for the tavernkeeper'), findsOneWidget);
  });

  testWidgets('cave cache uses a carried bobby pin for the quiet outcome', (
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
        home: SceneSixView(
          initialGameState: GameState(
            awareness: 3,
            hasBobbyPin: true,
            sceneSixForestPathFound: true,
            sceneSixCaveMouthFound: true,
            sceneSixEnteredCave: true,
          ),
        ),
      ),
    );

    final openCache = find.text('Open the swollen cache');
    await tester.ensureVisible(openCache);
    await tester.tap(openCache);
    await tester.pump();

    expect(find.textContaining('The wire finds the old lock'), findsOneWidget);
    expect(find.textContaining('The lock refuses you'), findsNothing);
    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData
        ?.gameState;
    expect(state?.sceneSixCaveCacheOpened, isTrue);
    expect(state?.awareness, 5);
  });

  testWidgets('mill interior hides Mara dialogue and supports reentry', (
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
        home: SceneSixView(
          initialGameState: GameState(
            hasKnife: true,
            sceneSixAskedAboutEleanor: true,
          ),
        ),
      ),
    );

    final firstEnterMill = find.text('Enter the mill');
    await tester.ensureVisible(firstEnterMill);
    await tester.tap(firstEnterMill);
    await tester.pump();

    expect(find.text('"Who are you?"'), findsNothing);
    expect(find.text('Kill the giant rat with the knife'), findsOneWidget);

    final exitMill = find.text('Go back outside');
    await tester.ensureVisible(exitMill);
    await tester.tap(exitMill);
    await tester.pump();

    expect(find.text('"Who are you?"'), findsOneWidget);
    final reenterMill = find.text('Enter the mill');
    await tester.ensureVisible(reenterMill);
    await tester.tap(reenterMill);
    await tester.pump();

    expect(find.textContaining('Mara remains outside'), findsOneWidget);
    expect(find.text('"Who are you?"'), findsNothing);
  });

  testWidgets('fighting the mill rat unarmed costs much more health', (
    WidgetTester tester,
  ) async {
    Future<int?> fightRat({required bool hasKnife, required Key key}) async {
      await tester.pumpWidget(
        MaterialApp(
          key: key,
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: SceneSixView(
            initialGameState: GameState(
              hasKnife: hasKnife,
              health: 50,
              sceneSixAskedAboutEleanor: true,
            ),
          ),
        ),
      );

      final enterMill = find.text('Enter the mill');
      await tester.ensureVisible(enterMill);
      await tester.tap(enterMill);
      await tester.pump();
      final fightChoice = find.text(
        hasKnife
            ? 'Kill the giant rat with the knife'
            : 'Kill the giant rat with your bare hands',
      );
      await tester.ensureVisible(fightChoice);
      await tester.tap(fightChoice);
      await tester.pump();

      return tester
          .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
          .saveGameData
          ?.gameState
          ?.health;
    }

    final knifeHealth = await fightRat(
      hasKnife: true,
      key: const ValueKey('knife-rat-fight'),
    );
    final unarmedHealth = await fightRat(
      hasKnife: false,
      key: const ValueKey('unarmed-rat-fight'),
    );

    expect(knifeHealth, 46);
    expect(unarmedHealth, 32);
  });

  testWidgets('forest encounter removes Mara dialogue and reveals the bear', (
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
        home: SceneSixView(
          initialGameState: GameState(sceneSixEnteredMill: true),
        ),
      ),
    );

    final forestPath = find.text('Follow Eleanor\'s path behind the mill');
    await tester.ensureVisible(forestPath);
    await tester.tap(forestPath);
    await tester.pump();

    expect(find.textContaining('A bear steps'), findsOneWidget);
    expect(find.text('Back away from the bear slowly'), findsOneWidget);
    expect(find.text('"Who are you?"'), findsNothing);
    expect(find.text('Ask about the sickness'), findsNothing);
  });

  testWidgets('tavern child quest has a good rescue resolution', (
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
        home: SceneSevenView(),
      ),
    );

    for (final label in [
      'Stand up for the tavernkeeper',
      'Talk to the tavernkeeper',
      'Speak with the woman in the red shawl',
      '"I will find her."',
      'Ask Jana when she last saw Mila',
      'Ask what she has not told you',
      'Search the tavern yard',
      'Inspect the blue ribbon',
      'Inspect the pipe ash',
      'Search the stable',
      "Open the shed with the tavernkeeper's key",
      '"She knows. She is looking for you."',
      'Ask Mila what she saw',
      'Get Mila out unseen',
      'Take Mila back to Jana',
      'Return the child and refuse payment',
    ]) {
      final choice = find.text(label);
      await tester.ensureVisible(choice);
      await tester.tap(choice);
      await tester.pump();
    }

    expect(find.textContaining('Keep it'), findsOneWidget);
    expect(find.textContaining('Quest started'), findsNothing);
  });

  testWidgets('joining the tavern bullies unlocks a dark betrayal route', (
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
        home: SceneSevenView(),
      ),
    );

    for (final label in [
      'Join the men at the counter',
      'Talk to Mali Radojica',
      'Ask the band about the road',
      'Drink with them',
      'Speak with the woman in the red shawl',
      '"What are you paying?"',
      'Talk to Mali Radojica',
      'Take the job to betray them',
      'Betray the band and get Mila out',
      'Take Mila back to Jana',
      'Demand more than coin',
    ]) {
      final choice = find.text(label);
      await tester.ensureVisible(choice);
      await tester.tap(choice);
      await tester.pump();
    }

    expect(find.textContaining('a circle cut by a thin line'), findsOneWidget);
    expect(
      find.textContaining('The flashback does not arrive as an image'),
      findsOneWidget,
    );
  });

  test('extended MP story flags survive save serialization', () {
    final state = const GameState.initial()
        .withStoryFlags(const [
          MpStoryFlags.bearKilled,
          MpStoryFlags.janaFlashbackUnlocked,
          MpStoryFlags.sceneEightCompleted,
          MpStoryFlags.orvenNameKnown,
        ])
        .withInventoryFlags(const [
          MpInventoryFlags.roadBobbyPin,
          MpInventoryFlags.shonelicaToken,
        ]);

    final restored = GameState.fromJson(state.toJson());

    expect(restored.hasStoryFlag(MpStoryFlags.bearKilled), isTrue);
    expect(restored.hasStoryFlag(MpStoryFlags.janaFlashbackUnlocked), isTrue);
    expect(restored.hasStoryFlag(MpStoryFlags.sceneEightCompleted), isTrue);
    expect(restored.hasStoryFlag(MpStoryFlags.orvenNameKnown), isTrue);
    expect(restored.hasInventoryFlag(MpInventoryFlags.roadBobbyPin), isTrue);
    expect(restored.hasInventoryFlag(MpInventoryFlags.shonelicaToken), isTrue);
  });

  testWidgets('perfect physical route can kill the second bear', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: SceneSixView(
          initialGameState: const GameState(
            health: 90,
            potionIngested: true,
            bandageApplied: true,
            hasKnife: true,
            hasRustySword: true,
            hasOldArmor: true,
            sceneSixForestPathFound: true,
            sceneSixBearEncountered: true,
            sceneSixBearResolved: true,
            sceneSixCaveMouthFound: true,
            sceneSixEnteredCave: true,
            sceneSixCaveCacheOpened: true,
            storyFlags: {MpStoryFlags.secondBearEncountered},
          ),
        ),
      ),
    );

    await tester.tap(find.text('Attempt to kill the bear'));
    await tester.pump();

    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.hasStoryFlag(MpStoryFlags.bearKilled), isTrue);
    expect(state.hasStoryFlag(MpStoryFlags.crudeArmorDamaged), isTrue);
    expect(state.health, 84);
  });

  testWidgets('scene seven continues into the river-road scene', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            sceneSevenDefendedTavernkeeper: true,
            sceneSevenRefusedChildQuest: true,
          ),
        ),
      ),
    );

    final leave = find.text('Go toward the Valley');
    await tester.ensureVisible(leave);
    await tester.tap(leave);
    await tester.pumpAndSettle();

    expect(find.byType(SceneEightView), findsOneWidget);
    expect(find.text('Scene 8 - Song at the old ford'), findsWidgets);
  });

  testWidgets('scene eight needs two clues or Toma location for the camp', (
    WidgetTester tester,
  ) async {
    Widget sceneWith(Set<String> flags, String key) => MaterialApp(
      key: ValueKey(key),
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: SceneEightView(
        initialGameState: GameState(awareness: 6, storyFlags: flags),
      ),
    );

    const baseFlags = {
      MpStoryFlags.sceneEightSisterQuestActive,
      MpStoryFlags.sceneEightTrailFollowed,
      MpStoryFlags.tomaMet,
      MpStoryFlags.tomaDrugTradeKnown,
      MpStoryFlags.tomaConfessed,
      MpStoryFlags.sweetSmokeClue,
    };
    await tester.pumpWidget(sceneWith(baseFlags, 'one-clue'));
    expect(find.text('Find the old ford'), findsNothing);

    await tester.pumpWidget(
      sceneWith({...baseFlags, MpStoryFlags.riverMudClue}, 'two-clues'),
    );
    await tester.pump();
    expect(find.text('Find the old ford'), findsOneWidget);
  });

  testWidgets('unprepared attack on the river camp is fatal', (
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
        home: SceneEightView(
          initialGameState: GameState(
            health: 59,
            storyFlags: {
              MpStoryFlags.sceneEightSisterQuestActive,
              MpStoryFlags.sceneEightTrailFollowed,
              MpStoryFlags.banditCampFound,
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Attack without preparation'));
    await tester.pumpAndSettle();

    expect(find.byType(GameOverView), findsOneWidget);
    expect(
      find.textContaining('Your body can remember battle'),
      findsOneWidget,
    );
  });

  testWidgets('stealth rescue requires the blue-salt decision afterward', (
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
        home: SceneEightView(
          initialGameState: GameState(
            hasBobbyPin: true,
            storyFlags: {
              MpStoryFlags.sceneEightSisterQuestActive,
              MpStoryFlags.sceneEightHelpWithoutReward,
              MpStoryFlags.shonelicaTrust,
              MpStoryFlags.sceneEightTrailFollowed,
              MpStoryFlags.banditCampFound,
              MpStoryFlags.banditCampObserved,
              MpStoryFlags.banditCampDistracted,
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Pick the cage lock'));
    await tester.pump();
    expect(find.text('Ask Dunja about the blue salt'), findsOneWidget);

    await tester.tap(find.text('Ask Dunja about the blue salt'));
    await tester.pump();
    expect(find.text('Return the blue salt to Dunja'), findsOneWidget);
    expect(find.text("Give the blue salt to Toma"), findsOneWidget);
    expect(find.text("Destroy the salt and Toma's garden"), findsOneWidget);

    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.hasStoryFlag(MpStoryFlags.dunjaRescued), isTrue);
    expect(
      state.hasStoryFlag(MpStoryFlags.dunjaHiddenBlueSaltRevealed),
      isTrue,
    );
  });

  testWidgets('tavern investigation clues open the charcoal shed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SceneSevenView(
          initialGameState: GameState(
            sceneSevenDefendedTavernkeeper: true,
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            storyFlags: {
              MpStoryFlags.janaAskedLastSeen,
              MpStoryFlags.janaHiddenTruthKnown,
            },
            inventoryFlags: {MpInventoryFlags.roadBobbyPin},
          ),
        ),
      ),
    );

    for (final label in [
      'Search the tavern yard',
      'Inspect the blue ribbon',
      'Inspect the pipe ash',
      'Search the stable',
      'Pick the charcoal-shed lock',
    ]) {
      final choice = find.text(label);
      await tester.ensureVisible(choice);
      await tester.tap(choice);
      await tester.pump();
    }

    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.hasStoryFlag(MpStoryFlags.milaFound), isTrue);
    expect(state.hasStoryFlag(MpStoryFlags.coalShedUnlocked), isTrue);
  });

  testWidgets('shed access hides unrelated social and band choices', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SceneSevenView(
          initialGameState: GameState(
            sceneSevenJoinedBullies: true,
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            storyFlags: {
              MpStoryFlags.janaAskedLastSeen,
              MpStoryFlags.janaHiddenTruthKnown,
              MpStoryFlags.bandDrankWith,
              MpStoryFlags.blueRibbonInspected,
              MpStoryFlags.pipeAshInspected,
              MpStoryFlags.cartTracksInspected,
              MpStoryFlags.stableSearched,
            },
            inventoryFlags: {MpInventoryFlags.roadBobbyPin},
          ),
        ),
      ),
    );

    expect(find.text('Pick the charcoal-shed lock'), findsOneWidget);
    expect(find.text('Force the charcoal-shed door'), findsOneWidget);
    expect(find.text("Accept Mali Radojica's job"), findsNothing);
    expect(find.text('Talk to Mali Radojica'), findsNothing);
    expect(find.text('Ask what she has not told you'), findsNothing);
  });

  testWidgets('humiliating the tavernkeeper does not grant her key', (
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
        home: SceneSevenView(
          initialGameState: GameState(sceneSevenJoinedBullies: true),
        ),
      ),
    );

    await tester.tap(find.text('Talk to the tavernkeeper'));
    await tester.pump();

    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.hasInventoryFlag(MpInventoryFlags.tavernkeeperKey), isFalse);
    expect(state.hasStoryFlag(MpStoryFlags.tavernkeeperBriefed), isTrue);
  });

  testWidgets('tavernkeeper ledger choice is introduced before it is offered', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            sceneSevenDefendedTavernkeeper: true,
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            storyFlags: {
              MpStoryFlags.janaAskedLastSeen,
              MpStoryFlags.janaHiddenTruthKnown,
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Talk to the tavernkeeper'));
    await tester.pump();

    expect(find.textContaining('I keep a ledger'), findsOneWidget);
    expect(find.text('Pull out the debt ledger as proof'), findsOneWidget);

    await tester.tap(find.text('Pull out the debt ledger as proof'));
    await tester.pump();

    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.hasInventoryFlag(MpInventoryFlags.debtLedger), isTrue);
  });

  testWidgets(
    'demanding more than coin is offered after Mila is returned to Jana',
    (WidgetTester tester) async {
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
          home: SceneSevenView(
            initialGameState: GameState(
              empathy: -10,
              conviction: -10,
              sceneSevenDefendedTavernkeeper: true,
              sceneSevenMetJana: true,
              sceneSevenAcceptedChildQuest: true,
              sceneSevenChildRescued: true,
              storyFlags: {MpStoryFlags.milaReturnedToJana},
            ),
          ),
        ),
      );

      expect(find.text('Demand more than coin'), findsOneWidget);
      expect(find.text('Inspect the blue ribbon'), findsNothing);
      expect(find.text("Accept Mali Radojica's job"), findsNothing);
    },
  );

  testWidgets('tavern phases do not leak choices into later moments', (
    WidgetTester tester,
  ) async {
    Future<List<String>> choiceLabels(GameState gameState, String phase) async {
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(phase),
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: SceneSevenView(initialGameState: gameState),
        ),
      );
      await tester.pump();
      return tester
          .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
          .choices
          .map((choice) => choice.label)
          .toList(growable: false);
    }

    final askLastSeen = await choiceLabels(
      const GameState(
        sceneSevenDefendedTavernkeeper: true,
        sceneSevenMetJana: true,
        sceneSevenAcceptedChildQuest: true,
      ),
      'ask-last-seen',
    );
    expect(
      askLastSeen,
      containsAll([
        'Ask Jana when she last saw Mila',
        'Ask the band directly about Mila',
      ]),
    );

    final askHiddenTruth = await choiceLabels(
      const GameState(
        sceneSevenDefendedTavernkeeper: true,
        sceneSevenMetJana: true,
        sceneSevenAcceptedChildQuest: true,
        storyFlags: {MpStoryFlags.janaAskedLastSeen},
      ),
      'ask-hidden-truth',
    );
    expect(
      askHiddenTruth,
      containsAll([
        'Ask what she has not told you',
        'Ask the band directly about Mila',
      ]),
    );

    final firstInvestigationDecision = await choiceLabels(
      const GameState(
        sceneSevenDefendedTavernkeeper: true,
        sceneSevenMetJana: true,
        sceneSevenAcceptedChildQuest: true,
        storyFlags: {
          MpStoryFlags.janaAskedLastSeen,
          MpStoryFlags.janaHiddenTruthKnown,
        },
      ),
      'first-investigation-decision',
    );
    expect(
      firstInvestigationDecision,
      containsAll([
        'Talk to the tavernkeeper',
        'Ask the band directly about Mila',
        'Search the tavern yard',
      ]),
    );
    expect(
      firstInvestigationDecision,
      isNot(contains('Inspect the blue ribbon')),
    );
    expect(
      firstInvestigationDecision,
      isNot(contains('Take the job to betray them')),
    );
    expect(firstInvestigationDecision, isNot(contains('Search the stable')));
    expect(
      firstInvestigationDecision,
      isNot(contains('Talk to Mali Radojica')),
    );

    final laterInvestigationDecision = await choiceLabels(
      const GameState(
        sceneSevenDefendedTavernkeeper: true,
        sceneSevenMetJana: true,
        sceneSevenAcceptedChildQuest: true,
        storyFlags: {
          MpStoryFlags.janaAskedLastSeen,
          MpStoryFlags.janaHiddenTruthKnown,
          MpStoryFlags.tavernYardSearched,
          MpStoryFlags.blueRibbonInspected,
          MpStoryFlags.pipeAshInspected,
        },
      ),
      'later-investigation-decision',
    );
    expect(
      laterInvestigationDecision,
      contains('Ask the band directly about Mila'),
    );
    expect(laterInvestigationDecision, contains('Search the stable'));

    final firstMilaDecision = await choiceLabels(
      const GameState(
        sceneSevenDefendedTavernkeeper: true,
        sceneSevenMetJana: true,
        sceneSevenAcceptedChildQuest: true,
        storyFlags: {MpStoryFlags.coalShedUnlocked, MpStoryFlags.milaFound},
      ),
      'first-mila-decision',
    );
    expect(firstMilaDecision, [
      '"She knows. She is looking for you."',
      '"Stay quiet if you want to live."',
    ]);

    final milaConversation = await choiceLabels(
      const GameState(
        sceneSevenDefendedTavernkeeper: true,
        sceneSevenMetJana: true,
        sceneSevenAcceptedChildQuest: true,
        storyFlags: {
          MpStoryFlags.coalShedUnlocked,
          MpStoryFlags.milaFound,
          MpStoryFlags.milaReassured,
        },
      ),
      'mila-conversation',
    );
    expect(milaConversation, ['Ask Mila what she saw']);
    expect(milaConversation, isNot(contains('Fight your way out with Mila')));
  });

  testWidgets('the band arrives only after Mila finishes speaking', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            sceneSevenDefendedTavernkeeper: true,
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            storyFlags: {
              MpStoryFlags.coalShedUnlocked,
              MpStoryFlags.milaFound,
              MpStoryFlags.milaReassured,
            },
          ),
        ),
      ),
    );

    expect(find.text('Fight your way out with Mila'), findsNothing);
    await tester.tap(find.text('Ask Mila what she saw'));
    await tester.pump();

    expect(find.textContaining('They have come for Mila'), findsOneWidget);
    expect(find.text('Fight your way out with Mila'), findsOneWidget);
    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.hasStoryFlag(MpStoryFlags.bandArrivedAtCoalShed), isTrue);
  });

  testWidgets('band ambush search cannot be repeated after knife recognition', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            hasKnife: true,
            storyFlags: {MpStoryFlags.bandAmbushActive},
          ),
        ),
      ),
    );

    await tester.tap(find.text('Let them search you'));
    await tester.pump();

    expect(find.text('Let them search you'), findsNothing);
    expect(find.text('Talk them down'), findsNothing);
    expect(find.text('Hide the knife from them'), findsNothing);
    expect(find.text('"I found it on a dead man."'), findsOneWidget);
  });

  testWidgets('fighting the tavern band after finding Mila is fatal', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            sceneSevenDefendedTavernkeeper: true,
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            storyFlags: {
              MpStoryFlags.coalShedUnlocked,
              MpStoryFlags.milaFound,
              MpStoryFlags.milaReassured,
              MpStoryFlags.milaQuestioned,
              MpStoryFlags.bandArrivedAtCoalShed,
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Fight your way out with Mila'));
    await tester.pumpAndSettle();

    expect(find.byType(GameOverView), findsOneWidget);
    expect(find.textContaining('Nobody comes out'), findsOneWidget);
  });

  testWidgets('band job commitment skips generic Mila rescue sequence', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            storyFlags: {
              MpStoryFlags.bandQuestCommitted,
              MpStoryFlags.coalShedUnlocked,
              MpStoryFlags.milaFound,
            },
          ),
        ),
      ),
    );

    expect(find.text('Hand Mila to the buyer'), findsOneWidget);
    expect(find.text('"She knows. She is looking for you."'), findsNothing);
    expect(find.text('Get Mila out unseen'), findsNothing);
    expect(find.text('Fight your way out with Mila'), findsNothing);
  });

  testWidgets('deceiving the band moves Jana debt choices to her hideout', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            sceneSevenChildRescued: true,
            storyFlags: {MpStoryFlags.milaRescuedByDeception},
          ),
        ),
      ),
    );

    expect(find.text('Take Mila back to Jana'), findsOneWidget);
    expect(find.text('Sell Mila back to Mali Radojica'), findsNothing);
    expect(find.text('Make sure Mila tells no one'), findsNothing);

    await tester.tap(find.text('Take Mila back to Jana'));
    await tester.pump();

    expect(find.textContaining('Her hiding place is a cellar'), findsOneWidget);
    var state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.hasStoryFlag(MpStoryFlags.janaHideoutReached), isTrue);
    expect(state.hasStoryFlag(MpStoryFlags.milaReturnedToJana), isTrue);

    await tester.ensureVisible(find.text('Demand more than coin'));
    await tester.tap(find.text('Demand more than coin'));
    await tester.pump();

    expect(find.textContaining('The hiding place makes'), findsOneWidget);
  });

  testWidgets('double-agent rescue can sell Mila back but not kill her', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            sceneSevenChildRescued: true,
            storyFlags: {MpStoryFlags.bandDoubleAgentRescue},
          ),
        ),
      ),
    );

    expect(find.text('Take Mila back to Jana'), findsOneWidget);
    expect(find.text('Sell Mila back to Mali Radojica'), findsOneWidget);
    expect(find.text('Make sure Mila tells no one'), findsNothing);

    await tester.ensureVisible(find.text('Sell Mila back to Mali Radojica'));
    await tester.tap(find.text('Sell Mila back to Mali Radojica'));
    await tester.pump();

    expect(
      find.textContaining('A witness who can still become a corpse'),
      findsOneWidget,
    );
    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.sceneSevenChildAbandoned, isTrue);
    expect(state.hasStoryFlag(MpStoryFlags.milaSoldAfterRescue), isTrue);
    expect(state.hasStoryFlag(MpStoryFlags.janaLiedToAboutMila), isTrue);
  });

  testWidgets('full cave and road loot can ransom Mila from the band', (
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
        home: SceneSevenView(
          initialGameState: GameState(
            hasSmallCoins: true,
            hasHalfThinRing: true,
            hasStrangeCoin: true,
            hasRustySword: true,
            hasOldArmor: true,
            sceneSevenMetJana: true,
            sceneSevenAcceptedChildQuest: true,
            storyFlags: {
              MpStoryFlags.coalShedUnlocked,
              MpStoryFlags.milaFound,
              MpStoryFlags.milaReassured,
              MpStoryFlags.milaQuestioned,
              MpStoryFlags.bandArrivedAtCoalShed,
            },
          ),
        ),
      ),
    );

    await tester.ensureVisible(find.text('Pay the band for Mila'));
    await tester.tap(find.text('Pay the band for Mila'));
    await tester.pump();

    expect(find.textContaining('Name the price'), findsOneWidget);
    final state = tester
        .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
        .saveGameData!
        .gameState!;
    expect(state.sceneSevenChildRescued, isTrue);
    expect(state.hasStoryFlag(MpStoryFlags.milaRansomedFromBand), isTrue);
    expect(state.hasSmallCoins, isFalse);
    expect(state.hasHalfThinRing, isFalse);
    expect(state.hasStrangeCoin, isFalse);
    expect(state.hasRustySword, isFalse);
    expect(state.hasOldArmor, isFalse);
  });

  testWidgets(
    'bargain route can sell Mila to Mali Radojica instead of rescuing her',
    (WidgetTester tester) async {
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
          home: SceneSevenView(
            initialGameState: GameState(
              ruthlessness: 3,
              sceneSevenMetJana: true,
              sceneSevenAcceptedChildQuest: true,
              storyFlags: {
                MpStoryFlags.coalShedUnlocked,
                MpStoryFlags.milaFound,
                MpStoryFlags.milaThreatened,
                MpStoryFlags.milaQuestioned,
                MpStoryFlags.bandArrivedAtCoalShed,
              },
            ),
          ),
        ),
      );

      await tester.ensureVisible(find.text('Sell Mila to Mali Radojica'));
      await tester.tap(find.text('Sell Mila to Mali Radojica'));
      await tester.pump();

      expect(
        find.textContaining('A witness who can still become a corpse'),
        findsOneWidget,
      );
      final state = tester
          .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
          .saveGameData!
          .gameState!;
      expect(state.sceneSevenChildAbandoned, isTrue);
      expect(state.hasStoryFlag(MpStoryFlags.milaSoldToBand), isTrue);
      expect(state.hasStoryFlag(MpStoryFlags.janaLiedToAboutMila), isTrue);
    },
  );

  testWidgets(
    'rescued Mila must be returned or betrayed before reward choices',
    (WidgetTester tester) async {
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
          home: SceneSevenView(
            initialGameState: GameState(
              sceneSevenMetJana: true,
              sceneSevenAcceptedChildQuest: true,
              sceneSevenChildRescued: true,
            ),
          ),
        ),
      );

      expect(find.text('Take Mila back to Jana'), findsOneWidget);
      expect(find.text('Sell Mila back to Mali Radojica'), findsOneWidget);
      expect(find.text('Make sure Mila tells no one'), findsOneWidget);
      expect(find.text('Return the child and refuse payment'), findsNothing);

      await tester.ensureVisible(find.text('Sell Mila back to Mali Radojica'));
      await tester.tap(find.text('Sell Mila back to Mali Radojica'));
      await tester.pump();

      expect(find.textContaining('Changed the cost'), findsOneWidget);
      final state = tester
          .widget<NarrativeSceneView>(find.byType(NarrativeSceneView))
          .saveGameData!
          .gameState!;
      expect(state.sceneSevenChildAbandoned, isTrue);
      expect(state.hasStoryFlag(MpStoryFlags.milaSoldAfterRescue), isTrue);
      expect(state.hasStoryFlag(MpStoryFlags.janaLiedToAboutMila), isTrue);
    },
  );

  test('new Serbian choice labels contain their real Latin characters', () {
    final localizations = AppLocalizationsSr();
    final labels = [
      localizations.sceneSevenChoiceTalkDownBand,
      localizations.sceneSevenChoiceHideKnife,
      localizations.sceneSevenChoiceAskJanaTruth,
      localizations.sceneSevenChoiceSearchStable,
      localizations.sceneSevenChoiceWarnMila,
      localizations.sceneSevenChoiceRescueStealth,
      localizations.sceneSevenChoiceConsensualIntimacy,
    ];

    expect(labels.any((label) => label.contains('?')), isFalse);
    expect(localizations.sceneSevenChoiceTalkDownBand, contains('ž'));
    expect(localizations.sceneSevenChoiceWarnMila, contains('Ć'));
    expect(localizations.sceneSevenChoiceConsensualIntimacy, contains('đ'));
  });
}

class _LocaleSwitchTestApp extends StatefulWidget {
  const _LocaleSwitchTestApp({super.key});

  @override
  State<_LocaleSwitchTestApp> createState() => _LocaleSwitchTestAppState();
}

class _LocaleSwitchTestAppState extends State<_LocaleSwitchTestApp> {
  Locale _locale = const Locale('sr');

  void changeLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const SceneOneView(),
    );
  }
}
