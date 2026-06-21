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
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';

class SceneFourView extends StatefulWidget {
  const SceneFourView({
    super.key,
    this.initialGameState = const GameState.initial(),
  });

  final GameState initialGameState;

  @override
  State<SceneFourView> createState() => _SceneFourViewState();
}

class _SceneFourViewState extends State<SceneFourView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

  @override
  void initState() {
    super.initState();
    _gameState = widget.initialGameState;
    _restoreSceneHistory();
    unawaited(_saveAutosave(_gameState, sceneFourRoute));
  }

  void _restoreSceneHistory() {
    _eventOutputs
      ..clear()
      ..addAll(
        _gameState
            .narrativeHistoryForScene(sceneFourRoute)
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
        sceneRoute: sceneFourRoute,
        choiceLabel: choiceLabel,
        output: output,
      );
      _gameState = nextGameState;
    });
    unawaited(_saveAutosave(nextGameState, sceneFourRoute));
  }

  GameState _recordChoice(String choiceLabel) {
    final nextGameState = _gameState.addNarrativeHistoryEntry(
      sceneRoute: sceneFourRoute,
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
      return localizations.sceneFourBody;
    }

    return '${localizations.sceneFourBody}\n\n${_eventOutputs.join('\n\n')}';
  }

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    return [
      if (!_gameState.thirdCorpseFaceInspected)
        NarrativeChoice(
          label: localizations.sceneFourChoiceInspectFace,
          onSelected: () => _inspectFace(localizations),
        ),
      if (!_gameState.thirdCorpseHandsInspected)
        NarrativeChoice(
          label: localizations.sceneFourChoiceInspectHands,
          onSelected: () => _inspectHands(localizations),
        ),
      if (_gameState.thirdCorpseHandsInspected &&
          !_gameState.hasCharcoalMarkedCloth)
        NarrativeChoice(
          label: localizations.sceneFourChoiceTakeCloth,
          onSelected: () => _takeCloth(localizations),
        ),
      if (!_gameState.thirdCorpsePouchSearched)
        NarrativeChoice(
          label: localizations.sceneFourChoiceSearchPouch,
          onSelected: () => _searchPouch(localizations),
        ),
      if (_gameState.hasPlainIronKey &&
          !_gameState.thirdCorpsePlainKeyInspected)
        NarrativeChoice(
          label: localizations.sceneFourChoiceInspectPlainKey,
          onSelected: () => _inspectPlainKey(localizations),
        ),
      if (_gameState.hasStrangeThinKey &&
          !_gameState.thirdCorpseStrangeKeyInspected)
        NarrativeChoice(
          label: localizations.sceneFourChoiceInspectStrangeKey,
          onSelected: () => _inspectStrangeKey(localizations),
        ),
      if (_gameState.hasCleanBandage && !_gameState.bandageApplied)
        NarrativeChoice(
          label: localizations.sceneFourChoiceApplyBandage,
          onSelected: () => _applyBandage(localizations),
        ),
      if (_gameState.thirdCorpsePouchSearched &&
          !_gameState.thirdCorpseOintmentInspected)
        NarrativeChoice(
          label: localizations.sceneFourChoiceInspectClayBox,
          onSelected: () => _inspectClayBox(localizations),
        ),
      if (!_gameState.hasThreeKnotThread)
        NarrativeChoice(
          label: localizations.sceneFourChoiceTakeThreeKnotThread,
          onSelected: () => _takeThreeKnotThread(localizations),
        ),
      if (canCraftBobbyPin(_gameState))
        NarrativeChoice(
          label: localizations.sceneThreeChoiceCraftBobbyPin,
          onSelected: () => _craftBobbyPin(localizations),
        ),
      NarrativeChoice(
        label: localizations.sceneFourChoiceLeaveBody,
        onSelected: () => _leaveBody(localizations),
      ),
    ];
  }

  void _inspectFace(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceInspectFace,
      localizations.sceneFourInspectFaceOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(thirdCorpseFaceInspected: true),
    );
  }

  void _inspectHands(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceInspectHands,
      localizations.sceneFourInspectHandsOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(thirdCorpseHandsInspected: true),
    );
  }

  void _takeCloth(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceTakeCloth,
      localizations.sceneFourTakeClothOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(
            hasCharcoalMarkedCloth: true,
            diseaseSourceClueUnlocked: true,
          ),
    );
  }

  void _searchPouch(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceSearchPouch,
      localizations.sceneFourSearchPouchOutput,
      _gameState.copyWith(
        thirdCorpsePouchSearched: true,
        hasCleanBandage: true,
        hasPlainIronKey: true,
        hasStrangeThinKey: true,
        hasKey: true,
      ),
    );
  }

  void _inspectPlainKey(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceInspectPlainKey,
      localizations.sceneFourInspectPlainKeyOutput,
      _gameState.copyWith(thirdCorpsePlainKeyInspected: true),
    );
  }

  void _inspectStrangeKey(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceInspectStrangeKey,
      localizations.sceneFourInspectStrangeKeyOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(
            thirdCorpseStrangeKeyInspected: true,
            strangeKeyMemoryUnlocked: true,
          ),
    );
  }

  void _applyBandage(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceApplyBandage,
      localizations.sceneFourApplyBandageOutput,
      _gameState
          .applyDelta(const GameStateDelta(health: 15))
          .copyWith(bandageApplied: true),
    );
  }

  void _inspectClayBox(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceInspectClayBox,
      localizations.sceneFourInspectClayBoxOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(
            thirdCorpseOintmentInspected: true,
            hasElanorOintment: true,
            ointmentClueUnlocked: true,
          ),
    );
  }

  void _takeThreeKnotThread(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFourChoiceTakeThreeKnotThread,
      localizations.sceneFourTakeThreeKnotThreadOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(hasThreeKnotThread: true),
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
    final nextGameState = _recordChoice(localizations.sceneFourChoiceLeaveBody);
    unawaited(_saveAutosave(nextGameState, sceneOneRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneOneView(initialGameState: nextGameState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.sceneFourTitle,
      body: _sceneBody(localizations),
      choices: _choices(localizations),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        localizations,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneFourRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
