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
import 'package:scripta/views/mp_chapter1_views/scene_one_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_three_view.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';

class SceneTwoView extends StatefulWidget {
  const SceneTwoView({
    super.key,
    this.initialGameState = const GameState.initial(),
  });

  final GameState initialGameState;

  @override
  State<SceneTwoView> createState() => _SceneTwoViewState();
}

class _SceneTwoViewState extends State<SceneTwoView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

  @override
  void initState() {
    super.initState();
    _gameState = widget.initialGameState;
    _restoreSceneHistory();
    unawaited(_saveAutosave(_gameState, sceneTwoRoute));
  }

  void _restoreSceneHistory() {
    _eventOutputs
      ..clear()
      ..addAll(
        _gameState
            .narrativeHistoryForScene(sceneTwoRoute)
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
        sceneRoute: sceneTwoRoute,
        choiceLabel: choiceLabel,
        output: output,
      );
      _gameState = nextGameState;
    });
    unawaited(_saveAutosave(nextGameState, sceneTwoRoute));
  }

  GameState _recordChoice(String choiceLabel) {
    final nextGameState = _gameState.addNarrativeHistoryEntry(
      sceneRoute: sceneTwoRoute,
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
      return localizations.sceneTwoBody;
    }

    return '${localizations.sceneTwoBody}\n\n${_eventOutputs.join('\n\n')}';
  }

  bool get _knifeDecisionMade =>
      _gameState.hasKnife || _gameState.leftWallCorpseKnife;

  bool get _canSearchCorpseCarefully =>
      _gameState.wallCorpseCoatSearched &&
      _gameState.wallCorpseBootsSearched &&
      _knifeDecisionMade &&
      !_gameState.wallCorpseCarefullySearched;

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    return [
      if (!_gameState.wallCorpseCoatSearched)
        NarrativeChoice(
          label: localizations.sceneTwoChoiceSearchCoat,
          onSelected: () => _searchCoat(localizations),
        ),
      if (_gameState.hasCrumpledLoveLetter &&
          !_gameState.wallCorpseLoveLetterRead)
        NarrativeChoice(
          label: localizations.sceneTwoChoiceReadLetter,
          onSelected: () => _readLetter(localizations),
        ),
      if (!_gameState.wallCorpseBootsSearched)
        NarrativeChoice(
          label: localizations.sceneTwoChoiceSearchBoots,
          onSelected: () => _searchBoots(localizations),
        ),
      if (_gameState.wallCorpseBootsSearched && !_knifeDecisionMade) ...[
        NarrativeChoice(
          label: localizations.sceneTwoChoiceTakeKnife,
          onSelected: () => _takeKnife(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneTwoChoiceLeaveKnife,
          onSelected: () => _leaveKnife(localizations),
        ),
      ],
      if (_canSearchCorpseCarefully)
        NarrativeChoice(
          label: localizations.sceneTwoChoiceSearchCorpseCarefully,
          onSelected: () => _searchCorpseCarefully(localizations),
        ),
      if (canCraftBobbyPin(_gameState))
        NarrativeChoice(
          label: localizations.sceneThreeChoiceCraftBobbyPin,
          onSelected: () => _craftBobbyPin(localizations),
        ),
      NarrativeChoice(
        label: localizations.sceneTwoChoiceInspectDoorCorpse,
        onSelected: () => _openSceneThree(localizations),
      ),
      NarrativeChoice(
        label: localizations.sceneTwoChoiceLeaveBody,
        onSelected: () => _leaveBody(localizations),
      ),
    ];
  }

  void _searchCoat(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoChoiceSearchCoat,
      localizations.sceneTwoSearchCoatOutput,
      _gameState.copyWith(
        wallCorpseCoatSearched: true,
        hasCrumpledLoveLetter: true,
      ),
    );
  }

  void _readLetter(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoChoiceReadLetter,
      localizations.sceneTwoReadLetterOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(wallCorpseLoveLetterRead: true),
    );
  }

  void _searchBoots(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoChoiceSearchBoots,
      localizations.sceneTwoSearchBootsOutput,
      _gameState.copyWith(wallCorpseBootsSearched: true),
    );
  }

  void _takeKnife(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoChoiceTakeKnife,
      localizations.sceneTwoTakeKnifeOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 1))
          .copyWith(hasKnife: true),
    );
  }

  void _leaveKnife(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoChoiceLeaveKnife,
      localizations.sceneTwoLeaveKnifeOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(leftWallCorpseKnife: true),
    );
  }

  void _searchCorpseCarefully(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoChoiceSearchCorpseCarefully,
      localizations.sceneTwoSearchCorpseCarefullyOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(wallCorpseCarefullySearched: true, hasHalfThinRing: true),
    );
  }

  void _craftBobbyPin(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceCraftBobbyPin,
      localizations.sceneThreeCraftBobbyPinOutput,
      craftBobbyPin(_gameState),
    );
  }

  void _leaveBody(AppLocalizations localizations) {
    final nextGameState = _recordChoice(localizations.sceneTwoChoiceLeaveBody);
    unawaited(_saveAutosave(nextGameState, sceneOneRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneOneView(initialGameState: nextGameState),
      ),
    );
  }

  void _openSceneThree(AppLocalizations localizations) {
    final nextGameState = _recordChoice(
      localizations.sceneTwoChoiceInspectDoorCorpse,
    );
    unawaited(_saveAutosave(nextGameState, sceneThreeRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneThreeView(initialGameState: nextGameState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.sceneTwoTitle,
      body: _sceneBody(localizations),
      choices: _choices(localizations),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        localizations,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneTwoRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
