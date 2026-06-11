import 'package:scripta/models/game_state.dart';

bool canCraftBobbyPin(GameState gameState) {
  return gameState.hasKnife &&
      gameState.hasBentWire &&
      gameState.hasDarkWax &&
      !gameState.hasBobbyPin;
}

GameState craftBobbyPin(GameState gameState) {
  return gameState
      .applyDelta(const GameStateDelta(awareness: 1))
      .copyWith(hasBobbyPin: true, hasBentWire: false);
}
