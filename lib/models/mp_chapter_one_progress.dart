import 'package:scripta/models/game_state.dart';
import 'package:scripta/views/mp_chapter1_views/mp_story_flags.dart';

const _mpChapterOneProgressStepCount = 116;

double calculateMpChapterOneProgress(GameState gameState) {
  if (gameState.hasStoryFlag(MpStoryFlags.sceneEightCompleted)) {
    return 1.0;
  }

  var completedSteps = 0;

  if (gameState.lookedAtSelf) completedSteps++;
  if (gameState.roomSearched) completedSteps++;
  if (gameState.forceDoorAttempts > 0) completedSteps++;
  if (gameState.callForHelpAttempts > 0) completedSteps++;

  if (gameState.wallCorpseCoatSearched) completedSteps++;
  if (gameState.wallCorpseLoveLetterRead) completedSteps++;
  if (gameState.wallCorpseBootsSearched) completedSteps++;
  if (gameState.hasKnife) completedSteps++;
  if (gameState.wallCorpseCarefullySearched) completedSteps++;

  if (gameState.doorCorpseHandOpened) completedSteps++;
  if (gameState.doorCorpseBeltSearched) completedSteps++;
  if (gameState.doorCorpseWireInspected) completedSteps++;
  if (gameState.doorCorpseBottleInspected) completedSteps++;
  if (_hasDarkPotionDecision(gameState)) completedSteps++;
  if (gameState.hasBobbyPin) completedSteps++;

  if (gameState.thirdBodyRevealed) completedSteps++;
  if (gameState.thirdCorpseFaceInspected) completedSteps++;
  if (gameState.thirdCorpseHandsInspected) completedSteps++;
  if (gameState.hasCharcoalMarkedCloth) completedSteps++;
  if (gameState.thirdCorpsePouchSearched) completedSteps++;
  if (gameState.thirdCorpsePlainKeyInspected) completedSteps++;
  if (gameState.thirdCorpseStrangeKeyInspected) completedSteps++;
  if (gameState.thirdCorpseOintmentInspected) completedSteps++;
  if (gameState.bandageApplied) completedSteps++;
  if (gameState.hasThreeKnotThread) completedSteps++;
  if (gameState.hasPlainIronKey ||
      gameState.hasStrangeThinKey ||
      gameState.hasBobbyPin) {
    completedSteps++;
  }
  if (gameState.doorOpened) completedSteps++;

  if (_hasSceneFiveContact(gameState)) completedSteps++;
  if (gameState.sceneFiveChildHandInspected) completedSteps++;
  if (gameState.sceneFiveOintmentProved) completedSteps++;
  if (gameState.sceneFiveHealerMessageShown) completedSteps++;
  if (gameState.sceneFiveAskedLine) completedSteps++;
  if (gameState.sceneFiveAskedLineContents) completedSteps++;
  if (gameState.sceneFiveMentionedEleanor) completedSteps++;
  if (gameState.sceneFiveThreadShown) completedSteps++;
  if (gameState.sceneFiveKnifeDrawnOnce) completedSteps++;
  if (gameState.sceneFivePotionGivenToChild) completedSteps++;
  if (gameState.sceneFivePeacefulResolution ||
      gameState.sceneFiveTookChildAndRan ||
      gameState.sceneFiveChildTravelsWithPlayer ||
      gameState.sceneFiveChildLeftBehind ||
      gameState.sceneFivePlayerLeftAlone ||
      gameState.sceneFiveGuardSpared ||
      gameState.sceneFiveGuardKilled ||
      gameState.sceneFiveGuardWeaponTaken) {
    completedSteps++;
  }
  if (gameState.mpTravelDestinationChosen) completedSteps++;
  if (gameState.sceneSixHeardDeadClaim) completedSteps++;
  if (gameState.sceneSixAskedMaraIdentity) completedSteps++;
  if (gameState.sceneSixAskedAboutEleanor) completedSteps++;
  if (gameState.sceneSixBitterWaterStarted) completedSteps++;
  if (gameState.sceneSixShowedThread) completedSteps++;
  if (gameState.sceneSixAskedAboutSelf) completedSteps++;
  if (gameState.sceneSixAskedSickness) completedSteps++;
  if (gameState.sceneSixEnteredMill) completedSteps++;
  if (gameState.sceneSixMillRatKilled) completedSteps++;
  if (gameState.sceneSixAskedSoundBelow) completedSteps++;
  if (gameState.sceneSixAskedForestWarning) completedSteps++;
  if (gameState.sceneSixFeverbarkTaken) completedSteps++;
  if (gameState.sceneSixSilverYarrowTaken) completedSteps++;
  if (gameState.sceneSixCleanClothBoiled) completedSteps++;
  if (gameState.sceneSixRemedyPrepared) completedSteps++;
  if (gameState.sceneSixUnaLeftAtMill) completedSteps++;
  if (gameState.sceneSixForestPathFound) completedSteps++;
  if (gameState.sceneSixBearEncountered) completedSteps++;
  if (gameState.sceneSixBearResolved) completedSteps++;
  if (gameState.sceneSixCaveMouthFound) completedSteps++;
  if (gameState.sceneSixEnteredCave) completedSteps++;
  if (gameState.sceneSixCaveCacheOpened) completedSteps++;
  if (gameState.sceneSixLeftForValley) completedSteps++;
  if (gameState.hasRustySword) completedSteps++;
  if (gameState.hasOldArmor) completedSteps++;
  if (gameState.hasStrangeCoin) completedSteps++;
  if (gameState.hasMarkedCloth) completedSteps++;
  if (gameState.sceneSevenDefendedTavernkeeper ||
      gameState.sceneSevenStayedNeutral ||
      gameState.sceneSevenJoinedBullies) {
    completedSteps++;
  }
  if (gameState.sceneSevenMetJana) completedSteps++;
  if (gameState.sceneSevenAcceptedChildQuest) completedSteps++;
  if (gameState.sceneSevenRefusedChildQuest) completedSteps++;
  if (gameState.sceneSevenFoundChildClue) completedSteps++;
  if (gameState.sceneSevenConfrontedBullies) completedSteps++;
  if (gameState.sceneSevenBetrayedBullies) completedSteps++;
  if (gameState.sceneSevenChildRescued) completedSteps++;
  if (gameState.sceneSevenChildAbandoned) completedSteps++;
  if (gameState.sceneSevenRefusedReward) completedSteps++;
  if (gameState.sceneSevenTookReward) completedSteps++;
  if (gameState.sceneSevenDemandedSexualPayment) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.secondBearEncountered)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.secondBearResolved)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.bearKilled)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.bandTalkedToBert)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.bandAmbushResolved)) completedSteps++;
  if (gameState.hasInventoryFlag(MpInventoryFlags.roadBobbyPin)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.janaAskedLastSeen)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.janaHiddenTruthKnown)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.tavernkeeperBriefed)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.tavernkeeperQuestActive)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.blueRibbonInspected)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.pipeAshInspected)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.cartTracksInspected)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.stableSearched)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.coalShedUnlocked)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.milaFound)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.milaQuestioned)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.bandQuestActive)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.bandQuestDecisionMade)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.janaTattooSeen)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.janaFlashbackUnlocked)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.sceneEightSisterQuestActive) ||
      gameState.hasStoryFlag(MpStoryFlags.sceneEightQuestRefused) ||
      gameState.hasStoryFlag(MpStoryFlags.shonelicaRobbed)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.sceneEightCartSearched)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.sceneEightTrailFollowed)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.tomaMet)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.tomaGardenInspected)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.tomaDrugTradeKnown)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.tomaLocationRevealed)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.banditCampFound)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.banditCampObserved)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.vidanRecognized)) completedSteps++;
  if (gameState.hasStoryFlag(MpStoryFlags.siviGazSabotageKnown)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.dunjaRescued) ||
      gameState.hasStoryFlag(MpStoryFlags.dunjaAbandonedToBandits)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.dunjaHiddenBlueSaltRevealed)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.sceneEightSaltDecisionMade)) {
    completedSteps++;
  }
  if (gameState.hasStoryFlag(MpStoryFlags.shonelicaAlly)) completedSteps++;

  return (completedSteps / _mpChapterOneProgressStepCount).clamp(0.0, 1.0);
}

bool _hasDarkPotionDecision(GameState gameState) {
  return gameState.potionIngested ||
      gameState.hasDarkPotion ||
      gameState.darkPotionSpilled;
}

bool _hasSceneFiveContact(GameState gameState) {
  return gameState.sceneFiveSaidDontKnow ||
      gameState.sceneFiveSaidWokeBelow ||
      gameState.sceneFiveAskedChildAction ||
      gameState.sceneFiveObservedSituation ||
      gameState.sceneFiveOrderedDropKnife;
}
