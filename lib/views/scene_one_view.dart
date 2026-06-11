import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/scene_three_view.dart';
import 'package:scripta/views/scene_two_view.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';
const _sceneOneEstimatedDecisionCount = 8;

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
    });
  }

  void _applyChoice(String output, GameState gameState) {
    setState(() {
      _eventOutputs.add(output);
      _gameState = gameState;
    });
  }

  String _sceneBody(AppLocalizations localizations) {
    if (_eventOutputs.isEmpty) {
      return localizations.sceneOneBody;
    }

    return '${localizations.sceneOneBody}\n\n${_eventOutputs.join('\n\n')}';
  }

  double get _chapterProgress =>
      (_sceneOneProgressDecisionCount / _sceneOneEstimatedDecisionCount).clamp(
        0.0,
        1.0,
      );

  int get _sceneOneProgressDecisionCount {
    var stateDecisionCount = 0;
    if (_gameState.lookedAtSelf) stateDecisionCount++;
    if (_gameState.roomSearched) stateDecisionCount++;
    if (_gameState.thirdBodyRevealed) stateDecisionCount++;
    if (_gameState.doorOpened) stateDecisionCount++;
    if (_gameState.forceDoorAttempts > 0) stateDecisionCount++;
    if (_gameState.callForHelpAttempts > 0) stateDecisionCount++;

    return _eventOutputs.length > stateDecisionCount
        ? _eventOutputs.length
        : stateDecisionCount;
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
          onSelected: _openSceneTwo,
        ),
        NarrativeChoice(
          label: localizations.sceneOneChoiceInspectDoorCorpse,
          onSelected: _openSceneThree,
        ),
      ],
      if (_gameState.thirdBodyRevealed)
        NarrativeChoice(
          label: localizations.sceneOneChoiceInspectThirdCorpse,
          onSelected: () => _applyChoice(
            localizations.sceneOneThirdCorpsePlaceholder,
            _gameState,
          ),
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
      localizations.sceneOneLookAtSelfOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(lookedAtSelf: true, innerDoubtUnlocked: true),
    );
  }

  void _searchRoom(AppLocalizations localizations) {
    if (!_gameState.roomSearched) {
      _applyChoice(
        localizations.sceneOneSearchRoomFirstOutput,
        _gameState.copyWith(roomSearched: true),
      );
      return;
    }

    if (_gameState.potionIngested && !_gameState.thirdBodyRevealed) {
      _applyChoice(
        localizations.sceneOneSearchRoomPotionOutput,
        _gameState.copyWith(thirdBodyRevealed: true),
      );
      return;
    }

    _applyChoice(localizations.sceneOneSearchRoomRepeatOutput, _gameState);
  }

  void _interactWithDoor(AppLocalizations localizations) {
    if (_gameState.doorOpened) {
      _applyChoice(localizations.sceneOneExitPlaceholder, _gameState);
      return;
    }

    if (_gameState.hasKey) {
      _applyChoice(
        localizations.sceneOneUnlockDoorOutput,
        _gameState
            .applyDelta(const GameStateDelta(awareness: 1))
            .copyWith(doorOpened: true),
      );
      return;
    }

    if (_gameState.hasBobbyPin) {
      _applyChoice(
        localizations.sceneOnePickLockOutput,
        _gameState
            .applyDelta(const GameStateDelta(awareness: 2, conviction: 1))
            .copyWith(doorOpened: true),
      );
      return;
    }

    if (_gameState.potionIngested && _gameState.health >= 65) {
      _applyChoice(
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
      nextAttempt == 1
          ? localizations.sceneOneCallForHelpFirstOutput
          : localizations.sceneOneCallForHelpRepeatOutput,
      _gameState.copyWith(callForHelpAttempts: nextAttempt),
    );
  }

  void _openSceneTwo() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneTwoView(initialGameState: _gameState),
      ),
    );
  }

  void _openSceneThree() {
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
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneOneRoute,
        progress: _chapterProgress,
        gameState: _gameState,
      ),
    );
  }
}
