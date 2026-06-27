import 'dart:async';

import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_crafting.dart';
import 'package:scripta/models/mp_chapter_one_history.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/mp_chapter1_views/scene_five_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_four_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_three_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_two_view.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';

enum _DoorAction { exit, unlockWithKey, pickLock, force }

class SceneOneView extends StatefulWidget {
  const SceneOneView({
    super.key,
    this.initialGameState = const GameState.initial(),
  });

  final GameState initialGameState;

  @override
  State<SceneOneView> createState() => _SceneOneViewState();
}

class _SceneOneViewState extends State<SceneOneView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

  bool get _hasDoorKey =>
      _gameState.hasPlainIronKey || _gameState.hasStrangeThinKey;

  @override
  void initState() {
    super.initState();
    _gameState = widget.initialGameState;
    _restoreSceneHistory();
    unawaited(_saveAutosave(_gameState, sceneOneRoute));
  }

  void _restoreSceneHistory() {
    _eventOutputs
      ..clear()
      ..addAll(
        _gameState
            .narrativeHistoryForScene(sceneOneRoute)
            .map((entry) => entry.output),
      );
  }

  void _applyChoice(String choiceLabel, String output, GameState gameState) {
    late GameState nextGameState;
    setState(() {
      if (output.isNotEmpty) {
        _eventOutputs.add(output);
      }
      nextGameState = gameState.addNarrativeHistoryEntry(
        sceneRoute: sceneOneRoute,
        choiceLabel: choiceLabel,
        output: output,
      );
      _gameState = nextGameState;
    });
    unawaited(_saveAutosave(nextGameState, sceneOneRoute));
  }

  GameState _recordChoice(String choiceLabel) {
    final nextGameState = _gameState.addNarrativeHistoryEntry(
      sceneRoute: sceneOneRoute,
      choiceLabel: choiceLabel,
      output: '',
    );
    _gameState = nextGameState;
    return nextGameState;
  }

  Future<void> _saveAutosave(GameState gameState, String routeName) async {
    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (activeGameSlot == null) {
      return;
    }

    await LocalStorageService.saveChapterAutosave(
      GameSaveSnapshot(
        gameSlot: activeGameSlot,
        chapterId: _mpChapterOneId,
        routeName: routeName,
        progress: calculateMpChapterOneProgress(gameState),
        gameState: gameState,
        savedAt: DateTime.now(),
        isAutosave: true,
      ),
    );
  }

  String _sceneBody(AppLocalizations localizations) {
    if (_eventOutputs.isEmpty) {
      return localizations.sceneOneBody;
    }

    return '${localizations.sceneOneBody}\n\n${_eventOutputs.join('\n\n')}';
  }

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    return [
      if (!_gameState.lookedAtSelf)
        NarrativeChoice(
          label: localizations.sceneOneChoiceLookAtSelf,
          onSelected: () => _lookAtSelf(localizations),
        ),
      NarrativeChoice(
        label: localizations.sceneOneChoiceSearchRoom,
        onSelected: () => _searchRoom(localizations),
      ),
      if (_gameState.roomSearched) ...[
        NarrativeChoice(
          label: localizations.sceneOneChoiceInspectWallCorpse,
          onSelected: () => _openSceneTwo(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneOneChoiceInspectDoorCorpse,
          onSelected: () => _openSceneThree(localizations),
        ),
      ],
      if (_gameState.thirdBodyRevealed)
        NarrativeChoice(
          label: localizations.sceneOneChoiceInspectThirdCorpse,
          onSelected: () => _openSceneFour(localizations),
        ),
      if (canCraftBobbyPin(_gameState))
        NarrativeChoice(
          label: localizations.sceneThreeChoiceCraftBobbyPin,
          onSelected: () => _craftBobbyPin(localizations),
        ),
      ..._doorChoices(localizations),
      NarrativeChoice(
        label: localizations.sceneOneChoiceCallForHelp,
        onSelected: () => _callForHelp(localizations),
      ),
    ];
  }

  List<NarrativeChoice> _doorChoices(AppLocalizations localizations) {
    if (_gameState.doorOpened) {
      return [
        NarrativeChoice(
          label: localizations.sceneOneChoiceExitRoom,
          onSelected: () => _interactWithDoor(localizations, _DoorAction.exit),
        ),
      ];
    }

    final choices = <NarrativeChoice>[];
    if (_hasDoorKey) {
      choices.add(
        NarrativeChoice(
          label: localizations.sceneOneChoiceUnlockDoor,
          onSelected: () =>
              _interactWithDoor(localizations, _DoorAction.unlockWithKey),
        ),
      );
    }
    if (_gameState.hasBobbyPin) {
      choices.add(
        NarrativeChoice(
          label: localizations.sceneOneChoicePickLock,
          onSelected: () =>
              _interactWithDoor(localizations, _DoorAction.pickLock),
        ),
      );
    }
    if (choices.isEmpty) {
      choices.add(
        NarrativeChoice(
          label: localizations.sceneOneChoiceForceDoor,
          onSelected: () => _interactWithDoor(localizations, _DoorAction.force),
        ),
      );
    }
    return choices;
  }

  void _lookAtSelf(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneOneChoiceLookAtSelf,
      localizations.sceneOneLookAtSelfOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(lookedAtSelf: true, innerDoubtUnlocked: true),
    );
  }

  void _searchRoom(AppLocalizations localizations) {
    if (!_gameState.roomSearched) {
      _applyChoice(
        localizations.sceneOneChoiceSearchRoom,
        localizations.sceneOneSearchRoomFirstOutput,
        _gameState
            .applyDelta(const GameStateDelta(awareness: 1))
            .copyWith(roomSearched: true),
      );
      return;
    }

    if (_gameState.potionIngested && !_gameState.thirdBodyRevealed) {
      _applyChoice(
        localizations.sceneOneChoiceSearchRoom,
        localizations.sceneOneSearchRoomPotionOutput,
        _gameState.copyWith(thirdBodyRevealed: true),
      );
      return;
    }

    _applyChoice(
      localizations.sceneOneChoiceSearchRoom,
      localizations.sceneOneSearchRoomRepeatOutput,
      _gameState,
    );
  }

  void _interactWithDoor(AppLocalizations localizations, _DoorAction action) {
    if (action == _DoorAction.exit) {
      final choiceLabel = localizations.sceneOneChoiceExitRoom;
      final nextGameState = _gameState.addNarrativeHistoryEntry(
        sceneRoute: sceneOneRoute,
        choiceLabel: choiceLabel,
        output: '',
      );
      _gameState = nextGameState;
      unawaited(_saveAutosave(nextGameState, sceneFiveRoute));
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => SceneFiveView(initialGameState: nextGameState),
        ),
      );
      return;
    }

    if (action == _DoorAction.unlockWithKey) {
      _applyChoice(
        localizations.sceneOneChoiceUnlockDoor,
        localizations.sceneOneUnlockDoorOutput,
        _gameState
            .applyDelta(const GameStateDelta(awareness: 1))
            .copyWith(doorOpened: true, doorOpenedByForce: false),
      );
      return;
    }

    if (action == _DoorAction.pickLock) {
      _applyChoice(
        localizations.sceneOneChoicePickLock,
        localizations.sceneOnePickLockOutput,
        _gameState
            .applyDelta(const GameStateDelta(awareness: 2, conviction: 1))
            .copyWith(
              hasBobbyPin: false,
              doorOpened: true,
              doorOpenedByForce: false,
            ),
      );
      return;
    }

    final choiceLabel = localizations.sceneOneChoiceForceDoor;

    if (_gameState.potionIngested && _gameState.health >= 65) {
      _applyChoice(
        choiceLabel,
        localizations.sceneOneForceDoorSuccessOutput,
        _gameState
            .applyDelta(const GameStateDelta(health: -10))
            .copyWith(doorOpened: true, doorOpenedByForce: true),
      );
      return;
    }

    if (_gameState.forceDoorAttempts >= 3) {
      _applyChoice(
        choiceLabel,
        localizations.sceneOneForceDoorExhaustedOutput,
        _gameState,
      );
      return;
    }

    final nextAttempt = _gameState.forceDoorAttempts + 1;
    final output = switch (nextAttempt) {
      1 => localizations.sceneOneForceDoorFirstOutput,
      2 => localizations.sceneOneForceDoorSecondOutput,
      _ => localizations.sceneOneForceDoorRepeatOutput,
    };
    final delta = nextAttempt == 1
        ? const GameStateDelta()
        : const GameStateDelta(conviction: 1, health: -5);

    _applyChoice(
      choiceLabel,
      output,
      _gameState
          .applyDelta(delta)
          .copyWith(
            forceDoorAttempts: nextAttempt,
            doorSuspicionUnlocked: nextAttempt >= 2,
          ),
    );
  }

  void _callForHelp(AppLocalizations localizations) {
    final nextAttempt = _gameState.callForHelpAttempts + 1;
    final nextGameState = nextAttempt == 1
        ? _gameState.applyDelta(const GameStateDelta(influence: 1))
        : _gameState;
    _applyChoice(
      localizations.sceneOneChoiceCallForHelp,
      nextAttempt == 1
          ? localizations.sceneOneCallForHelpFirstOutput
          : localizations.sceneOneCallForHelpRepeatOutput,
      nextGameState.copyWith(callForHelpAttempts: nextAttempt),
    );
  }

  void _craftBobbyPin(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceCraftBobbyPin,
      localizations.sceneThreeCraftBobbyPinOutput,
      craftBobbyPin(_gameState),
    );
  }

  void _openSceneTwo(AppLocalizations localizations) {
    final nextGameState = _recordChoice(
      localizations.sceneOneChoiceInspectWallCorpse,
    );
    unawaited(_saveAutosave(nextGameState, sceneTwoRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneTwoView(initialGameState: nextGameState),
      ),
    );
  }

  void _openSceneThree(AppLocalizations localizations) {
    final nextGameState = _recordChoice(
      localizations.sceneOneChoiceInspectDoorCorpse,
    );
    unawaited(_saveAutosave(nextGameState, sceneThreeRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneThreeView(initialGameState: nextGameState),
      ),
    );
  }

  void _openSceneFour(AppLocalizations localizations) {
    final nextGameState = _recordChoice(
      localizations.sceneOneChoiceInspectThirdCorpse,
    );
    unawaited(_saveAutosave(nextGameState, sceneFourRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneFourView(initialGameState: nextGameState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.sceneOneTitle,
      body: _sceneBody(localizations),
      choices: _choices(localizations),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        localizations,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneOneRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
