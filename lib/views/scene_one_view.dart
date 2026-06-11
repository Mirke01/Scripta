import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_crafting.dart';
import 'package:scripta/models/mp_chapter_one_history.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/scene_three_view.dart';
import 'package:scripta/views/scene_two_view.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';

class SceneOneView extends StatefulWidget {
  const SceneOneView({
    super.key,
    this.initialGameState = const GameState.initial(),
    this.loadSavedGameState = false,
  });

  final GameState initialGameState;
  final bool loadSavedGameState;

  @override
  State<SceneOneView> createState() => _SceneOneViewState();
}

class _SceneOneViewState extends State<SceneOneView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

  @override
  void initState() {
    super.initState();
    _gameState = widget.initialGameState;
    _restoreSceneHistory();
    if (widget.loadSavedGameState) {
      _loadSavedGameState();
    }
  }

  Future<void> _loadSavedGameState() async {
    final savedGameState = await LocalStorageService.getChapterGameState(
      _mpChapterOneId,
    );
    if (!mounted || savedGameState == null) {
      return;
    }

    setState(() {
      _gameState = savedGameState;
      _restoreSceneHistory();
    });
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
    setState(() {
      if (output.isNotEmpty) {
        _eventOutputs.add(output);
      }
      _gameState = gameState.addNarrativeHistoryEntry(
        sceneRoute: sceneOneRoute,
        choiceLabel: choiceLabel,
        output: output,
      );
    });
  }

  void _recordChoice(String choiceLabel) {
    _gameState = _gameState.addNarrativeHistoryEntry(
      sceneRoute: sceneOneRoute,
      choiceLabel: choiceLabel,
      output: '',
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
          onSelected: () => _applyChoice(
            localizations.sceneOneChoiceInspectThirdCorpse,
            localizations.sceneOneThirdCorpsePlaceholder,
            _gameState,
          ),
        ),
      if (canCraftBobbyPin(_gameState))
        NarrativeChoice(
          label: localizations.sceneThreeChoiceCraftBobbyPin,
          onSelected: () => _craftBobbyPin(localizations),
        ),
      NarrativeChoice(
        label: _doorChoiceLabel(localizations),
        onSelected: () => _interactWithDoor(localizations),
      ),
      NarrativeChoice(
        label: localizations.sceneOneChoiceCallForHelp,
        onSelected: () => _callForHelp(localizations),
      ),
    ];
  }

  String _doorChoiceLabel(AppLocalizations localizations) {
    if (_gameState.doorOpened) {
      return localizations.sceneOneChoiceExitRoom;
    }
    if (_gameState.hasKey) {
      return localizations.sceneOneChoiceUnlockDoor;
    }
    if (_gameState.hasBobbyPin) {
      return localizations.sceneOneChoicePickLock;
    }
    return localizations.sceneOneChoiceForceDoor;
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
        _gameState.copyWith(roomSearched: true),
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

  void _interactWithDoor(AppLocalizations localizations) {
    final choiceLabel = _doorChoiceLabel(localizations);
    if (_gameState.doorOpened) {
      _applyChoice(
        choiceLabel,
        localizations.sceneOneExitPlaceholder,
        _gameState,
      );
      return;
    }

    if (_gameState.hasKey) {
      _applyChoice(
        choiceLabel,
        localizations.sceneOneUnlockDoorOutput,
        _gameState
            .applyDelta(const GameStateDelta(awareness: 1))
            .copyWith(doorOpened: true),
      );
      return;
    }

    if (_gameState.hasBobbyPin) {
      _applyChoice(
        choiceLabel,
        localizations.sceneOnePickLockOutput,
        _gameState
            .applyDelta(const GameStateDelta(awareness: 2, conviction: 1))
            .copyWith(doorOpened: true),
      );
      return;
    }

    if (_gameState.potionIngested && _gameState.health >= 65) {
      _applyChoice(
        choiceLabel,
        localizations.sceneOneForceDoorSuccessOutput,
        _gameState
            .applyDelta(const GameStateDelta(health: -10))
            .copyWith(doorOpened: true),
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
    _applyChoice(
      localizations.sceneOneChoiceCallForHelp,
      nextAttempt == 1
          ? localizations.sceneOneCallForHelpFirstOutput
          : localizations.sceneOneCallForHelpRepeatOutput,
      _gameState.copyWith(callForHelpAttempts: nextAttempt),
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
    _recordChoice(localizations.sceneOneChoiceInspectWallCorpse);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneTwoView(initialGameState: _gameState),
      ),
    );
  }

  void _openSceneThree(AppLocalizations localizations) {
    _recordChoice(localizations.sceneOneChoiceInspectDoorCorpse);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneThreeView(initialGameState: _gameState),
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
