import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/narrative_choice_history_group.dart';

List<NarrativeChoiceHistoryGroup> buildMpChapterOneChoiceHistoryGroups(
  GameState gameState,
  AppLocalizations localizations,
) {
  final choicesByScene = <String, List<String>>{};

  for (final entry in gameState.narrativeHistory) {
    if (entry.choiceLabel.isEmpty) {
      continue;
    }

    choicesByScene
        .putIfAbsent(_sceneTitle(entry.sceneRoute, localizations), () => [])
        .add(entry.choiceLabel);
  }

  return choicesByScene.entries
      .map(
        (entry) => NarrativeChoiceHistoryGroup(
          // sluzi za grupisanje izbora po scenama, gde je entry.key naziv scene, a entry.value lista izbora koje je igrac napravio u toj sceni
          sceneTitle:
              entry.key, // sceneTitle: 'Scene 1 - Awakening in the lower room',
          choices: entry
              .value, // choices: ['Search the room', 'Inspect the corpse by the door'],
        ),
      )
      .toList(growable: false);
}

String _sceneTitle(String sceneRoute, AppLocalizations localizations) {
  return switch (sceneRoute) {
    sceneOneRoute => localizations.sceneOneTitle,
    sceneTwoRoute => localizations.sceneTwoTitle,
    sceneThreeRoute => localizations.sceneThreeTitle,
    sceneFourRoute => localizations.sceneFourTitle,
    sceneFiveRoute => localizations.sceneFiveTitle,
    sceneSixRoute => localizations.sceneSixTitle,
    sceneSevenRoute => localizations.sceneSevenTitle,
    sceneEightRoute => localizations.sceneEightTitle,
    mpTravelRoute => localizations.mpTravelTitle,
    _ => sceneRoute,
  };
}
