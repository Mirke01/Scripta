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

class SceneFiveView extends StatefulWidget {
  const SceneFiveView({
    super.key,
    this.initialGameState = const GameState.initial(),
  });

  final GameState initialGameState;

  @override
  State<SceneFiveView> createState() => _SceneFiveViewState();
}

class _SceneFiveViewState extends State<SceneFiveView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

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
            .narrativeHistoryForScene(sceneFiveRoute)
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
        sceneRoute: sceneFiveRoute,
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
        routeName: sceneFiveRoute,
        progress: calculateMpChapterOneProgress(gameState),
        gameState: gameState,
        savedAt: DateTime.now(),
        isAutosave: true,
      ),
    );
  }

  String _sceneBody(AppLocalizations localizations) {
    final opening = _gameState.doorOpenedByForce
        ? localizations.sceneFiveForcedBody
        : localizations.sceneFiveQuietBody;
    if (_eventOutputs.isEmpty) {
      return opening;
    }

    return '$opening\n\n${_eventOutputs.join('\n\n')}';
  }

  bool get _resolved {
    return _gameState.sceneFiveChildDead ||
        _gameState.sceneFiveTookChildAndRan ||
        _gameState.sceneFivePeacefulResolution ||
        _gameState.sceneFiveGuardSpared ||
        _gameState.sceneFiveGuardKilled ||
        _gameState.sceneFiveGuardWeaponTaken;
  }

  bool get _canBeatGuard {
    return _gameState.hasKnife &&
        _gameState.potionIngested &&
        _gameState.bandageApplied;
  }

  bool get _canAskAboutLine {
    return _gameState.wallCorpseLoveLetterRead ||
        _gameState.sceneFiveHealerMessageShown;
  }

  bool get _canTryPeacefulResolution {
    return _gameState.sceneFiveOintmentProved &&
        !_gameState.sceneFiveKnifeDrawn &&
        !_gameState.sceneFivePeacefulResolution;
  }

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    if (_resolved) {
      return const [];
    }

    return [
      if (!_gameState.sceneFiveSaidDontKnow)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceDontKnow,
          onSelected: () => _sayDontKnow(localizations),
        ),
      if (!_gameState.sceneFiveSaidWokeBelow)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceWokeBelow,
          onSelected: () => _sayWokeBelow(localizations),
        ),
      if (!_gameState.sceneFiveAskedChildAction)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceAskChildAction,
          onSelected: () => _askChildAction(localizations),
        ),
      if (!_gameState.sceneFiveOrderedDropKnife)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceDropKnife,
          onSelected: () => _orderDropKnife(localizations),
        ),
      if (!_gameState.doorOpenedByForce &&
          !_gameState.sceneFiveObservedSituation)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceObserve,
          onSelected: () => _observe(localizations),
        ),
      if (_gameState.sceneFiveSaidDontKnow &&
          !_gameState.sceneFiveAskedWhatHappened)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceAskWhatHappened,
          onSelected: () => _askWhatHappened(localizations),
        ),
      if ((_gameState.sceneFiveAskedChildAction ||
              _gameState.sceneFiveObservedSituation) &&
          !_gameState.sceneFiveChildHandInspected)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceInspectChildHand,
          onSelected: () => _inspectChildHand(localizations),
        ),
      if (_gameState.sceneFiveChildHandInspected &&
          _gameState.hasElanorOintment &&
          !_gameState.sceneFiveOintmentProved)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceProveOintment,
          onSelected: () => _proveOintment(localizations),
        ),
      if (_gameState.sceneFiveChildHandInspected &&
          !_gameState.hasElanorOintment &&
          !_gameState.sceneFiveUncertainDiseaseClaim)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceUncertainDisease,
          onSelected: () => _claimUncertainty(localizations),
        ),
      if (_gameState.hasCharcoalMarkedCloth &&
          !_gameState.sceneFiveHealerMessageShown)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceShowHealerMessage,
          onSelected: () => _showHealerMessage(localizations),
        ),
      if (_canAskAboutLine && !_gameState.sceneFiveAskedLine)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceAskLine,
          onSelected: () => _askLine(localizations),
        ),
      if (_gameState.sceneFiveAskedLine &&
          !_gameState.sceneFiveAskedLineContents)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceAskLineContents,
          onSelected: () => _askLineContents(localizations),
        ),
      if ((_gameState.sceneFiveSaidWokeBelow ||
              _gameState.sceneFiveAskedChildAction ||
              _gameState.sceneFiveOintmentProved) &&
          !_gameState.sceneFiveMentionedEleanor)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceMentionEleanor,
          onSelected: () => _mentionEleanor(localizations),
        ),
      if (_gameState.sceneFiveMentionedEleanor &&
          _gameState.hasThreeKnotThread &&
          !_gameState.sceneFiveThreadShown)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceShowThread,
          onSelected: () => _showThread(localizations),
        ),
      if ((_gameState.sceneFiveOrderedDropKnife ||
              _gameState.sceneFiveObservedSituation) &&
          _gameState.hasKnife &&
          !_gameState.sceneFiveKnifeDrawn)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceDrawKnife,
          onSelected: () => _drawKnife(localizations),
        ),
      if (_gameState.sceneFiveKnifeDrawn) ...[
        NarrativeChoice(
          label: localizations.sceneFiveChoiceLowerKnife,
          onSelected: () => _lowerKnife(localizations),
        ),
        if (!_gameState.sceneFiveGuardThreatened)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceThreatenGuard,
            onSelected: () => _threatenGuard(localizations),
          ),
        if (_canBeatGuard && !_gameState.sceneFiveGuardDisarmed)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceAttackGuard,
            onSelected: () => _attackGuard(localizations),
          ),
      ],
      if (_gameState.sceneFiveGuardThreatened)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceTakeChildAndRun,
          onSelected: () => _takeChildAndRun(localizations),
        ),
      if (_gameState.sceneFiveGuardDisarmed) ...[
        NarrativeChoice(
          label: localizations.sceneFiveChoiceSpareGuard,
          onSelected: () => _spareGuard(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneFiveChoiceKillGuard,
          onSelected: () => _killGuard(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneFiveChoiceTakeWeapon,
          onSelected: () => _takeWeapon(localizations),
        ),
      ],
      if (_gameState.hasDarkPotion && !_gameState.sceneFivePotionGivenToChild)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceGivePotion,
          onSelected: () => _givePotion(localizations),
        ),
      if (_canTryPeacefulResolution)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceCalmGuard,
          onSelected: () => _calmGuard(localizations),
        ),
      NarrativeChoice(
        label: localizations.sceneFiveChoiceLetGuardKillChild,
        onSelected: () => _letGuardKillChild(localizations),
      ),
      NarrativeChoice(
        label: localizations.sceneFiveChoiceHelpGuard,
        onSelected: () => _helpGuard(localizations),
      ),
    ];
  }

  void _sayDontKnow(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceDontKnow,
      localizations.sceneFiveDontKnowOutput,
      _gameState.copyWith(sceneFiveSaidDontKnow: true),
    );
  }

  void _sayWokeBelow(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceWokeBelow,
      localizations.sceneFiveWokeBelowOutput,
      _gameState.copyWith(sceneFiveSaidWokeBelow: true, knowsEleanorName: true),
    );
  }

  void _askChildAction(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceAskChildAction,
      localizations.sceneFiveAskChildActionOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(sceneFiveAskedChildAction: true, knowsEleanorName: true),
    );
  }

  void _orderDropKnife(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceDropKnife,
      localizations.sceneFiveDropKnifeOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 1))
          .copyWith(sceneFiveOrderedDropKnife: true),
    );
  }

  void _observe(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceObserve,
      localizations.sceneFiveObserveOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneFiveObservedSituation: true),
    );
  }

  void _askWhatHappened(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceAskWhatHappened,
      localizations.sceneFiveAskWhatHappenedOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneFiveAskedWhatHappened: true),
    );
  }

  void _inspectChildHand(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceInspectChildHand,
      localizations.sceneFiveInspectChildHandOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneFiveChildHandInspected: true),
    );
  }

  void _proveOintment(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceProveOintment,
      _gameState.knowsEleanorName
          ? localizations.sceneFiveProveOintmentEleanorOutput
          : localizations.sceneFiveProveOintmentHealerOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1, awareness: 1))
          .copyWith(
            sceneFiveOintmentProved: true,
            sceneFiveGuardDoubtCreated: true,
          ),
    );
  }

  void _claimUncertainty(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceUncertainDisease,
      localizations.sceneFiveUncertainDiseaseOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(sceneFiveUncertainDiseaseClaim: true),
    );
  }

  void _showHealerMessage(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceShowHealerMessage,
      _gameState.knowsEleanorName
          ? localizations.sceneFiveShowHealerMessageEleanorOutput
          : localizations.sceneFiveShowHealerMessageOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(
            sceneFiveHealerMessageShown: true,
            sceneFiveGuardDoubtCreated: true,
          ),
    );
  }

  void _askLine(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceAskLine,
      localizations.sceneFiveAskLineOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 2))
          .copyWith(sceneFiveAskedLine: true, sceneFiveGuardDoubtCreated: true),
    );
  }

  void _askLineContents(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceAskLineContents,
      localizations.sceneFiveAskLineContentsOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 2))
          .copyWith(sceneFiveAskedLineContents: true),
    );
  }

  void _mentionEleanor(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceMentionEleanor,
      localizations.sceneFiveMentionEleanorOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(knowsEleanorName: true, sceneFiveMentionedEleanor: true),
    );
  }

  void _showThread(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceShowThread,
      _gameState.knowsEleanorName
          ? localizations.sceneFiveShowThreadEleanorOutput
          : localizations.sceneFiveShowThreadOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(
            sceneFiveThreadShown: true,
            sceneFiveGuardDoubtCreated: true,
          ),
    );
  }

  void _drawKnife(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceDrawKnife,
      localizations.sceneFiveDrawKnifeOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 1, conviction: 1))
          .copyWith(sceneFiveKnifeDrawn: true),
    );
  }

  void _lowerKnife(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceLowerKnife,
      localizations.sceneFiveLowerKnifeOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(sceneFiveKnifeDrawn: false),
    );
  }

  void _threatenGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceThreatenGuard,
      localizations.sceneFiveThreatenGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 2))
          .copyWith(sceneFiveGuardThreatened: true),
    );
  }

  void _attackGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceAttackGuard,
      localizations.sceneFiveAttackGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 2, health: -15))
          .copyWith(sceneFiveGuardDisarmed: true),
    );
  }

  void _spareGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceSpareGuard,
      localizations.sceneFiveSpareGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 2))
          .copyWith(sceneFiveGuardSpared: true),
    );
  }

  void _killGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceKillGuard,
      localizations.sceneFiveKillGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 3, empathy: -2))
          .copyWith(sceneFiveGuardKilled: true),
    );
  }

  void _takeWeapon(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceTakeWeapon,
      localizations.sceneFiveTakeWeaponOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 1))
          .copyWith(sceneFiveGuardWeaponTaken: true, hasKnife: true),
    );
  }

  void _givePotion(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceGivePotion,
      localizations.sceneFiveGivePotionOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 2, awareness: 2))
          .copyWith(
            hasDarkPotion: false,
            sceneFivePotionGivenToChild: true,
            sceneFivePotionHelpedChild: true,
          ),
    );
  }

  void _letGuardKillChild(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceLetGuardKillChild,
      localizations.sceneFiveLetGuardKillChildOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: -3, ruthlessness: 2))
          .copyWith(sceneFiveChildDead: true),
    );
  }

  void _helpGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceHelpGuard,
      localizations.sceneFiveHelpGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: -3, ruthlessness: 3))
          .copyWith(sceneFiveChildDead: true, sceneFiveHelpedGuard: true),
    );
  }

  void _takeChildAndRun(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceTakeChildAndRun,
      localizations.sceneFiveTakeChildAndRunOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: 2, conviction: 2, health: -10),
          )
          .copyWith(sceneFiveTookChildAndRan: true),
    );
  }

  void _calmGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceCalmGuard,
      localizations.sceneFiveCalmGuardOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: 3, awareness: 1, influence: 1),
          )
          .copyWith(
            sceneFivePeacefulResolution: true,
            sceneFiveGuardDoubtCreated: true,
            hasGuardToken: true,
            oldMillRouteKnown: true,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.sceneFiveTitle,
      body: _sceneBody(localizations),
      choices: _choices(localizations),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        localizations,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneFiveRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
