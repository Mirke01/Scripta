import 'dart:async';

import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_history.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/mp_chapter1_views/mp_travel_view.dart';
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
  late final GameState _sceneEntryGameState;
  final List<String> _eventOutputs = [];

  @override
  void initState() {
    super.initState();
    _gameState = widget.initialGameState;
    _sceneEntryGameState = _resetSceneFiveState(widget.initialGameState);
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

  GameState _resetSceneFiveState(GameState gameState) {
    return gameState.copyWith(
      sceneFiveSaidDontKnow: false,
      sceneFiveSaidWokeBelow: false,
      sceneFiveAskedChildAction: false,
      sceneFiveOrderedDropKnife: false,
      sceneFiveObservedSituation: false,
      sceneFiveAskedWhatHappened: false,
      sceneFiveChildHandInspected: false,
      sceneFiveOintmentProved: false,
      sceneFiveUncertainDiseaseClaim: false,
      sceneFiveHealerMessageShown: false,
      sceneFiveAskedLine: false,
      sceneFiveAskedLineContents: false,
      sceneFiveMentionedEleanor: false,
      sceneFiveThreadShown: false,
      sceneFiveKnifeDrawn: false,
      sceneFiveKnifeDrawnOnce: false,
      sceneFiveKnifeLowered: false,
      sceneFiveGuardThreatened: false,
      sceneFiveGuardDisarmed: false,
      sceneFiveGuardSpared: false,
      sceneFiveGuardKilled: false,
      sceneFiveGuardWeaponTaken: false,
      sceneFivePotionGivenToChild: false,
      sceneFivePotionHelpedChild: false,
      sceneFiveChildDead: false,
      sceneFiveHelpedGuard: false,
      sceneFiveTookChildAndRan: false,
      sceneFivePeacefulResolution: false,
      sceneFiveGuardDoubtCreated: false,
      sceneFiveFailedToCalm: false,
      sceneFiveGuardManipulated: false,
      sceneFiveGuardBribed: false,
      sceneFiveAskedNearbyPlaces: false,
      sceneFiveAloneWithUna: false,
      sceneFiveChildTravelsWithPlayer: false,
      sceneFiveChildLeftBehind: false,
      sceneFivePlayerLeftAlone: false,
      hasGuardToken: false,
      oldMillRouteKnown: false,
      dryCreekRouteKnown: false,
      ravnicaRouteKnown: false,
      mpTravelDestinationChosen: false,
      narrativeHistory: gameState.narrativeHistory
          .where((entry) => entry.sceneRoute != sceneFiveRoute)
          .toList(growable: false),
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

  Future<void> _saveAutosave(
    GameState gameState, [
    String routeName = sceneFiveRoute,
  ]) async {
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

  void _resetAfterDeath(String output) {
    setState(() {
      _eventOutputs
        ..clear()
        ..add(output);
      _gameState = _sceneEntryGameState;
    });
    unawaited(_saveAutosave(_sceneEntryGameState));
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
    return _gameState.sceneFiveChildTravelsWithPlayer ||
        _gameState.sceneFiveChildLeftBehind ||
        _gameState.sceneFivePlayerLeftAlone;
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
    return _gameState.sceneFiveChildHandInspected &&
        !_gameState.sceneFiveKnifeDrawn &&
        !_gameState.sceneFivePeacefulResolution &&
        !_gameState.sceneFiveFailedToCalm;
  }

  bool get _identityChoiceAvailable {
    return !_gameState.sceneFiveSaidDontKnow &&
        !_gameState.sceneFiveSaidWokeBelow &&
        !_gameState.sceneFiveAskedChildAction &&
        !_gameState.sceneFiveOrderedDropKnife &&
        !_gameState.sceneFiveAskedWhatHappened &&
        !_gameState.sceneFiveChildHandInspected &&
        !_gameState.sceneFiveKnifeDrawnOnce &&
        !_gameState.sceneFivePotionGivenToChild;
  }

  bool get _hasLootForBargain {
    return _gameState.hasSmallCoins ||
        _gameState.hasHalfThinRing ||
        _gameState.hasThreeKnotThread;
  }

  bool get _childCanStillTravel {
    return !_gameState.sceneFiveChildDead &&
        (_gameState.sceneFiveAloneWithUna ||
            _gameState.sceneFiveTookChildAndRan ||
            _gameState.sceneFiveGuardKilled);
  }

  bool get _guardCanGiveDirections {
    return _gameState.sceneFivePeacefulResolution ||
        _gameState.sceneFiveHelpedGuard ||
        _gameState.sceneFiveGuardBribed;
  }

  bool get _deadChildAftermath {
    return _gameState.sceneFiveChildDead && !_gameState.sceneFiveFailedToCalm;
  }

  bool get _readyToTravel {
    return _gameState.sceneFiveChildTravelsWithPlayer ||
        _gameState.sceneFiveChildLeftBehind ||
        _gameState.sceneFivePlayerLeftAlone;
  }

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    if (_resolved) {
      return const [];
    }

    if (_gameState.sceneFiveGuardDisarmed) {
      return [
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
      ];
    }

    if (_childCanStillTravel) {
      return [
        if (!_gameState.sceneFiveAskedNearbyPlaces)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceAskUnaWhereToGo,
            onSelected: () => _askUnaWhereToGo(localizations),
          ),
        if (_gameState.sceneFiveAskedNearbyPlaces) ...[
          NarrativeChoice(
            label: localizations.sceneFiveChoiceTravelWithUna,
            onSelected: () => _travelWithUna(localizations),
          ),
          NarrativeChoice(
            label: localizations.sceneFiveChoiceLeaveUnaBehind,
            onSelected: () => _leaveUnaBehind(localizations),
          ),
        ],
      ];
    }

    if (_gameState.sceneFivePeacefulResolution) {
      return [
        if (!_gameState.sceneFiveAskedNearbyPlaces)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceAskGuardWhereToGo,
            onSelected: () => _askGuardWhereToGo(localizations),
          ),
        NarrativeChoice(
          label: localizations.sceneFiveChoiceLeaveUnaWithGuard,
          onSelected: () => _leaveUnaWithGuard(localizations),
        ),
      ];
    }

    if (_deadChildAftermath && !_gameState.sceneFiveFailedToCalm) {
      return [
        if (_guardCanGiveDirections && !_gameState.sceneFiveAskedNearbyPlaces)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceAskGuardWhereToGo,
            onSelected: () => _askGuardWhereToGo(localizations),
          ),
        NarrativeChoice(
          label: localizations.sceneFiveChoiceLeave,
          onSelected: () => _leaveAlone(localizations),
        ),
      ];
    }

    if (_gameState.sceneFiveFailedToCalm) {
      return [
        if (_gameState.hasKnife)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceDuelGuard,
            onSelected: () => _duelGuard(localizations),
          ),
        NarrativeChoice(
          label: localizations.sceneFiveChoiceManipulateGuard,
          onSelected: () => _manipulateGuard(localizations),
        ),
        if (_hasLootForBargain)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceTradeLoot,
            onSelected: () => _tradeLoot(localizations),
          ),
      ];
    }

    return [
      if (_identityChoiceAvailable)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceDontKnow,
          onSelected: () => _sayDontKnow(localizations),
        ),
      if (_identityChoiceAvailable)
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
      if (_gameState.sceneFiveSaidDontKnow &&
          !_gameState.sceneFiveAskedWhatHappened)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceAskWhatHappened,
          onSelected: () => _askWhatHappened(localizations),
        ),
      if ((_gameState.sceneFiveAskedChildAction ||
              _gameState.sceneFiveAskedWhatHappened) &&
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
              _gameState.sceneFiveUncertainDiseaseClaim) &&
          _gameState.hasKnife &&
          !_gameState.sceneFiveKnifeDrawnOnce)
        NarrativeChoice(
          label: localizations.sceneFiveChoiceDrawKnife,
          onSelected: () => _drawKnife(localizations),
        ),
      if (_gameState.sceneFiveKnifeDrawn) ...[
        if (!_gameState.sceneFiveKnifeLowered)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceLowerKnife,
            onSelected: () => _lowerKnife(localizations),
          ),
        if (!_gameState.sceneFiveGuardThreatened)
          NarrativeChoice(
            label: localizations.sceneFiveChoiceThreatenGuard,
            onSelected: () => _threatenGuard(localizations),
          ),
        if (!_gameState.sceneFiveGuardDisarmed)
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
          .copyWith(sceneFiveKnifeDrawn: true, sceneFiveKnifeDrawnOnce: true),
    );
  }

  void _lowerKnife(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceLowerKnife,
      localizations.sceneFiveLowerKnifeOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(sceneFiveKnifeDrawn: false, sceneFiveKnifeLowered: true),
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
    if (!_canBeatGuard) {
      _resetAfterDeath(localizations.sceneFiveGuardKillsYouOutput);
      return;
    }

    if (_gameState.sceneFiveFailedToCalm) {
      _applyChoice(
        localizations.sceneFiveChoiceDuelGuard,
        localizations.sceneFiveDuelGuardOutput,
        _gameState
            .applyDelta(
              const GameStateDelta(ruthlessness: 1, conviction: 2, health: -20),
            )
            .copyWith(
              sceneFiveFailedToCalm: false,
              sceneFiveGuardKilled: true,
              sceneFiveKnifeDrawn: false,
            ),
      );
      return;
    }

    _applyChoice(
      localizations.sceneFiveChoiceAttackGuard,
      localizations.sceneFiveAttackGuardOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: 1, conviction: 2, health: -15),
          )
          .copyWith(sceneFiveGuardDisarmed: true),
    );
  }

  void _spareGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceSpareGuard,
      localizations.sceneFiveSpareGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 2, conviction: 1))
          .copyWith(
            sceneFiveGuardDisarmed: false,
            sceneFiveGuardSpared: true,
            sceneFiveAloneWithUna: true,
          ),
    );
  }

  void _killGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceKillGuard,
      localizations.sceneFiveKillGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 3, empathy: -2))
          .copyWith(
            sceneFiveGuardDisarmed: false,
            sceneFiveGuardKilled: true,
            sceneFiveKnifeDrawn: false,
          ),
    );
  }

  void _takeWeapon(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceTakeWeapon,
      localizations.sceneFiveTakeWeaponOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 1, conviction: 1))
          .copyWith(
            sceneFiveGuardDisarmed: false,
            sceneFiveGuardWeaponTaken: true,
            sceneFiveAloneWithUna: true,
            hasKnife: true,
          ),
    );
  }

  void _givePotion(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceGivePotion,
      localizations.sceneFiveGivePotionOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: 2, awareness: 2, conviction: 1),
          )
          .copyWith(
            hasDarkPotion: false,
            sceneFivePotionGivenToChild: true,
            sceneFivePotionHelpedChild: true,
          ),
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
    if (_gameState.health < 55) {
      _resetAfterDeath(localizations.sceneFiveTakeChildAndRunFailedOutput);
      return;
    }

    _applyChoice(
      localizations.sceneFiveChoiceTakeChildAndRun,
      localizations.sceneFiveTakeChildAndRunOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: 2, conviction: 2, health: -10),
          )
          .copyWith(
            sceneFiveTookChildAndRan: true,
            sceneFiveAloneWithUna: true,
          ),
    );
  }

  void _calmGuard(AppLocalizations localizations) {
    if (!_gameState.sceneFiveOintmentProved) {
      _applyChoice(
        localizations.sceneFiveChoiceCalmGuard,
        localizations.sceneFiveCalmGuardFailedOutput,
        _gameState
            .applyDelta(const GameStateDelta(empathy: -1, conviction: -1))
            .copyWith(
              sceneFiveChildDead: true,
              sceneFiveFailedToCalm: true,
              sceneFiveKnifeDrawn: false,
            ),
      );
      return;
    }

    _applyChoice(
      localizations.sceneFiveChoiceCalmGuard,
      localizations.sceneFiveCalmGuardOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: 2, awareness: 1, influence: 2),
          )
          .copyWith(
            sceneFivePeacefulResolution: true,
            sceneFiveGuardDoubtCreated: true,
          ),
    );
  }

  void _duelGuard(AppLocalizations localizations) {
    _attackGuard(localizations);
  }

  void _manipulateGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceManipulateGuard,
      localizations.sceneFiveManipulateGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 2, influence: 2))
          .copyWith(
            sceneFiveFailedToCalm: false,
            sceneFiveGuardManipulated: true,
            sceneFiveKnifeDrawn: false,
          ),
    );
  }

  GameState _removeBargainLoot(GameState gameState) {
    if (gameState.hasSmallCoins) {
      return gameState.copyWith(hasSmallCoins: false);
    }
    if (gameState.hasHalfThinRing) {
      return gameState.copyWith(hasHalfThinRing: false);
    }
    return gameState.copyWith(hasThreeKnotThread: false);
  }

  void _tradeLoot(AppLocalizations localizations) {
    final gameStateWithoutPayment = _removeBargainLoot(_gameState);
    _applyChoice(
      localizations.sceneFiveChoiceTradeLoot,
      localizations.sceneFiveTradeLootOutput,
      gameStateWithoutPayment
          .applyDelta(
            const GameStateDelta(empathy: -1, conviction: -1, influence: 1),
          )
          .copyWith(
            sceneFiveFailedToCalm: false,
            sceneFiveGuardBribed: true,
            sceneFiveKnifeDrawn: false,
          ),
    );
  }

  void _askUnaWhereToGo(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceAskUnaWhereToGo,
      localizations.sceneFiveAskUnaWhereToGoOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1, awareness: 1))
          .copyWith(
            sceneFiveAskedNearbyPlaces: true,
            dryCreekRouteKnown: true,
            oldMillRouteKnown: true,
            ravnicaRouteKnown: true,
          ),
    );
  }

  void _travelWithUna(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceTravelWithUna,
      localizations.sceneFiveTravelWithUnaOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 2, conviction: 1))
          .copyWith(sceneFiveChildTravelsWithPlayer: true),
    );
  }

  void _leaveUnaBehind(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceLeaveUnaBehind,
      localizations.sceneFiveLeaveUnaBehindOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: -2, conviction: 1))
          .copyWith(sceneFiveChildLeftBehind: true),
    );
  }

  void _askGuardWhereToGo(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceAskGuardWhereToGo,
      _gameState.sceneFiveChildDead
          ? localizations.sceneFiveAskGuardWhereToGoChildDeadOutput
          : localizations.sceneFiveAskGuardWhereToGoOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1, influence: 1))
          .copyWith(
            sceneFiveAskedNearbyPlaces: true,
            hasGuardToken: true,
            oldMillRouteKnown: true,
            dryCreekRouteKnown: true,
            ravnicaRouteKnown: true,
          ),
    );
  }

  void _leaveUnaWithGuard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceLeaveUnaWithGuard,
      localizations.sceneFiveLeaveUnaWithGuardOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1, influence: 1))
          .copyWith(sceneFivePlayerLeftAlone: true),
    );
  }

  void _leaveAlone(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneFiveChoiceLeaveAlone,
      localizations.sceneFiveLeaveAloneOutput,
      _gameState.copyWith(sceneFivePlayerLeftAlone: true),
    );
  }

  void _goToTravel() {
    unawaited(_saveAutosave(_gameState, mpTravelRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => MpTravelView(initialGameState: _gameState),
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
      continueText: _readyToTravel ? localizations.sceneFiveChoiceLeave : null,
      onContinue: _readyToTravel ? _goToTravel : null,
    );
  }
}
