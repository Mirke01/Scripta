import 'dart:async';

import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_history.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/mp_chapter1_views/game_over_view.dart';
import 'package:scripta/views/mp_chapter1_views/mp_story_flags.dart';
import 'package:scripta/views/mp_chapter1_views/scene_eight_view.dart';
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

  bool get _bandAmbushActive =>
      _gameState.hasStoryFlag(MpStoryFlags.bandAmbushActive) &&
      !_gameState.hasStoryFlag(MpStoryFlags.bandAmbushResolved);

  bool get _hasAnyBobbyPin =>
      _gameState.hasBobbyPin ||
      _gameState.hasInventoryFlag(MpInventoryFlags.roadBobbyPin);

  bool get _lowEmpathyBandPath =>
      _gameState.empathy <= -1 ||
      _gameState.ruthlessness >= 3 ||
      _gameState.sceneFiveHelpedGuard ||
      _gameState.sceneFiveChildDead ||
      _gameState.sceneSevenJoinedBullies;

  int get _investigationClueCount => [
    MpStoryFlags.blueRibbonInspected,
    MpStoryFlags.pipeAshInspected,
    MpStoryFlags.cartTracksInspected,
    MpStoryFlags.stableSearched,
  ].where(_gameState.hasStoryFlag).length;

  int get _leadClueCount => [
    MpStoryFlags.blueRibbonInspected,
    MpStoryFlags.pipeAshInspected,
    MpStoryFlags.cartTracksInspected,
  ].where(_gameState.hasStoryFlag).length;

  bool get _canSearchStable =>
      _isInvestigationPhase &&
      _leadClueCount >= 2 &&
      !_gameState.hasStoryFlag(MpStoryFlags.stableSearched);

  bool get _isPreQuestSocialPhase =>
      _tavernConflictResolved &&
      !_gameState.sceneSevenMetJana &&
      !_gameState.sceneSevenAcceptedChildQuest &&
      !_gameState.sceneSevenRefusedChildQuest;

  bool get _isInvestigationPhase =>
      _gameState.sceneSevenAcceptedChildQuest &&
      !_gameState.sceneSevenChildRescued &&
      !_gameState.sceneSevenChildAbandoned &&
      !_gameState.hasStoryFlag(MpStoryFlags.milaFound) &&
      !_gameState.hasStoryFlag(MpStoryFlags.bandQuestActive);

  bool get _isShedAccessPhase =>
      _isInvestigationPhase &&
      _gameState.hasStoryFlag(MpStoryFlags.stableSearched);

  bool get _isMilaPhase =>
      _gameState.hasStoryFlag(MpStoryFlags.milaFound) &&
      !_gameState.sceneSevenChildRescued &&
      !_gameState.sceneSevenChildAbandoned;

  bool get _bandAtCoalShed =>
      _gameState.hasStoryFlag(MpStoryFlags.bandArrivedAtCoalShed) ||
      _gameState.hasStoryFlag(MpStoryFlags.milaQuestioned);

  bool get _milaReturnedToJana =>
      _gameState.hasStoryFlag(MpStoryFlags.milaReturnedToJana);

  bool get _awaitingMilaDisposition =>
      _gameState.sceneSevenChildRescued &&
      !_milaReturnedToJana &&
      !_gameState.sceneSevenChildAbandoned;

  bool get _milaRescuedByDeception =>
      _gameState.hasStoryFlag(MpStoryFlags.milaRescuedByDeception);

  bool get _milaRescuedByBandBetrayal =>
      _gameState.hasStoryFlag(MpStoryFlags.bandDoubleAgentRescue);

  bool get _bandJobMilaPhase =>
      _gameState.hasStoryFlag(MpStoryFlags.bandQuestCommitted) ||
      _gameState.hasStoryFlag(MpStoryFlags.bandDoubleAgent);

  bool get _janaHideoutReached =>
      _gameState.hasStoryFlag(MpStoryFlags.janaHideoutReached);

  bool get _hasFullMilaRansom =>
      _gameState.hasSmallCoins &&
      _gameState.hasHalfThinRing &&
      _gameState.hasStrangeCoin &&
      _gameState.hasRustySword &&
      _gameState.hasOldArmor;

  bool get _sceneCanWrapUp =>
      _questResolved ||
      _gameState.sceneSevenRefusedChildQuest ||
      _gameState.hasStoryFlag(MpStoryFlags.janaConsensualIntimacy);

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

  Future<void> _saveAutosave(
    GameState gameState, [
    String routeName = sceneSevenRoute,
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
    if (_bandAmbushActive) {
      return _bandAmbushChoices(localizations);
    }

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
      if (_isPreQuestSocialPhase &&
          !_gameState.hasStoryFlag(MpStoryFlags.bandTalkedToBert))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceTalkToBert,
          onSelected: () => _talkToBert(localizations),
        ),
      if (_isPreQuestSocialPhase &&
          _gameState.hasStoryFlag(MpStoryFlags.bandTalkedToBert) &&
          !_gameState.hasStoryFlag(MpStoryFlags.bandAskedAboutRoad))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceAskBandAboutRoad,
          onSelected: () => _askBandAboutRoad(localizations),
        ),
      if (_isPreQuestSocialPhase &&
          _gameState.hasStoryFlag(MpStoryFlags.bandTalkedToBert) &&
          _gameState.hasStoryFlag(MpStoryFlags.bandAskedAboutRoad) &&
          !_gameState.hasStoryFlag(MpStoryFlags.bandDrankWith))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceDrinkWithBand,
          onSelected: () => _drinkWithBand(localizations),
        ),
      if (_isPreQuestSocialPhase &&
          _gameState.hasStoryFlag(MpStoryFlags.bandDrankWith) &&
          !_hasAnyBobbyPin) ...[
        if (_gameState.awareness >= 3 || _gameState.conviction >= 3)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceStealBobbyPin,
            onSelected: () => _stealBobbyPin(localizations),
          ),
        if (_gameState.hasSmallCoins)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceGambleBobbyPin,
            onSelected: () => _gambleBobbyPin(localizations),
          ),
      ],
      if ((_isPreQuestSocialPhase ||
              (_isInvestigationPhase &&
                  !_gameState.hasStoryFlag(MpStoryFlags.stableSearched) &&
                  _gameState.hasStoryFlag(
                    MpStoryFlags.janaHiddenTruthKnown,
                  ))) &&
          (_gameState.sceneSevenDefendedTavernkeeper ||
              _gameState.sceneSevenJoinedBullies) &&
          !_gameState.hasStoryFlag(MpStoryFlags.tavernkeeperBriefed))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceTalkTavernkeeper,
          onSelected: () => _talkToTavernkeeper(localizations),
        ),
      if (_isInvestigationPhase &&
          _gameState.hasStoryFlag(MpStoryFlags.janaHiddenTruthKnown) &&
          _gameState.sceneSevenDefendedTavernkeeper &&
          _gameState.hasStoryFlag(MpStoryFlags.tavernkeeperBriefed) &&
          !_gameState.hasStoryFlag(MpStoryFlags.tavernkeeperQuestActive))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceAcceptTavernkeeperQuest,
          onSelected: () => _acceptTavernkeeperQuest(localizations),
        ),
      if (_isPreQuestSocialPhase)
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
      if (_isInvestigationPhase &&
          !_gameState.hasStoryFlag(MpStoryFlags.janaAskedLastSeen))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceAskJanaLastSeen,
          onSelected: () => _askJanaLastSeen(localizations),
        ),
      if (_isInvestigationPhase &&
          _gameState.hasStoryFlag(MpStoryFlags.janaAskedLastSeen) &&
          !_gameState.hasStoryFlag(MpStoryFlags.janaHiddenTruthKnown))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceAskJanaTruth,
          onSelected: () => _askJanaTruth(localizations),
        ),
      if (_isInvestigationPhase &&
          !_gameState.hasStoryFlag(MpStoryFlags.bandQuestActive) &&
          !_gameState.hasStoryFlag(MpStoryFlags.bandAskedAboutMila))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceAskBandAboutMila,
          onSelected: () => _askBandAboutMila(localizations),
        ),
      if (_isInvestigationPhase &&
          !_isShedAccessPhase &&
          _gameState.hasStoryFlag(MpStoryFlags.janaHiddenTruthKnown)) ...[
        if (!_gameState.hasStoryFlag(MpStoryFlags.tavernYardSearched))
          NarrativeChoice(
            label: localizations.sceneSevenChoiceSearchTavernYard,
            onSelected: () => _searchTavernYard(localizations),
          ),
        if (_gameState.hasStoryFlag(MpStoryFlags.tavernYardSearched)) ...[
          if (!_gameState.hasStoryFlag(MpStoryFlags.blueRibbonInspected))
            NarrativeChoice(
              label: localizations.sceneSevenChoiceInspectRibbon,
              onSelected: () => _inspectRibbon(localizations),
            ),
          if (!_gameState.hasStoryFlag(MpStoryFlags.pipeAshInspected))
            NarrativeChoice(
              label: localizations.sceneSevenChoiceInspectAsh,
              onSelected: () => _inspectAsh(localizations),
            ),
          if (!_gameState.hasStoryFlag(MpStoryFlags.cartTracksInspected))
            NarrativeChoice(
              label: localizations.sceneSevenChoiceInspectTracks,
              onSelected: () => _inspectTracks(localizations),
            ),
          if (_canSearchStable)
            NarrativeChoice(
              label: localizations.sceneSevenChoiceSearchStable,
              onSelected: () => _searchStable(localizations),
            ),
        ],
      ],
      if (_isShedAccessPhase &&
          !_gameState.hasStoryFlag(MpStoryFlags.coalShedUnlocked)) ...[
        if (_hasAnyBobbyPin)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceUnlockShedBobbyPin,
            onSelected: () => _unlockShedWithBobbyPin(localizations),
          ),
        if (_gameState.hasInventoryFlag(MpInventoryFlags.tavernkeeperKey))
          NarrativeChoice(
            label: localizations.sceneSevenChoiceUnlockShedKey,
            onSelected: () => _unlockShedWithKey(localizations),
          ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceForceShed,
          onSelected: () => _forceShed(localizations),
        ),
      ],
      if (_isMilaPhase &&
          !_bandJobMilaPhase &&
          !_gameState.hasStoryFlag(MpStoryFlags.milaReassured) &&
          !_gameState.hasStoryFlag(MpStoryFlags.milaThreatened)) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceTellMilaMotherKnows,
          onSelected: () => _reassureMila(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceWarnMila,
          onSelected: () => _warnMila(localizations),
        ),
      ],
      if (_isMilaPhase &&
          !_bandJobMilaPhase &&
          (_gameState.hasStoryFlag(MpStoryFlags.milaReassured) ||
              _gameState.hasStoryFlag(MpStoryFlags.milaThreatened)) &&
          !_gameState.hasStoryFlag(MpStoryFlags.milaQuestioned))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceAskMilaSaw,
          onSelected: () => _askMilaWhatSheSaw(localizations),
        ),
      if (_isMilaPhase &&
          !_bandJobMilaPhase &&
          (_gameState.hasStoryFlag(MpStoryFlags.milaReassured) ||
              _gameState.hasStoryFlag(MpStoryFlags.milaThreatened)) &&
          _bandAtCoalShed &&
          !_gameState.hasStoryFlag(MpStoryFlags.bandQuestCommitted)) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceRescueFight,
          onSelected: () => _rescueMilaFight(localizations),
        ),
        if (_hasAnyBobbyPin ||
            _gameState.awareness >= 5 ||
            _gameState.hasStoryFlag(MpStoryFlags.tavernkeeperBriefed) ||
            _gameState.hasStoryFlag(MpStoryFlags.bandDoubleAgent))
          NarrativeChoice(
            label: localizations.sceneSevenChoiceRescueStealth,
            onSelected: () => _rescueMilaStealth(localizations),
          ),
        if (_gameState.conviction >= 5)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceRescueDeception,
            onSelected: () => _rescueMilaDeception(localizations),
          ),
        if (_hasFullMilaRansom)
          NarrativeChoice(
            label: localizations.sceneSevenChoicePayBandForMila,
            onSelected: () => _payBandForMila(localizations),
          ),
        if (_gameState.ruthlessness >= 3 || _gameState.conviction >= 4)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceSellMilaToBand,
            onSelected: () => _sellMilaToBand(localizations),
          ),
      ],
      if (_isInvestigationPhase &&
          _investigationClueCount == 0 &&
          _gameState.hasStoryFlag(MpStoryFlags.bandDrankWith) &&
          _lowEmpathyBandPath &&
          (_gameState.sceneSevenJoinedBullies ||
              _gameState.hasStoryFlag(MpStoryFlags.bandDrankWith)) &&
          !_gameState.hasStoryFlag(MpStoryFlags.bandQuestActive))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceTalkToBert,
          onSelected: () => _joinBandJob(localizations),
        ),
      if (_gameState.hasStoryFlag(MpStoryFlags.bandQuestActive) &&
          !_gameState.hasStoryFlag(MpStoryFlags.bandQuestDecisionMade)) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceBandCommit,
          onSelected: () => _commitToBand(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceBandDoubleAgent,
          onSelected: () => _becomeDoubleAgent(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceRobEveryone,
          onSelected: () => _robEveryone(localizations),
        ),
      ],
      if (_gameState.hasStoryFlag(MpStoryFlags.bandQuestCommitted) &&
          _isMilaPhase &&
          !_gameState.sceneSevenChildAbandoned)
        NarrativeChoice(
          label: localizations.sceneSevenChoiceHandMilaBuyer,
          onSelected: () => _handMilaToBuyer(localizations),
        ),
      if (_gameState.hasStoryFlag(MpStoryFlags.bandDoubleAgent) &&
          _isMilaPhase &&
          !_gameState.sceneSevenChildAbandoned)
        NarrativeChoice(
          label: localizations.sceneSevenChoiceDoubleAgentRescueMila,
          onSelected: () => _rescueMilaAsDoubleAgent(localizations),
        ),
      if (_awaitingMilaDisposition) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceBringMilaToJana,
          onSelected: () => _bringMilaToJana(localizations),
        ),
        if (!_milaRescuedByDeception)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceSellMilaAfterRescue,
            onSelected: () => _sellMilaAfterRescue(localizations),
          ),
        if (!_milaRescuedByDeception && !_milaRescuedByBandBetrayal)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceKillMila,
            onSelected: () => _killMila(localizations),
          ),
      ],
      if (_gameState.sceneSevenChildRescued &&
          _milaReturnedToJana &&
          !_questResolved) ...[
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
      if (_gameState.sceneSevenRefusedReward &&
          _gameState.empathy >= 5 &&
          _gameState.sceneSevenDefendedTavernkeeper &&
          !_gameState.sceneSevenJoinedBullies &&
          !_gameState.hasStoryFlag(MpStoryFlags.janaConsensualIntimacy))
        NarrativeChoice(
          label: localizations.sceneSevenChoiceConsensualIntimacy,
          onSelected: () => _consensualIntimacy(localizations),
        ),
      if (_sceneCanWrapUp)
        NarrativeChoice(
          label: localizations.mpTravelChoiceValley,
          onSelected: () => _leaveForValley(localizations),
        ),
    ];
  }

  void _defendTavernkeeper(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceDefendTavernkeeper,
      localizations.sceneSevenDefendTavernkeeperOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1, influence: 1))
          .copyWith(sceneSevenDefendedTavernkeeper: true)
          .withStoryFlags(const [MpStoryFlags.tavernkeeperHelped]),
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
          .copyWith(sceneSevenJoinedBullies: true)
          .withStoryFlags(const [MpStoryFlags.tavernkeeperHumiliated]),
    );
  }

  void _speakWithJana(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceSpeakWithJana,
      '${localizations.sceneSevenSpeakWithJanaOutput}\n\n'
      '${localizations.sceneSevenJanaExtendedIntroOutput}',
      _gameState.copyWith(sceneSevenMetJana: true),
    );
  }

  void _acceptChildQuest(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAcceptChildQuest,
      localizations.sceneSevenAcceptChildQuestOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(sceneSevenAcceptedChildQuest: true)
          .withStoryFlags(const [MpStoryFlags.janaChildQuestActive]),
    );
  }

  void _askReward(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAskReward,
      localizations.sceneSevenAskRewardOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSevenAcceptedChildQuest: true)
          .withStoryFlags(const [MpStoryFlags.janaChildQuestActive]),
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

  void _returnChildRefuseReward(AppLocalizations localizations) {
    final ending = _gameState.sceneSevenDefendedTavernkeeper
        ? localizations.sceneSevenBestMilaEndingOutput
        : localizations.sceneSevenMilaSavedBandSurvivesOutput;
    _applyChoice(
      localizations.sceneSevenChoiceReturnChildRefuseReward,
      '${localizations.sceneSevenReturnChildRefuseRewardOutput}\n\n$ending',
      _gameState
          .applyDelta(const GameStateDelta(empathy: 2, influence: 1))
          .copyWith(sceneSevenRefusedReward: true),
    );
  }

  void _bringMilaToJana(AppLocalizations localizations) {
    final output = _milaRescuedByDeception
        ? localizations.sceneSevenBringMilaToHideoutOutput
        : localizations.sceneSevenBringMilaToJanaOutput;
    final flags = [
      MpStoryFlags.milaReturnedToJana,
      if (_milaRescuedByDeception) MpStoryFlags.janaHideoutReached,
    ];
    _applyChoice(
      localizations.sceneSevenChoiceBringMilaToJana,
      output,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .withStoryFlags(flags),
    );
  }

  void _sellMilaAfterRescue(AppLocalizations localizations) {
    final output = _milaRescuedByBandBetrayal
        ? localizations.sceneSevenSellMilaToBandOutput
        : localizations.sceneSevenSellMilaAfterRescueOutput;
    _applyChoice(
      localizations.sceneSevenChoiceSellMilaAfterRescue,
      output,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: -6, ruthlessness: 5, influence: -2),
          )
          .copyWith(sceneSevenChildAbandoned: true)
          .withStoryFlags(const [
            MpStoryFlags.milaSoldOrAbandoned,
            MpStoryFlags.milaSoldAfterRescue,
            MpStoryFlags.janaLiedToAboutMila,
          ])
          .withInventoryFlags(const [MpInventoryFlags.roadToken]),
    );
  }

  void _killMila(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceKillMila,
      localizations.sceneSevenKillMilaOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: -8, ruthlessness: 7, influence: -3),
          )
          .copyWith(sceneSevenChildAbandoned: true)
          .withStoryFlags(const [
            MpStoryFlags.milaSoldOrAbandoned,
            MpStoryFlags.milaKilledByPlayer,
            MpStoryFlags.janaLiedToAboutMila,
          ]),
    );
  }

  void _returnChildTakeReward(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceReturnChildTakeReward,
      '${localizations.sceneSevenReturnChildTakeRewardOutput}\n\n'
      '${localizations.sceneSevenMilaSavedBandSurvivesOutput}',
      _gameState.copyWith(sceneSevenTookReward: true),
    );
  }

  void _demandSexualPayment(AppLocalizations localizations) {
    final paymentOutput = _janaHideoutReached
        ? localizations.sceneSevenDemandIntimatePaymentHideoutOutput
        : localizations.sceneSevenDemandIntimatePaymentExpandedOutput;
    _applyChoice(
      localizations.sceneSevenChoiceDemandSexualPayment,
      '$paymentOutput\n\n'
      '${localizations.sceneSevenMilaReturnedCorruptRewardOutput}',
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 3, empathy: -2))
          .copyWith(
            sceneSevenDemandedSexualPayment: true,
            fragmentedMemoryUnlocked: true,
          )
          .withStoryFlags(const [
            MpStoryFlags.janaTattooSeen,
            MpStoryFlags.janaFlashbackUnlocked,
          ]),
    );
  }

  List<NarrativeChoice> _bandAmbushChoices(AppLocalizations localizations) {
    final knifeRecognized = _gameState.hasStoryFlag(
      MpStoryFlags.knifeRecognizedByBand,
    );
    return [
      if (!knifeRecognized) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceTalkDownBand,
          onSelected: () => _talkDownBand(localizations),
        ),
        if (_gameState.hasKnife)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceHideKnife,
            onSelected: () => _hideKnife(localizations),
          ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceLetBandSearch,
          onSelected: () => _letBandSearch(localizations),
        ),
      ],
      if (knifeRecognized) ...[
        NarrativeChoice(
          label: localizations.sceneSevenChoiceKnifeTruth,
          onSelected: () => _tellKnifeTruth(localizations),
        ),
        if (_gameState.hasCrumpledLoveLetter)
          NarrativeChoice(
            label: localizations.sceneSevenChoiceShowLetter,
            onSelected: () => _showLetter(localizations),
          ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceLieBoughtKnife,
          onSelected: () => _lieAboutKnife(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSevenChoiceClaimKilledFriend,
          onSelected: () => _claimKilledFriend(localizations),
        ),
      ],
      if (_gameState.hasStrangeThinKey)
        NarrativeChoice(
          label: localizations.sceneSevenChoiceShowStrangeKey,
          onSelected: () => _showStrangeKey(localizations),
        ),
    ];
  }

  void _talkToBert(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceTalkToBert,
      localizations.sceneSevenTalkToBertOutput,
      _gameState.withStoryFlags(const [MpStoryFlags.bandTalkedToBert]),
    );
  }

  void _askBandAboutRoad(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAskBandAboutRoad,
      localizations.sceneSevenAskBandAboutRoadOutput,
      _gameState.applyDelta(const GameStateDelta(awareness: 1)).withStoryFlags(
        const [MpStoryFlags.bandAskedAboutRoad],
      ),
    );
  }

  void _drinkWithBand(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceDrinkWithBand,
      localizations.sceneSevenDrinkWithBandOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 1, awareness: 1))
          .withStoryFlags(const [MpStoryFlags.bandDrankWith]),
    );
  }

  void _stealBobbyPin(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceStealBobbyPin,
      localizations.sceneSevenStealBandBobbyPinOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 2))
          .withInventoryFlags(const [MpInventoryFlags.roadBobbyPin]),
    );
  }

  void _gambleBobbyPin(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceGambleBobbyPin,
      localizations.sceneSevenWinBobbyPinGamblingOutput,
      _gameState.copyWith(hasSmallCoins: false).withInventoryFlags(const [
        MpInventoryFlags.roadBobbyPin,
      ]),
    );
  }

  void _talkToTavernkeeper(AppLocalizations localizations) {
    final output = _gameState.sceneSevenJoinedBullies
        ? localizations.sceneSevenTavernkeeperAfterHumiliationOutput
        : localizations.sceneSevenTalkToTavernkeeperHelpedOutput;
    var nextState = _gameState
        .applyDelta(
          GameStateDelta(
            awareness: 1,
            influence: _gameState.sceneSevenDefendedTavernkeeper ? 1 : 0,
          ),
        )
        .withStoryFlags(const [MpStoryFlags.tavernkeeperBriefed]);
    if (_gameState.sceneSevenDefendedTavernkeeper) {
      nextState = nextState.withInventoryFlags(const [
        MpInventoryFlags.tavernkeeperKey,
      ]);
    }
    _applyChoice(
      localizations.sceneSevenChoiceTalkTavernkeeper,
      output,
      nextState,
    );
  }

  void _acceptTavernkeeperQuest(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAcceptTavernkeeperQuest,
      localizations.sceneSevenTavernkeeperBiggerQuestIntroOutput,
      _gameState
          .withStoryFlags(const [MpStoryFlags.tavernkeeperQuestActive])
          .withInventoryFlags(const [MpInventoryFlags.debtLedger]),
    );
  }

  void _askJanaLastSeen(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAskJanaLastSeen,
      localizations.sceneSevenAskJanaLastSeenOutput,
      _gameState.withStoryFlags(const [MpStoryFlags.janaAskedLastSeen]),
    );
  }

  void _askJanaTruth(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAskJanaTruth,
      localizations.sceneSevenAskJanaHiddenTruthOutput,
      _gameState.applyDelta(const GameStateDelta(awareness: 1)).withStoryFlags(
        const [MpStoryFlags.janaHiddenTruthKnown],
      ),
    );
  }

  void _askBandAboutMila(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAskBandAboutMila,
      '${localizations.sceneSevenAskBandAboutMilaDirectOutput}\n\n'
      '${localizations.sceneSevenBandAmbushOutput}',
      _gameState.withStoryFlags(const [
        MpStoryFlags.bandAskedAboutMila,
        MpStoryFlags.bandAmbushActive,
      ]),
    );
  }

  void _talkDownBand(AppLocalizations localizations) {
    if (_gameState.conviction < 3 && _gameState.ruthlessness < 3) {
      _showGameOver(localizations.sceneSevenBandKillsYouOutput);
      return;
    }
    _applyChoice(
      localizations.sceneSevenChoiceTalkDownBand,
      localizations.sceneSevenTalkDownBandOutput,
      _gameState.applyDelta(const GameStateDelta(conviction: 1)).withStoryFlags(
        const [MpStoryFlags.bandAmbushResolved],
      ),
    );
  }

  void _hideKnife(AppLocalizations localizations) {
    if (_gameState.awareness < 3 && _gameState.conviction < 3) {
      _letBandSearch(localizations);
      return;
    }
    _applyChoice(
      localizations.sceneSevenChoiceHideKnife,
      localizations.sceneSevenHideKnifeFromBandOutput,
      _gameState.applyDelta(const GameStateDelta(awareness: 1)).withStoryFlags(
        const [MpStoryFlags.bandAmbushResolved],
      ),
    );
  }

  void _letBandSearch(AppLocalizations localizations) {
    final flags = <String>[MpStoryFlags.bandRobbedPlayer];
    if (_gameState.hasKnife) {
      flags.add(MpStoryFlags.knifeRecognizedByBand);
    } else {
      flags.add(MpStoryFlags.bandAmbushResolved);
    }
    _applyChoice(
      localizations.sceneSevenChoiceLetBandSearch,
      localizations.sceneSevenLetBandSearchYouOutput,
      _gameState.copyWith(hasSmallCoins: false).withStoryFlags(flags),
    );
  }

  void _tellKnifeTruth(AppLocalizations localizations) {
    final hasProof =
        _gameState.hasHalfThinRing || _gameState.wallCorpseLoveLetterRead;
    if (!hasProof) {
      _showGameOver(localizations.sceneSevenBandKillsYouOutput);
      return;
    }
    _applyChoice(
      localizations.sceneSevenChoiceKnifeTruth,
      localizations.sceneSevenKnifeTruthOutput,
      _gameState.withStoryFlags(const [
        MpStoryFlags.bandSuspicionDeadFriend,
        MpStoryFlags.bandAmbushResolved,
      ]),
    );
  }

  void _showLetter(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceShowLetter,
      localizations.sceneSevenShowLetterToBandOutput,
      _gameState.applyDelta(const GameStateDelta(awareness: 1)).withStoryFlags(
        const [
          MpStoryFlags.bandSuspicionDeadFriend,
          MpStoryFlags.bandAmbushResolved,
        ],
      ),
    );
  }

  void _lieAboutKnife(AppLocalizations localizations) {
    if (_gameState.conviction < 7 || _gameState.awareness < 7) {
      _showGameOver(localizations.sceneSevenBandKillsYouOutput);
      return;
    }
    _applyChoice(
      localizations.sceneSevenChoiceLieBoughtKnife,
      localizations.sceneSevenLieBoughtKnifeOutput,
      _gameState.applyDelta(const GameStateDelta(conviction: 1)).withStoryFlags(
        const [MpStoryFlags.bandAmbushResolved],
      ),
    );
  }

  void _claimKilledFriend(AppLocalizations localizations) {
    final survives =
        _gameState.hasRustySword &&
        _gameState.hasOldArmor &&
        (_gameState.ruthlessness >= 5 || _gameState.conviction >= 6);
    if (!survives) {
      _showGameOver(localizations.sceneSevenBandKillsYouOutput);
      return;
    }
    _applyChoice(
      localizations.sceneSevenChoiceClaimKilledFriend,
      localizations.sceneSevenClaimKilledFriendOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 3, health: -18))
          .withStoryFlags(const [
            MpStoryFlags.bandAmbushResolved,
            MpStoryFlags.bandDefeated,
          ]),
    );
  }

  void _showStrangeKey(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceShowStrangeKey,
      localizations.sceneSevenShowStrangeKeyToBandOutput,
      _gameState.applyDelta(const GameStateDelta(awareness: 2)).withStoryFlags(
        const [
          MpStoryFlags.bandAmbushResolved,
          MpStoryFlags.quietVoiceInterest,
        ],
      ),
    );
  }

  void _searchTavernYard(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceSearchTavernYard,
      localizations.sceneSevenSearchTavernYardOutput,
      _gameState.applyDelta(const GameStateDelta(awareness: 1)).withStoryFlags(
        const [MpStoryFlags.tavernYardSearched],
      ),
    );
  }

  void _inspectRibbon(AppLocalizations localizations) => _addClue(
    localizations.sceneSevenChoiceInspectRibbon,
    localizations.sceneSevenInspectBlueRibbonOutput,
    MpStoryFlags.blueRibbonInspected,
    inventoryFlag: MpInventoryFlags.blueRibbon,
  );

  void _inspectAsh(AppLocalizations localizations) => _addClue(
    localizations.sceneSevenChoiceInspectAsh,
    localizations.sceneSevenInspectPipeAshOutput,
    MpStoryFlags.pipeAshInspected,
  );

  void _inspectTracks(AppLocalizations localizations) => _addClue(
    localizations.sceneSevenChoiceInspectTracks,
    localizations.sceneSevenInspectCartTracksOutput,
    MpStoryFlags.cartTracksInspected,
  );

  void _searchStable(AppLocalizations localizations) => _addClue(
    localizations.sceneSevenChoiceSearchStable,
    localizations.sceneSevenSearchStableOutput,
    MpStoryFlags.stableSearched,
  );

  void _addClue(
    String label,
    String output,
    String flag, {
    String? inventoryFlag,
  }) {
    var nextState = _gameState
        .applyDelta(const GameStateDelta(awareness: 1))
        .withStoryFlags([flag]);
    if (inventoryFlag != null) {
      nextState = nextState.withInventoryFlags([inventoryFlag]);
    }
    _applyChoice(label, output, nextState);
  }

  void _unlockShedWithBobbyPin(AppLocalizations localizations) {
    final toolText = _gameState.hasInventoryFlag(MpInventoryFlags.roadBobbyPin)
        ? '${localizations.useRoadBobbyPinOutput}\n\n'
        : '';
    _openCoalShed(
      localizations.sceneSevenChoiceUnlockShedBobbyPin,
      '$toolText${localizations.sceneSevenUnlockCoalShedWithBobbyPinOutput}',
      localizations,
      const GameStateDelta(awareness: 2),
    );
  }

  void _unlockShedWithKey(AppLocalizations localizations) => _openCoalShed(
    localizations.sceneSevenChoiceUnlockShedKey,
    localizations.sceneSevenUnlockCoalShedWithTavernKeyOutput,
    localizations,
    const GameStateDelta(awareness: 1),
  );

  void _forceShed(AppLocalizations localizations) => _openCoalShed(
    localizations.sceneSevenChoiceForceShed,
    localizations.sceneSevenForceCoalShedDoorOutput,
    localizations,
    const GameStateDelta(conviction: 1),
  );

  void _openCoalShed(
    String label,
    String openingOutput,
    AppLocalizations localizations,
    GameStateDelta delta,
  ) {
    _applyChoice(
      label,
      '$openingOutput\n\n${localizations.sceneSevenFindMilaExtendedOutput}',
      _gameState
          .applyDelta(delta)
          .copyWith(
            sceneSevenFoundChildClue: true,
            sceneSevenConfrontedBullies: true,
          )
          .withStoryFlags(const [
            MpStoryFlags.coalShedUnlocked,
            MpStoryFlags.milaFound,
          ]),
    );
  }

  void _reassureMila(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceTellMilaMotherKnows,
      localizations.sceneSevenTellMilaMotherKnowsOutput,
      _gameState.applyDelta(const GameStateDelta(empathy: 1)).withStoryFlags(
        const [MpStoryFlags.milaReassured],
      ),
    );
  }

  void _warnMila(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceWarnMila,
      localizations.sceneSevenWarnMilaOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 1, conviction: 1))
          .withStoryFlags(const [MpStoryFlags.milaThreatened]),
    );
  }

  void _askMilaWhatSheSaw(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceAskMilaSaw,
      '${localizations.sceneSevenAskMilaWhatSheSawOutput}\n\n'
      '${localizations.sceneSevenBandArrivesAtCoalShedOutput}',
      _gameState.applyDelta(const GameStateDelta(awareness: 2)).withStoryFlags(
        const [MpStoryFlags.milaQuestioned, MpStoryFlags.bandArrivedAtCoalShed],
      ),
    );
  }

  void _rescueMilaFight(AppLocalizations localizations) {
    _showGameOver(localizations.sceneSevenBandKillsYouOutput);
  }

  void _rescueMilaStealth(AppLocalizations localizations) {
    _completeMilaRescue(
      localizations.sceneSevenChoiceRescueStealth,
      localizations.sceneSevenRescueMilaStealthOutput,
      const GameStateDelta(empathy: 2, awareness: 2),
    );
  }

  void _rescueMilaDeception(AppLocalizations localizations) {
    _completeMilaRescue(
      localizations.sceneSevenChoiceRescueDeception,
      localizations.sceneSevenRescueMilaDeceptionOutput,
      const GameStateDelta(empathy: 1, conviction: 2),
      extraFlags: const [MpStoryFlags.milaRescuedByDeception],
    );
  }

  void _payBandForMila(AppLocalizations localizations) {
    _completeMilaRescue(
      localizations.sceneSevenChoicePayBandForMila,
      localizations.sceneSevenPayBandForMilaOutput,
      const GameStateDelta(empathy: 1, conviction: 1, influence: -1),
      extraFlags: const [MpStoryFlags.milaRansomedFromBand],
      nextStateOverride: _gameState.copyWith(
        hasSmallCoins: false,
        hasHalfThinRing: false,
        hasStrangeCoin: false,
        hasRustySword: false,
        hasOldArmor: false,
      ),
    );
  }

  void _sellMilaToBand(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceSellMilaToBand,
      '${localizations.sceneSevenSellMilaToBandOutput}\n\n'
      '${localizations.sceneSevenBandEndingOutput}',
      _gameState
          .applyDelta(const GameStateDelta(empathy: -5, ruthlessness: 5))
          .copyWith(sceneSevenChildAbandoned: true)
          .withStoryFlags(const [
            MpStoryFlags.milaSoldOrAbandoned,
            MpStoryFlags.milaSoldToBand,
            MpStoryFlags.janaLiedToAboutMila,
          ])
          .withInventoryFlags(const [MpInventoryFlags.roadToken]),
    );
  }

  void _rescueMilaAsDoubleAgent(AppLocalizations localizations) {
    _completeMilaRescue(
      localizations.sceneSevenChoiceDoubleAgentRescueMila,
      localizations.sceneSevenDoubleAgentRescueMilaOutput,
      const GameStateDelta(empathy: 2, awareness: 1, conviction: 2),
      extraFlags: const [MpStoryFlags.bandDoubleAgentRescue],
    );
  }

  void _completeMilaRescue(
    String label,
    String output,
    GameStateDelta delta, {
    bool bandDefeated = false,
    List<String> extraFlags = const [],
    GameState? nextStateOverride,
  }) {
    _applyChoice(
      label,
      output,
      (nextStateOverride ?? _gameState)
          .applyDelta(delta)
          .copyWith(sceneSevenChildRescued: true)
          .withStoryFlags([
            MpStoryFlags.milaRescued,
            if (bandDefeated) MpStoryFlags.bandDefeated,
            if (!bandDefeated) MpStoryFlags.bandSurvives,
            ...extraFlags,
          ]),
    );
  }

  void _joinBandJob(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceTalkToBert,
      localizations.sceneSevenBandQuestIntroOutput,
      _gameState.withStoryFlags(const [MpStoryFlags.bandQuestActive]),
    );
  }

  void _commitToBand(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceBandCommit,
      '${localizations.sceneSevenBandQuestCommitOutput}\n\n'
      '${localizations.sceneSevenFindMilaExtendedOutput}',
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 3, influence: 1))
          .copyWith(
            sceneSevenFoundChildClue: true,
            sceneSevenConfrontedBullies: true,
          )
          .withStoryFlags(const [
            MpStoryFlags.bandQuestDecisionMade,
            MpStoryFlags.bandQuestCommitted,
            MpStoryFlags.coalShedUnlocked,
            MpStoryFlags.milaFound,
          ])
          .withInventoryFlags(const [
            MpInventoryFlags.roadBobbyPin,
            MpInventoryFlags.roadToken,
          ]),
    );
  }

  void _becomeDoubleAgent(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceBandDoubleAgent,
      '${localizations.sceneSevenBandQuestDoubleAgentOutput}\n\n'
      '${localizations.sceneSevenFindMilaExtendedOutput}',
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1, conviction: 1))
          .copyWith(
            sceneSevenFoundChildClue: true,
            sceneSevenConfrontedBullies: true,
          )
          .withStoryFlags(const [
            MpStoryFlags.bandQuestDecisionMade,
            MpStoryFlags.bandDoubleAgent,
            MpStoryFlags.coalShedUnlocked,
            MpStoryFlags.milaFound,
          ]),
    );
  }

  void _robEveryone(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceRobEveryone,
      localizations.sceneSevenRobEveryoneOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 4, empathy: -3))
          .copyWith(sceneSevenChildAbandoned: true)
          .withStoryFlags(const [
            MpStoryFlags.bandQuestDecisionMade,
            MpStoryFlags.milaSoldOrAbandoned,
          ])
          .withInventoryFlags(const [
            MpInventoryFlags.roadBobbyPin,
            MpInventoryFlags.debtLedger,
          ]),
    );
  }

  void _handMilaToBuyer(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSevenChoiceHandMilaBuyer,
      '${localizations.sceneSevenHandMilaToBuyerOutput}\n\n'
      '${localizations.sceneSevenBandEndingOutput}',
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 4, empathy: -4))
          .copyWith(sceneSevenChildAbandoned: true)
          .withStoryFlags(const [MpStoryFlags.milaSoldOrAbandoned]),
    );
  }

  void _consensualIntimacy(AppLocalizations localizations) {
    final output = _janaHideoutReached
        ? localizations.sceneSevenJanaConsensualHideoutOutput
        : localizations.sceneSevenJanaConsensualIntimacyOutput;
    _applyChoice(
      localizations.sceneSevenChoiceConsensualIntimacy,
      output,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 3, empathy: 1))
          .copyWith(fragmentedMemoryUnlocked: true)
          .withStoryFlags(const [
            MpStoryFlags.janaTattooSeen,
            MpStoryFlags.janaFlashbackUnlocked,
            MpStoryFlags.janaConsensualIntimacy,
          ]),
    );
  }

  void _leaveForValley(AppLocalizations localizations) {
    final nextGameState = _gameState
        .copyWith(ravnicaRouteKnown: true, mpTravelDestinationChosen: true)
        .addNarrativeHistoryEntry(
          sceneRoute: sceneSevenRoute,
          choiceLabel: localizations.mpTravelChoiceValley,
          output: localizations.mpTravelValleyOutput,
        );
    unawaited(_saveAutosave(nextGameState, sceneEightRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneEightView(initialGameState: nextGameState),
      ),
    );
  }

  void _showGameOver(String output) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => GameOverView(deathText: output)),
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
