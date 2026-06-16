import 'package:scripta/models/game_state.dart';

const _mpChapterOneProgressStepCount = 26;

double calculateMpChapterOneProgress(GameState gameState) {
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
  if (gameState.hasKey || gameState.hasBobbyPin) completedSteps++;
  if (gameState.doorOpened) completedSteps++;

  return (completedSteps / _mpChapterOneProgressStepCount).clamp(0.0, 1.0);
}

bool _hasDarkPotionDecision(GameState gameState) {
  return gameState.potionIngested ||
      gameState.hasDarkPotion ||
      gameState.darkPotionSpilled;
}
