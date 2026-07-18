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
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';

class SceneEightView extends StatefulWidget {
  const SceneEightView({
    super.key,
    this.initialGameState = const GameState.initial(),
  });

  final GameState initialGameState;

  @override
  State<SceneEightView> createState() => _SceneEightViewState();
}

class _SceneEightViewState extends State<SceneEightView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

  bool _has(String flag) => _gameState.hasStoryFlag(flag);

  bool get _questActive => _has(MpStoryFlags.sceneEightSisterQuestActive);

  bool get _earlyExit =>
      _has(MpStoryFlags.shonelicaRobbed) ||
      _has(MpStoryFlags.sceneEightQuestRefused) ||
      _has(MpStoryFlags.dunjaAbandonedToBandits);

  bool get _tomaReached => _has(MpStoryFlags.sceneEightTrailFollowed);

  bool get _campFound => _has(MpStoryFlags.banditCampFound);

  bool get _campResolved =>
      _has(MpStoryFlags.dunjaRescued) ||
      _has(MpStoryFlags.dunjaAbandonedToBandits);

  bool get _fightNeedsVidanDecision =>
      _has(MpStoryFlags.riverBanditsDefeated) &&
      !_has(MpStoryFlags.vidanSpared) &&
      !_has(MpStoryFlags.vidanKilled);

  bool get _saltRevealed => _has(MpStoryFlags.dunjaHiddenBlueSaltRevealed);

  bool get _saltDecisionMade => _has(MpStoryFlags.sceneEightSaltDecisionMade);

  bool get _rewardSettled =>
      !_has(MpStoryFlags.sceneEightHelpForMoney) ||
      _has(MpStoryFlags.sceneEightTookReward) ||
      _has(MpStoryFlags.sceneEightRefusedLateReward);

  int get _clueCount => [
    MpStoryFlags.riverMudClue,
    MpStoryFlags.sweetSmokeClue,
    MpStoryFlags.blueSaltTomaLink,
  ].where(_has).length;

  bool get _hasAnyKnife =>
      _gameState.hasKnife ||
      _gameState.hasInventoryFlag(MpInventoryFlags.graftingKnife);

  bool get _hasAnyBobbyPin =>
      _gameState.hasBobbyPin ||
      _gameState.hasInventoryFlag(MpInventoryFlags.roadBobbyPin);

  bool get _canSearchTomaHut =>
      _has(MpStoryFlags.tomaGardenInspected) ||
      _gameState.awareness >= 4 ||
      _gameState.conviction >= 4;

  bool get _canFindCamp =>
      _has(MpStoryFlags.tomaDrugTradeKnown) &&
      (_has(MpStoryFlags.tomaLocationRevealed) || _clueCount >= 2);

  bool get _canPreparedFight =>
      _has(MpStoryFlags.banditCampObserved) &&
      _gameState.health >= 60 &&
      _hasAnyKnife &&
      (_gameState.hasRustySword || _gameState.hasOldArmor);

  bool get _canUseShonelicaDistraction =>
      _has(MpStoryFlags.banditCampObserved) &&
      (_has(MpStoryFlags.shonelicaTrust) ||
          _gameState.influence >= 4 ||
          _gameState.conviction >= 5);

  bool get _canNegotiate =>
      _has(MpStoryFlags.tomaDrugTradeKnown) &&
      _has(MpStoryFlags.blueSaltKnown) &&
      (_gameState.awareness >= 4 || _gameState.conviction >= 4);

  int get _ransomResourceCount => [
    _gameState.hasSmallCoins,
    _gameState.hasHalfThinRing,
    _gameState.hasStrangeCoin,
    _gameState.hasRustySword,
    _gameState.hasOldArmor,
  ].where((value) => value).length;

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
            .narrativeHistoryForScene(sceneEightRoute)
            .map((entry) => entry.output),
      );
  }

  Future<void> _saveAutosave(GameState gameState) async {
    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (activeGameSlot == null) return;

    await LocalStorageService.saveChapterAutosave(
      GameSaveSnapshot(
        gameSlot: activeGameSlot,
        chapterId: _mpChapterOneId,
        routeName: sceneEightRoute,
        progress: calculateMpChapterOneProgress(gameState),
        gameState: gameState,
        savedAt: DateTime.now(),
        isAutosave: true,
      ),
    );
  }

  void _applyChoice(String label, String output, GameState state) {
    late GameState nextState;
    setState(() {
      _eventOutputs.add(output);
      nextState = state.addNarrativeHistoryEntry(
        sceneRoute: sceneEightRoute,
        choiceLabel: label,
        output: output,
      );
      _gameState = nextState;
    });
    unawaited(_saveAutosave(nextState));
  }

  String _sceneBody(AppLocalizations l10n) => _eventOutputs.isEmpty
      ? l10n.sceneEightBody
      : '${l10n.sceneEightBody}\n\n${_eventOutputs.join('\n\n')}';

  List<NarrativeChoice> _choices(AppLocalizations l10n) {
    if (_has(MpStoryFlags.sceneEightCompleted)) return const [];

    if (_earlyExit) {
      return [
        NarrativeChoice(
          label: l10n.sceneEightChoiceLeaveForValley,
          onSelected: () => _leaveForValley(l10n),
        ),
      ];
    }

    if (!_questActive) return _openingChoices(l10n);

    if (!_tomaReached) return _investigationChoices(l10n);

    if (!_campFound) return _tomaChoices(l10n);

    if (!_campResolved) return _campChoices(l10n);

    if (_fightNeedsVidanDecision) {
      return [
        NarrativeChoice(
          label: l10n.sceneEightChoiceSpareVidan,
          onSelected: () => _spareVidan(l10n),
        ),
        NarrativeChoice(
          label: l10n.sceneEightChoiceKillVidan,
          onSelected: () => _killVidan(l10n),
        ),
      ];
    }

    if (!_saltRevealed) {
      return [
        NarrativeChoice(
          label: l10n.sceneEightChoiceAskDunjaBlueSalt,
          onSelected: () => _askDunjaBlueSalt(l10n),
        ),
      ];
    }

    if (!_saltDecisionMade) return _saltChoices(l10n);

    return _endingChoices(l10n);
  }

  List<NarrativeChoice> _openingChoices(AppLocalizations l10n) => [
    if (!_has(MpStoryFlags.sceneEightAttackNotSimple))
      NarrativeChoice(
        label: l10n.sceneEightChoiceObserveShonelica,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceObserveShonelica,
          l10n.sceneEightObserveShonelicaOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 1))
              .withStoryFlags(const [MpStoryFlags.sceneEightAttackNotSimple]),
        ),
      ),
    if (!_has(MpStoryFlags.sceneEightAskedWhatHappened))
      NarrativeChoice(
        label: l10n.sceneEightChoiceAskWhatHappened,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceAskWhatHappened,
          l10n.sceneEightAskWhatHappenedOutput,
          _gameState.withStoryFlags(const [
            MpStoryFlags.sceneEightAskedWhatHappened,
          ]),
        ),
      ),
    if (!_has(MpStoryFlags.sceneEightAskedNickname))
      NarrativeChoice(
        label: l10n.sceneEightChoiceAskNickname,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceAskNickname,
          l10n.sceneEightAskNicknameOutput,
          _gameState.withStoryFlags(const [
            MpStoryFlags.sceneEightAskedNickname,
          ]),
        ),
      ),
    NarrativeChoice(
      label: l10n.sceneEightChoiceRobShonelica,
      onSelected: () => _applyChoice(
        l10n.sceneEightChoiceRobShonelica,
        l10n.sceneEightRobShonelicaOutput,
        _gameState
            .applyDelta(const GameStateDelta(ruthlessness: 3, empathy: -3))
            .copyWith(hasSmallCoins: true)
            .withStoryFlags(const [MpStoryFlags.shonelicaRobbed])
            .withInventoryFlags(const [MpInventoryFlags.shonelicaLoot]),
      ),
    ),
    NarrativeChoice(
      label: l10n.sceneEightChoiceRefuseQuest,
      onSelected: () => _applyChoice(
        l10n.sceneEightChoiceRefuseQuest,
        l10n.sceneEightRefuseQuestOutput,
        _gameState.applyDelta(const GameStateDelta(empathy: -1)).withStoryFlags(
          const [MpStoryFlags.sceneEightQuestRefused],
        ),
      ),
    ),
    NarrativeChoice(
      label: l10n.sceneEightChoiceAcceptForPayment,
      onSelected: () => _applyChoice(
        l10n.sceneEightChoiceAcceptForPayment,
        l10n.sceneEightAcceptForPaymentOutput,
        _gameState
            .applyDelta(const GameStateDelta(conviction: 1))
            .withStoryFlags(const [
              MpStoryFlags.sceneEightSisterQuestActive,
              MpStoryFlags.sceneEightHelpForMoney,
            ]),
      ),
    ),
    NarrativeChoice(
      label: l10n.sceneEightChoiceAcceptWithoutPayment,
      onSelected: () => _applyChoice(
        l10n.sceneEightChoiceAcceptWithoutPayment,
        l10n.sceneEightAcceptWithoutPaymentOutput,
        _gameState
            .applyDelta(const GameStateDelta(empathy: 2, influence: 1))
            .withStoryFlags(const [
              MpStoryFlags.sceneEightSisterQuestActive,
              MpStoryFlags.sceneEightHelpWithoutReward,
              MpStoryFlags.shonelicaTrust,
            ]),
      ),
    ),
  ];

  List<NarrativeChoice> _investigationChoices(AppLocalizations l10n) => [
    if (!_has(MpStoryFlags.vidanNameKnown))
      NarrativeChoice(
        label: l10n.sceneEightChoiceAskKidnappers,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceAskKidnappers,
          l10n.sceneEightAskAboutKidnappersOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 1))
              .withStoryFlags(const [
                MpStoryFlags.vidanNameKnown,
                MpStoryFlags.sweetSmokeClue,
              ]),
        ),
      ),
    if (!_has(MpStoryFlags.blueSaltKnown))
      NarrativeChoice(
        label: l10n.sceneEightChoiceAskDunjaBag,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceAskDunjaBag,
          l10n.sceneEightAskAboutDunjaBagOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 1))
              .withStoryFlags(const [
                MpStoryFlags.blueSaltKnown,
                MpStoryFlags.targetedKidnappingSuspected,
              ]),
        ),
      ),
    if (!_has(MpStoryFlags.sceneEightCartSearched))
      NarrativeChoice(
        label: l10n.sceneEightChoiceSearchCart,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceSearchCart,
          l10n.sceneEightSearchCartOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 2))
              .withStoryFlags(const [
                MpStoryFlags.riverMudClue,
                MpStoryFlags.sweetSmokeClue,
                MpStoryFlags.sceneEightCartSearched,
              ]),
        ),
      ),
    if (_clueCount > 0)
      NarrativeChoice(
        label: l10n.sceneEightChoiceFollowTrail,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceFollowTrail,
          l10n.sceneEightFollowPartialTrailOutput,
          _gameState.withStoryFlags(const [
            MpStoryFlags.sceneEightTrailFollowed,
          ]),
        ),
      ),
  ];

  List<NarrativeChoice> _tomaChoices(AppLocalizations l10n) => [
    if (!_has(MpStoryFlags.tomaMet))
      NarrativeChoice(
        label: l10n.sceneEightChoiceApproachTomaHut,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceApproachTomaHut,
          l10n.sceneEightApproachTomaHutOutput,
          _gameState.withStoryFlags(const [MpStoryFlags.tomaMet]),
        ),
      ),
    if (_has(MpStoryFlags.tomaMet) && !_has(MpStoryFlags.blueSaltTomaLink))
      NarrativeChoice(
        label: l10n.sceneEightChoiceAskTomaGarden,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceAskTomaGarden,
          l10n.sceneEightAskTomaGardenOutput,
          _gameState.withStoryFlags(const [MpStoryFlags.blueSaltTomaLink]),
        ),
      ),
    if (_has(MpStoryFlags.tomaMet) && !_has(MpStoryFlags.tomaGardenInspected))
      NarrativeChoice(
        label: l10n.sceneEightChoiceInspectGarden,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceInspectGarden,
          l10n.sceneEightInspectTomaGardenOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 2))
              .withStoryFlags(const [
                MpStoryFlags.tomaGardenInspected,
                MpStoryFlags.tomaDrugTradeSuspected,
              ]),
        ),
      ),
    if (_has(MpStoryFlags.tomaMet) &&
        _canSearchTomaHut &&
        !_has(MpStoryFlags.tomaHutSearched))
      NarrativeChoice(
        label: l10n.sceneEightChoiceSearchTomaHut,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceSearchTomaHut,
          l10n.sceneEightSearchTomaHutOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 2))
              .withStoryFlags(const [
                MpStoryFlags.tomaHutSearched,
                MpStoryFlags.tomaDrugTradeKnown,
                MpStoryFlags.oldFordMapFound,
              ]),
        ),
      ),
    if (_has(MpStoryFlags.tomaDrugTradeKnown) &&
        !_has(MpStoryFlags.tomaConfessed))
      NarrativeChoice(
        label: l10n.sceneEightChoiceConfrontTomaTrade,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceConfrontTomaTrade,
          l10n.sceneEightConfrontTomaTradeOutput,
          _gameState.withStoryFlags(const [
            MpStoryFlags.tomaConfessed,
            MpStoryFlags.tomaIndirectGuiltKnown,
          ]),
        ),
      ),
    if (_has(MpStoryFlags.tomaConfessed) &&
        !_has(MpStoryFlags.tomaLocationRevealed)) ...[
      NarrativeChoice(
        label: l10n.sceneEightChoiceThreatenTomaGarden,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceThreatenTomaGarden,
          l10n.sceneEightThreatenTomaGardenOutput,
          _gameState
              .applyDelta(const GameStateDelta(ruthlessness: 2, conviction: 1))
              .withStoryFlags(const [
                MpStoryFlags.tomaLocationRevealed,
                MpStoryFlags.tomaHostile,
              ]),
        ),
      ),
      if (_has(MpStoryFlags.blueSaltKnown))
        NarrativeChoice(
          label: l10n.sceneEightChoiceBargainToma,
          onSelected: () => _applyChoice(
            l10n.sceneEightChoiceBargainToma,
            l10n.sceneEightBargainWithTomaOutput,
            _gameState
                .applyDelta(const GameStateDelta(awareness: 1, conviction: 1))
                .withStoryFlags(const [
                  MpStoryFlags.tomaLocationRevealed,
                  MpStoryFlags.blueSaltBargainOpen,
                ]),
          ),
        ),
      if (_gameState.empathy >= 2 || _gameState.awareness >= 5)
        NarrativeChoice(
          label: l10n.sceneEightChoiceMakeTomaUnderstand,
          onSelected: () => _applyChoice(
            l10n.sceneEightChoiceMakeTomaUnderstand,
            l10n.sceneEightMakeTomaUnderstandOutput,
            _gameState
                .applyDelta(const GameStateDelta(empathy: 1))
                .withStoryFlags(const [
                  MpStoryFlags.tomaLocationRevealed,
                  MpStoryFlags.tomaRemorseStarted,
                ])
                .withInventoryFlags(const [MpInventoryFlags.graftingKnife]),
          ),
        ),
    ],
    if (_canFindCamp)
      NarrativeChoice(
        label: l10n.sceneEightChoiceFindCamp,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceFindCamp,
          l10n.sceneEightFindRiverCampOutput,
          _gameState.withStoryFlags(const [
            MpStoryFlags.banditCampFound,
            MpStoryFlags.dunjaFound,
          ]),
        ),
      ),
  ];

  List<NarrativeChoice> _campChoices(AppLocalizations l10n) => [
    if (!_has(MpStoryFlags.banditCampObserved))
      NarrativeChoice(
        label: l10n.sceneEightChoiceObserveCamp,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceObserveCamp,
          l10n.sceneEightObserveBanditCampOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 2))
              .withStoryFlags(const [MpStoryFlags.banditCampObserved]),
        ),
      ),
    if (!_has(MpStoryFlags.vidanRecognized))
      NarrativeChoice(
        label: l10n.sceneEightChoiceRecognizeVidan,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceRecognizeVidan,
          l10n.sceneEightRecognizeVidanOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 3))
              .withStoryFlags(const [
                MpStoryFlags.vidanRecognized,
                MpStoryFlags.siviGazMemoryStarted,
              ]),
        ),
      ),
    if (_has(MpStoryFlags.vidanRecognized) &&
        !_has(MpStoryFlags.siviGazSabotageKnown))
      NarrativeChoice(
        label: l10n.sceneEightChoiceAskVidanMemory,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceAskVidanMemory,
          l10n.sceneEightAskVidanMemoryOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 2))
              .withStoryFlags(const [
                MpStoryFlags.siviGazSabotageKnown,
                MpStoryFlags.vidanKnowsPlayerAlive,
              ]),
        ),
      ),
    if (_gameState.hasStrangeThinKey &&
        !_has(MpStoryFlags.sceneEightKeyShownToVidan))
      NarrativeChoice(
        label: l10n.sceneEightChoiceShowKeyVidan,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceShowKeyVidan,
          l10n.sceneEightShowKeyToVidanOutput,
          _gameState
              .applyDelta(const GameStateDelta(awareness: 2))
              .withStoryFlags(const [
                MpStoryFlags.sceneEightKeyShownToVidan,
                MpStoryFlags.quietVoiceInterest,
              ]),
        ),
      ),
    NarrativeChoice(
      label: _canPreparedFight
          ? l10n.sceneEightChoicePreparedFight
          : l10n.sceneEightChoiceRecklessFight,
      onSelected: () => _canPreparedFight
          ? _preparedFight(l10n)
          : _showGameOver(l10n.sceneEightRecklessFightDeathOutput),
    ),
    if (_canUseShonelicaDistraction && !_has(MpStoryFlags.banditCampDistracted))
      NarrativeChoice(
        label: l10n.sceneEightChoiceShonelicaDistract,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceShonelicaDistract,
          l10n.sceneEightShonelicaDistractionOutput,
          _gameState.withStoryFlags(const [MpStoryFlags.banditCampDistracted]),
        ),
      ),
    if (_has(MpStoryFlags.banditCampDistracted) && _hasAnyBobbyPin)
      NarrativeChoice(
        label: l10n.sceneEightChoiceUnlockCage,
        onSelected: () => _stealthRescue(l10n, useBobbyPin: true),
      ),
    if (_has(MpStoryFlags.banditCampDistracted) && _hasAnyKnife)
      NarrativeChoice(
        label: l10n.sceneEightChoiceCutCagePin,
        onSelected: () => _stealthRescue(l10n, useBobbyPin: false),
      ),
    if (_canNegotiate)
      NarrativeChoice(
        label: l10n.sceneEightChoiceNegotiateBlueSalt,
        onSelected: () => _negotiateBlueSalt(l10n),
      ),
    if (_ransomResourceCount >= 2)
      NarrativeChoice(
        label: l10n.sceneEightChoiceRansomDunja,
        onSelected: () => _ransomDunja(l10n),
      ),
    if (_canNegotiate &&
        (_gameState.ruthlessness >= 2 || _gameState.conviction >= 4))
      NarrativeChoice(
        label: l10n.sceneEightChoiceTakeBanditCut,
        onSelected: () => _takeBanditCut(l10n),
      ),
  ];

  List<NarrativeChoice> _saltChoices(AppLocalizations l10n) => [
    NarrativeChoice(
      label: l10n.sceneEightChoiceReturnBlueSalt,
      onSelected: () => _applyChoice(
        l10n.sceneEightChoiceReturnBlueSalt,
        l10n.sceneEightReturnBlueSaltOutput,
        _gameState
            .applyDelta(const GameStateDelta(empathy: 2))
            .withStoryFlags(const [
              MpStoryFlags.dunjaKeptBlueSalt,
              MpStoryFlags.tomaCropDeclines,
              MpStoryFlags.sceneEightSaltDecisionMade,
            ]),
      ),
    ),
    NarrativeChoice(
      label: l10n.sceneEightChoiceGiveSaltToma,
      onSelected: () => _applyChoice(
        l10n.sceneEightChoiceGiveSaltToma,
        l10n.sceneEightGiveBlueSaltToTomaOutput,
        _gameState
            .applyDelta(const GameStateDelta(ruthlessness: 2, empathy: -2))
            .copyWith(hasSmallCoins: true)
            .withStoryFlags(const [
              MpStoryFlags.tomaDrugRoutePreserved,
              MpStoryFlags.sceneEightSaltDecisionMade,
            ])
            .withInventoryFlags(const [MpInventoryFlags.riverTradeToken]),
      ),
    ),
    NarrativeChoice(
      label: l10n.sceneEightChoiceDestroyOperation,
      onSelected: () => _applyChoice(
        l10n.sceneEightChoiceDestroyOperation,
        l10n.sceneEightDestroyTomaOperationOutput,
        _gameState
            .applyDelta(const GameStateDelta(conviction: 2, awareness: 1))
            .withStoryFlags(const [
              MpStoryFlags.tomaOperationDestroyed,
              MpStoryFlags.sceneEightSaltDecisionMade,
            ]),
      ),
    ),
  ];

  List<NarrativeChoice> _endingChoices(AppLocalizations l10n) => [
    if (_has(MpStoryFlags.sceneEightHelpForMoney) && !_rewardSettled) ...[
      NarrativeChoice(
        label: l10n.sceneEightChoiceTakeReward,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceTakeReward,
          l10n.sceneEightTakeShonelicaRewardOutput,
          _gameState.copyWith(hasSmallCoins: true).withStoryFlags(const [
            MpStoryFlags.sceneEightTookReward,
          ]),
        ),
      ),
      NarrativeChoice(
        label: l10n.sceneEightChoiceRefuseLateReward,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceRefuseLateReward,
          l10n.sceneEightRefuseLateRewardOutput,
          _gameState
              .applyDelta(const GameStateDelta(empathy: 1, influence: 1))
              .withStoryFlags(const [
                MpStoryFlags.sceneEightRefusedLateReward,
                MpStoryFlags.shonelicaAlly,
              ]),
        ),
      ),
    ],
    if (_rewardSettled &&
        (_has(MpStoryFlags.shonelicaTrust) ||
            _has(MpStoryFlags.sceneEightRefusedLateReward)) &&
        !_gameState.hasInventoryFlag(MpInventoryFlags.shonelicaToken))
      NarrativeChoice(
        label: l10n.sceneEightChoiceAcceptShonelicaContact,
        onSelected: () => _applyChoice(
          l10n.sceneEightChoiceAcceptShonelicaContact,
          l10n.sceneEightShonelicaAllyOutput,
          _gameState
              .applyDelta(const GameStateDelta(influence: 2))
              .withStoryFlags(const [
                MpStoryFlags.shonelicaAlly,
                MpStoryFlags.dunjaAlly,
              ])
              .withInventoryFlags(const [MpInventoryFlags.shonelicaToken]),
        ),
      ),
    if (_rewardSettled)
      NarrativeChoice(
        label: l10n.sceneEightChoiceLeaveForValley,
        onSelected: () => _leaveForValley(l10n),
      ),
  ];

  void _preparedFight(AppLocalizations l10n) {
    final healthCost = _gameState.hasOldArmor ? -10 : -18;
    _applyChoice(
      l10n.sceneEightChoicePreparedFight,
      l10n.sceneEightPreparedFightSuccessOutput,
      _gameState
          .applyDelta(
            GameStateDelta(conviction: 3, empathy: 1, health: healthCost),
          )
          .withStoryFlags(const [
            MpStoryFlags.riverBanditsDefeated,
            MpStoryFlags.dunjaRescued,
          ]),
    );
  }

  void _stealthRescue(AppLocalizations l10n, {required bool useBobbyPin}) {
    final label = useBobbyPin
        ? l10n.sceneEightChoiceUnlockCage
        : l10n.sceneEightChoiceCutCagePin;
    final output = useBobbyPin
        ? l10n.sceneEightUnlockCageOutput
        : l10n.sceneEightCutCagePinOutput;
    _applyChoice(
      label,
      output,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 2))
          .withStoryFlags(const [
            MpStoryFlags.dunjaRescued,
            MpStoryFlags.dunjaRescuedStealth,
            MpStoryFlags.bandSurvivesSceneEight,
            MpStoryFlags.vidanKnowsPlayerAlive,
          ]),
    );
  }

  void _negotiateBlueSalt(AppLocalizations l10n) {
    _applyChoice(
      l10n.sceneEightChoiceNegotiateBlueSalt,
      l10n.sceneEightNegotiateBlueSaltOutput,
      _gameState.withStoryFlags(const [
        MpStoryFlags.dunjaRescued,
        MpStoryFlags.dunjaRescuedByBargain,
        MpStoryFlags.tomaDrugRoutePreserved,
        MpStoryFlags.bandSurvivesSceneEight,
      ]),
    );
  }

  void _ransomDunja(AppLocalizations l10n) {
    _applyChoice(
      l10n.sceneEightChoiceRansomDunja,
      l10n.sceneEightRansomDunjaOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1, conviction: 1))
          .copyWith(
            hasSmallCoins: false,
            hasHalfThinRing: false,
            hasStrangeCoin: false,
            hasRustySword: false,
            hasOldArmor: false,
          )
          .withStoryFlags(const [
            MpStoryFlags.dunjaRescued,
            MpStoryFlags.dunjaRansomed,
            MpStoryFlags.bandSurvivesSceneEight,
          ]),
    );
  }

  void _takeBanditCut(AppLocalizations l10n) {
    _applyChoice(
      l10n.sceneEightChoiceTakeBanditCut,
      l10n.sceneEightTakeBanditCutOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(empathy: -6, ruthlessness: 5, influence: -2),
          )
          .copyWith(hasSmallCoins: true)
          .withStoryFlags(const [
            MpStoryFlags.dunjaAbandonedToBandits,
            MpStoryFlags.shonelicaBetrayed,
          ])
          .withInventoryFlags(const [MpInventoryFlags.banditPayment]),
    );
  }

  void _spareVidan(AppLocalizations l10n) {
    _applyChoice(
      l10n.sceneEightChoiceSpareVidan,
      l10n.sceneEightSpareVidanOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1, awareness: 2))
          .withStoryFlags(const [
            MpStoryFlags.vidanSpared,
            MpStoryFlags.orvenNameKnown,
            MpStoryFlags.vidanKnowsPlayerAlive,
          ]),
    );
  }

  void _killVidan(AppLocalizations l10n) {
    _applyChoice(
      l10n.sceneEightChoiceKillVidan,
      l10n.sceneEightKillVidanOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 2, conviction: 1))
          .withStoryFlags(const [MpStoryFlags.vidanKilled]),
    );
  }

  void _askDunjaBlueSalt(AppLocalizations l10n) {
    _applyChoice(
      l10n.sceneEightChoiceAskDunjaBlueSalt,
      l10n.sceneEightDunjaBlueSaltRevealOutput,
      _gameState.applyDelta(const GameStateDelta(awareness: 2)).withStoryFlags(
        const [MpStoryFlags.dunjaHiddenBlueSaltRevealed],
      ),
    );
  }

  void _leaveForValley(AppLocalizations l10n) {
    _applyChoice(
      l10n.sceneEightChoiceLeaveForValley,
      l10n.sceneEightLeaveForValleyOutput,
      _gameState.withStoryFlags(const [
        MpStoryFlags.sceneEightCompleted,
        MpStoryFlags.mpEnteredValley,
      ]),
    );
  }

  void _showGameOver(String output) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => GameOverView(deathText: output)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return NarrativeSceneView(
      title: l10n.sceneEightTitle,
      body: _sceneBody(l10n),
      choices: _choices(l10n),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        l10n,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneEightRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
