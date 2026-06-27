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

class SceneSevenView extends StatefulWidget {
  const SceneSevenView({
    super.key,
    this.initialGameState = const GameState.initial(),
  });

  final GameState initialGameState;

  @override
  State<SceneSevenView> createState() => _SceneSevenViewState();
}

class _SceneSevenViewState extends State<SceneSevenView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

  bool get _tavernConflictResolved =>
      _gameState.sceneSevenDefendedTavernkeeper ||
      _gameState.sceneSevenStayedNeutral ||
      _gameState.sceneSevenJoinedBullies;

  bool get _questResolved =>
      _gameState.sceneSevenRefusedReward ||
      _gameState.sceneSevenTookReward ||
      _gameState.sceneSevenDemandedSexualPayment ||
      _gameState.sceneSevenChildAbandoned;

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
            .narrativeHistoryForScene(sceneSevenRoute)
            .map((entry) => entry.output),
      );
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
        routeName: sceneSevenRoute,
        progress: calculateMpChapterOneProgress(gameState),
        gameState: gameState,
        savedAt: DateTime.now(),
        isAutosave: true,
      ),
    );
  }

  void _applyChoice(String choiceLabel, String output, GameState gameState) {
    late GameState nextGameState;
    setState(() {
      _eventOutputs.add(output);
      nextGameState = gameState.addNarrativeHistoryEntry(
        sceneRoute: sceneSevenRoute,
        choiceLabel: choiceLabel,
        output: output,
      );
      _gameState = nextGameState;
    });
    unawaited(_saveAutosave(nextGameState));
  }

  String _sceneBody(AppLocalizations localizations) {
    if (_eventOutputs.isEmpty) {
      return localizations.sceneSevenBody;
    }

    return '${localizations.sceneSevenBody}\n\n${_eventOutputs.join('\n\n')}';
  }

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    return [
      if (!_tavernConflictResolved) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceDefendTavernkeeper,
          onSelected: () => _defendTavernkeeper(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceStayNeutral,
          onSelected: () => _stayNeutral(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceJoinBullies,
          onSelected: () => _joinBullies(localizations),
        ),
      ],
      if (_tavernConflictResolved && !_gameState.sceneSevenMetJana)
        NarrativeChoice(
          label: localizations.sceneSevenChoiceSpeakWithJana,
          onSelected: () => _speakWithJana(localizations),
        ),
      if (_gameState.sceneSevenMetJana &&
          !_gameState.sceneSevenAcceptedChildQuest &&
          !_gameState.sceneSevenRefusedChildQuest) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceAcceptChildQuest,
          onSelected: () => _acceptChildQuest(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceAskReward,
          onSelected: () => _askReward(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceRefuseChildQuest,
          onSelected: () => _refuseChildQuest(localizations),
        ),
      ],
      if (_gameState.sceneSevenAcceptedChildQuest &&
          !_gameState.sceneSevenFoundChildClue)
        NarrativeChoice(
          label: _gameState.sceneSevenJoinedBullies
              ? localizations.sceneSevenChoiceAskBulliesAboutChild
              : localizations.sceneSevenChoiceSearchTavernYard,
          onSelected: () => _findChildClue(localizations),
        ),
      if (_gameState.sceneSevenFoundChildClue &&
          !_gameState.sceneSevenConfrontedBullies)
        NarrativeChoice(
          label: localizations.sceneSevenChoiceConfrontBullies,
          onSelected: () => _confrontBullies(localizations),
        ),
      if (_gameState.sceneSevenConfrontedBullies &&
          !_gameState.sceneSevenChildRescued &&
          !_gameState.sceneSevenChildAbandoned) ...[
        if (_gameState.sceneSevenJoinedBullies)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceBetrayBullies,
            onSelected: () => _betrayBullies(localizations),
          )
        else
          NarrativeChoice(
            label: localizations.sceneSevenChoiceRescueChild,
            onSelected: () => _rescueChild(localizations),
          ),
        if (_gameState.sceneSevenJoinedBullies)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceStayWithBullies,
            onSelected: () => _stayWithBullies(localizations),
          ),
      ],
      if (_gameState.sceneSevenChildRescued && !_questResolved) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceReturnChildRefuseReward,
          onSelected: () => _returnChildRefuseReward(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceReturnChildTakeReward,
          onSelected: () => _returnChildTakeReward(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceDemandSexualPayment,
          onSelected: () => _demandSexualPayment(localizations),
        ),
      ],
    ];
  }

  void _defendTavernkeeper(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceDefendTavernkeeper,
      localizations.sceneSevenDefendTavernkeeperOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1, influence: 1))
          .copyWith(sceneSevenDefendedTavernkeeper: true),
    );
  }

  void _stayNeutral(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceStayNeutral,
      localizations.sceneSevenStayNeutralOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSevenStayedNeutral: true),
    );
  }

  void _joinBullies(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceJoinBullies,
      localizations.sceneSevenJoinBulliesOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 2, influence: 1))
          .copyWith(sceneSevenJoinedBullies: true),
    );
  }

  void _speakWithJana(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceSpeakWithJana,
      localizations.sceneSevenSpeakWithJanaOutput,
      _gameState.copyWith(sceneSevenMetJana: true),
    );
  }

  void _acceptChildQuest(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAcceptChildQuest,
      localizations.sceneSevenAcceptChildQuestOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(sceneSevenAcceptedChildQuest: true),
    );
  }

  void _askReward(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAskReward,
      localizations.sceneSevenAskRewardOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSevenAcceptedChildQuest: true),
    );
  }

  void _refuseChildQuest(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceRefuseChildQuest,
      localizations.sceneSevenRefuseChildQuestOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: -1))
          .copyWith(sceneSevenRefusedChildQuest: true),
    );
  }

  void _findChildClue(AppLocalizations localizations) {
    final output = _gameState.sceneSevenJoinedBullies
        ? localizations.sceneSevenAskBulliesAboutChildOutput
        : localizations.sceneSevenSearchTavernYardOutput;
    _applyChoice(
      _gameState.sceneSevenJoinedBullies
          ? localizations.sceneSevenChoiceAskBulliesAboutChild
          : localizations.sceneSevenChoiceSearchTavernYard,
      output,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSevenFoundChildClue: true),
    );
  }

  void _confrontBullies(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceConfrontBullies,
      localizations.sceneSevenConfrontBulliesOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 1))
          .copyWith(sceneSevenConfrontedBullies: true),
    );
  }

  void _rescueChild(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceRescueChild,
      localizations.sceneSevenRescueChildOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 2, conviction: 1))
          .copyWith(sceneSevenChildRescued: true),
    );
  }

  void _betrayBullies(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceBetrayBullies,
      localizations.sceneSevenBetrayBulliesOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: 1, ruthlessness: 1, conviction: 1),
          )
          .copyWith(
            sceneSevenBetrayedBullies: true,
            sceneSevenChildRescued: true,
          ),
    );
  }

  void _stayWithBullies(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceStayWithBullies,
      localizations.sceneSevenStayWithBulliesOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 2, empathy: -2))
          .copyWith(sceneSevenChildAbandoned: true),
    );
  }

  void _returnChildRefuseReward(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceReturnChildRefuseReward,
      localizations.sceneSevenReturnChildRefuseRewardOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 2, influence: 1))
          .copyWith(sceneSevenRefusedReward: true),
    );
  }

  void _returnChildTakeReward(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceReturnChildTakeReward,
      localizations.sceneSevenReturnChildTakeRewardOutput,
      _gameState.copyWith(sceneSevenTookReward: true),
    );
  }

  void _demandSexualPayment(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceDemandSexualPayment,
      localizations.sceneSevenDemandSexualPaymentOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 3, empathy: -2))
          .copyWith(
            sceneSevenDemandedSexualPayment: true,
            fragmentedMemoryUnlocked: true,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.sceneSevenTitle,
      body: _sceneBody(localizations),
      choices: _choices(localizations),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        localizations,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneSevenRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
