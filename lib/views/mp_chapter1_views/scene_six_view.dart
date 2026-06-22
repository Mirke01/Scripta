import 'dart:async';

import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_history.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';

class SceneSixView extends StatefulWidget {
  const SceneSixView({
    super.key,
    this.initialGameState = const GameState.initial(),
  });

  final GameState initialGameState;

  @override
  State<SceneSixView> createState() => _SceneSixViewState();
}

class _SceneSixViewState extends State<SceneSixView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

  bool get _unaIsWithPlayer => _gameState.sceneFiveChildTravelsWithPlayer;
  bool get _isOpeningMoment => _eventOutputs.isEmpty;

  @override
  void initState() {
    super.initState();
    _gameState = widget.initialGameState;
    _restoreSceneHistory();
    unawaited(_saveAutosave(_gameState));
  }

  void _restoreSceneHistory() {
    _eventOutputs
      ..clear()
      ..addAll(
        _gameState
            .narrativeHistoryForScene(sceneSixRoute)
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
        sceneRoute: sceneSixRoute,
        choiceLabel: choiceLabel,
        output: output,
      );
      _gameState = nextGameState;
    });
    unawaited(_saveAutosave(nextGameState));
  }

  Future<void> _saveAutosave(GameState gameState) async {
    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (activeGameSlot == null) {
      return;
    }

    await LocalStorageService.saveChapterAutosave(
      GameSaveSnapshot(
        gameSlot: activeGameSlot,
        chapterId: _mpChapterOneId,
        routeName: sceneSixRoute,
        progress: calculateMpChapterOneProgress(gameState),
        gameState: gameState,
        savedAt: DateTime.now(),
        isAutosave: true,
      ),
    );
  }

  String _sceneBody(AppLocalizations localizations) {
    final opening = _unaIsWithPlayer
        ? localizations.sceneSixBodyWithUna
        : localizations.sceneSixBodyAlone;
    if (_eventOutputs.isEmpty) {
      return opening;
    }

    return '$opening\n\n${_eventOutputs.join('\n\n')}';
  }

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    return [
      if (_unaIsWithPlayer &&
          _isOpeningMoment &&
          _gameState.empathy >= 4 &&
          !_gameState.sceneSixReassuredUna)
        NarrativeChoice(
          label: localizations.sceneSixChoiceReassureUna,
          onSelected: () => _reassureUna(localizations),
        ),
      if (_isOpeningMoment && !_gameState.sceneSixHeardDeadClaim)
        NarrativeChoice(
          label: localizations.sceneSixChoiceHeardThatToday,
          onSelected: () => _heardThatToday(localizations),
        ),
      if (_gameState.sceneSixHeardDeadClaim &&
          _gameState.awareness >= 5 &&
          !_gameState.sceneSixAskedFearMemory)
        NarrativeChoice(
          label: localizations.sceneSixChoiceAskFearMemory,
          onSelected: () => _askFearMemory(localizations),
        ),
      if (!_gameState.sceneSixAskedMaraIdentity)
        NarrativeChoice(
          label: localizations.sceneSixChoiceWhoAreYou,
          onSelected: () => _askMaraIdentity(localizations),
        ),
      if ((_gameState.knowsEleanorName ||
              _gameState.sceneSixAskedMaraIdentity) &&
          !_gameState.sceneSixAskedAboutEleanor)
        NarrativeChoice(
          label: localizations.sceneSixChoiceKnewEleanor,
          onSelected: () => _askAboutEleanor(localizations),
        ),
      if (_gameState.hasThreeKnotThread && !_gameState.sceneSixShowedThread)
        NarrativeChoice(
          label: localizations.sceneSixChoiceShowThread,
          onSelected: () => _showThread(localizations),
        ),
      if (_gameState.sceneSixAskedAboutEleanor &&
          !_gameState.sceneSixAskedAboutSelf)
        NarrativeChoice(
          label: localizations.sceneSixChoiceAskAboutSelf,
          onSelected: () => _askAboutSelf(localizations),
        ),
      if (_gameState.sceneSixAskedAboutSelf &&
          !_gameState.sceneSixAskedWhySaved)
        NarrativeChoice(
          label: localizations.sceneSixChoiceWhySaveMe,
          onSelected: () => _askWhySaved(localizations),
        ),
      if (!_gameState.sceneSixAskedSickness)
        NarrativeChoice(
          label: localizations.sceneSixChoiceAskSickness,
          onSelected: () => _askSickness(localizations),
        ),
      if (!_unaIsWithPlayer && !_gameState.sceneSixAddressedMissingUna) ...[
        NarrativeChoice(
          label: localizations.sceneSixChoiceSheChoseAnotherPath,
          onSelected: () => _sayUnaChoseAnotherPath(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSixChoiceHelpMeHelpHer,
          onSelected: () => _askHelpForUna(localizations),
        ),
      ],
      if (!_gameState.sceneSixEnteredMill)
        NarrativeChoice(
          label: localizations.sceneSixChoiceEnterMill,
          onSelected: () => _enterMill(localizations),
        ),
      if (_gameState.sceneSixEnteredMill && !_gameState.sceneSixAskedSoundBelow)
        NarrativeChoice(
          label: localizations.sceneSixChoiceAskSoundBelow,
          onSelected: () => _askSoundBelow(localizations),
        ),
    ];
  }

  void _reassureUna(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceReassureUna,
      localizations.sceneSixReassureUnaOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1, influence: 1))
          .copyWith(sceneSixReassuredUna: true),
    );
  }

  void _heardThatToday(AppLocalizations localizations) {
    final output = _gameState.awareness >= 5
        ? '${localizations.sceneSixHeardThatTodayOutput}\n\n${localizations.sceneSixFearMemoryUnlockedOutput}'
        : localizations.sceneSixHeardThatTodayOutput;
    _applyChoice(
      localizations.sceneSixChoiceHeardThatToday,
      output,
      _gameState.copyWith(sceneSixHeardDeadClaim: true),
    );
  }

  void _askFearMemory(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceAskFearMemory,
      localizations.sceneSixAskFearMemoryOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSixAskedFearMemory: true),
    );
  }

  void _askMaraIdentity(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceWhoAreYou,
      localizations.sceneSixWhoAreYouOutput,
      _gameState.copyWith(
        sceneSixAskedMaraIdentity: true,
        knowsEleanorName: true,
      ),
    );
  }

  void _askAboutEleanor(AppLocalizations localizations) {
    final output = _unaIsWithPlayer
        ? '${localizations.sceneSixKnewEleanorOutput}\n\n${localizations.sceneSixUnaFeverOutput}'
        : localizations.sceneSixKnewEleanorOutput;
    final delta = _gameState.empathy >= 5
        ? const GameStateDelta(empathy: 1, influence: 1)
        : const GameStateDelta(empathy: 1);
    _applyChoice(
      localizations.sceneSixChoiceKnewEleanor,
      output,
      _gameState
          .applyDelta(delta)
          .copyWith(
            sceneSixAskedAboutEleanor: true,
            sceneSixBitterWaterStarted: _unaIsWithPlayer,
          ),
    );
  }

  void _showThread(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceShowThread,
      localizations.sceneSixShowThreadOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1, influence: 1))
          .copyWith(sceneSixShowedThread: true),
    );
  }

  void _askAboutSelf(AppLocalizations localizations) {
    final hasStrongWill = _gameState.conviction >= 5;
    final output = hasStrongWill
        ? '${localizations.sceneSixAskAboutSelfOutput}\n\n${localizations.sceneSixFragmentedMemoryOutput}'
        : localizations.sceneSixAskAboutSelfOutput;
    _applyChoice(
      localizations.sceneSixChoiceAskAboutSelf,
      output,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(
            sceneSixAskedAboutSelf: true,
            fragmentedMemoryUnlocked:
                _gameState.fragmentedMemoryUnlocked || hasStrongWill,
          ),
    );
  }

  void _askWhySaved(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceWhySaveMe,
      localizations.sceneSixWhySaveMeOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSixAskedWhySaved: true),
    );
  }

  void _askSickness(AppLocalizations localizations) {
    final output = _gameState.awareness >= 6
        ? '${localizations.sceneSixAskSicknessOutput}\n\n${localizations.sceneSixSicknessHighAwarenessOutput}'
        : localizations.sceneSixAskSicknessOutput;
    _applyChoice(
      localizations.sceneSixChoiceAskSickness,
      output,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 2))
          .copyWith(sceneSixAskedSickness: true),
    );
  }

  void _sayUnaChoseAnotherPath(AppLocalizations localizations) {
    final output = _gameState.empathy >= 6
        ? '${localizations.sceneSixSheChoseAnotherPathOutput}\n\n${localizations.sceneSixMissingUnaGuiltUnlockedOutput}'
        : localizations.sceneSixSheChoseAnotherPathOutput;
    _applyChoice(
      localizations.sceneSixChoiceSheChoseAnotherPath,
      output,
      _gameState
          .applyDelta(const GameStateDelta(empathy: -1))
          .copyWith(sceneSixAddressedMissingUna: true),
    );
  }

  void _askHelpForUna(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceHelpMeHelpHer,
      localizations.sceneSixHelpMeHelpHerOutput,
      _gameState
          .applyDelta(const GameStateDelta(influence: 1))
          .copyWith(sceneSixAddressedMissingUna: true),
    );
  }

  void _enterMill(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceEnterMill,
      localizations.sceneSixEnterMillOutput,
      _gameState.copyWith(sceneSixEnteredMill: true),
    );
  }

  void _askSoundBelow(AppLocalizations localizations) {
    final output = _gameState.awareness >= 7
        ? '${localizations.sceneSixAskSoundBelowOutput}\n\n${localizations.sceneSixSoundHighAwarenessOutput}'
        : localizations.sceneSixAskSoundBelowOutput;
    _applyChoice(
      localizations.sceneSixChoiceAskSoundBelow,
      output,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSixAskedSoundBelow: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.sceneSixTitle,
      body: _sceneBody(localizations),
      choices: _choices(localizations),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        localizations,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneSixRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
