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
import 'package:scripta/views/mp_chapter1_views/scene_seven_view.dart';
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
  bool get _hasRemedyIngredients =>
      _gameState.sceneSixFeverbarkTaken &&
      _gameState.sceneSixSilverYarrowTaken &&
      _gameState.sceneSixCleanClothBoiled;
  bool get _secondBearResolved =>
      _gameState.hasStoryFlag(MpStoryFlags.secondBearResolved);

  bool get _canKillBear =>
      _gameState.health == 50 &&
      !_gameState.hasStoryFlag(GameState.healthEverLostFlag) &&
      _gameState.potionIngested &&
      _gameState.bandageApplied &&
      _gameState.hasKnife &&
      _gameState.hasRustySword &&
      _gameState.hasOldArmor &&
      !_gameState.sceneSixMillRatKilled &&
      !_gameState.hasStoryFlag(MpStoryFlags.bearWoundedPlayer);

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

  Future<void> _saveAutosave([
    GameState? gameState,
    String routeName = sceneSixRoute,
  ]) async {
    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (activeGameSlot == null) {
      return;
    }
    final snapshotGameState = gameState ?? _gameState;

    await LocalStorageService.saveChapterAutosave(
      GameSaveSnapshot(
        gameSlot: activeGameSlot,
        chapterId: _mpChapterOneId,
        routeName: routeName,
        progress: calculateMpChapterOneProgress(snapshotGameState),
        gameState: snapshotGameState,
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
    if (_gameState.sceneSixForestPathFound) {
      return _forestChoices(localizations);
    }
    if (_gameState.sceneSixInsideMill) {
      return _millChoices(localizations);
    }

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
      if (_gameState.sceneSixEnteredMill)
        NarrativeChoice(
          label: localizations.sceneSixChoiceEnterMill,
          onSelected: () => _enterMill(localizations),
        ),
      if (_gameState.sceneSixEnteredMill && !_gameState.sceneSixAskedSoundBelow)
        NarrativeChoice(
          label: localizations.sceneSixChoiceAskSoundBelow,
          onSelected: () => _askSoundBelow(localizations),
        ),
      if (_gameState.sceneSixEnteredMill &&
          !_gameState.sceneSixAskedForestWarning)
        NarrativeChoice(
          label: localizations.sceneSixChoiceAskForestWarning,
          onSelected: () => _askForestWarning(localizations),
        ),
      if (_gameState.sceneSixEnteredMill &&
          _gameState.sceneSixBitterWaterStarted &&
          !_gameState.sceneSixRemedyPrepared) ...[
        if (!_gameState.sceneSixSilverYarrowTaken)
          NarrativeChoice(
            label: localizations.sceneSixChoiceTakeSilverYarrow,
            onSelected: () => _takeSilverYarrow(localizations),
          ),
        if (_hasRemedyIngredients)
          NarrativeChoice(
            label: localizations.sceneSixChoicePrepareRemedy,
            onSelected: () => _prepareRemedy(localizations),
          ),
      ],
      if (_gameState.sceneSixEnteredMill &&
          !_gameState.sceneSixForestPathFound &&
          (!_unaIsWithPlayer || _gameState.sceneSixRemedyPrepared))
        NarrativeChoice(
          label: localizations.sceneSixChoiceFollowForestPath,
          onSelected: () => _followForestPath(localizations),
        ),
    ];
  }

  List<NarrativeChoice> _millChoices(AppLocalizations localizations) {
    return [
      if (!_gameState.sceneSixMillRatKilled)
        NarrativeChoice(
          label: _gameState.hasKnife
              ? localizations.sceneSixChoiceKillRatWithKnife
              : localizations.sceneSixChoiceKillRatUnarmed,
          onSelected: () => _killMillRat(localizations),
        ),
      if (_gameState.sceneSixMillRatKilled &&
          _gameState.sceneSixBitterWaterStarted &&
          !_gameState.sceneSixRemedyPrepared) ...[
        if (!_gameState.sceneSixFeverbarkTaken)
          NarrativeChoice(
            label: localizations.sceneSixChoiceTakeFeverbark,
            onSelected: () => _takeFeverbark(localizations),
          ),
        if (!_gameState.sceneSixCleanClothBoiled)
          NarrativeChoice(
            label: localizations.sceneSixChoiceBoilCleanCloth,
            onSelected: () => _boilCleanCloth(localizations),
          ),
      ],
      NarrativeChoice(
        label: localizations.sceneSixChoiceExitMill,
        onSelected: () => _exitMill(localizations),
      ),
    ];
  }

  List<NarrativeChoice> _forestChoices(AppLocalizations localizations) {
    return [
      if (!_gameState.sceneSixBearEncountered &&
          !_gameState.sceneSixCaveMouthFound)
        NarrativeChoice(
          label: localizations.sceneSixChoiceFollowForestPath,
          onSelected: () => _followForestPath(localizations),
        ),
      if (_gameState.sceneSixBearEncountered &&
          !_gameState.sceneSixBearResolved) ...[
        NarrativeChoice(
          label: localizations.sceneSixChoiceBackAwayFromBear,
          onSelected: () => _backAwayFromBear(localizations),
        ),
        if (_gameState.hasKnife)
          NarrativeChoice(
            label: localizations.sceneSixChoiceDriveOffBear,
            onSelected: () => _driveOffBear(localizations),
          ),
      ],
      if (_gameState.sceneSixBearResolved && !_gameState.sceneSixCaveMouthFound)
        NarrativeChoice(
          label: localizations.sceneSixChoiceInspectCaveMouth,
          onSelected: () => _inspectCaveMouth(localizations),
        ),
      if (_gameState.sceneSixForestPathFound &&
          _gameState.sceneSixCaveMouthFound &&
          !_gameState.sceneSixEnteredCave)
        NarrativeChoice(
          label: localizations.sceneSixChoiceEnterCave,
          onSelected: () => _enterCave(localizations),
        ),
      if (_gameState.sceneSixEnteredCave && !_gameState.sceneSixCaveCacheOpened)
        NarrativeChoice(
          label: localizations.sceneSixChoiceOpenCaveCache,
          onSelected: () => _openCaveCache(localizations),
        ),
      if (_gameState.sceneSixCaveCacheOpened && !_secondBearResolved) ...[
        NarrativeChoice(
          label: localizations.sceneSixChoiceKillBear,
          onSelected: () => _killBear(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneSixChoiceBackDownSecondBear,
          onSelected: () => _backDownSecondBear(localizations),
        ),
        if (_gameState.hasOldArmor)
          NarrativeChoice(
            label: localizations.sceneSixChoiceUseArmorAsBait,
            onSelected: () => _useArmorAsBait(localizations),
          ),
      ],
      if (_gameState.sceneSixCaveCacheOpened &&
          _secondBearResolved &&
          !_gameState.sceneSixLeftForValley)
        NarrativeChoice(
          label: localizations.sceneSixChoiceLeaveForValley,
          onSelected: () => _leaveForValley(localizations),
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
    final firstEntry = !_gameState.sceneSixEnteredMill;
    _applyChoice(
      localizations.sceneSixChoiceEnterMill,
      firstEntry
          ? (_unaIsWithPlayer && !_gameState.sceneSixUnaLeftAtMill
                ? localizations.sceneSixEnterMillWithUnaOutput
                : localizations.sceneSixEnterMillOutput)
          : localizations.sceneSixReenterMillOutput,
      _gameState.copyWith(sceneSixEnteredMill: true, sceneSixInsideMill: true),
    );
  }

  void _killMillRat(AppLocalizations localizations) {
    final hasKnife = _gameState.hasKnife;
    _applyChoice(
      hasKnife
          ? localizations.sceneSixChoiceKillRatWithKnife
          : localizations.sceneSixChoiceKillRatUnarmed,
      hasKnife
          ? localizations.sceneSixKillRatWithKnifeOutput
          : localizations.sceneSixKillRatUnarmedOutput,
      _gameState
          .applyDelta(
            hasKnife
                ? const GameStateDelta(conviction: 1, health: -4)
                : const GameStateDelta(conviction: 1, health: -18),
          )
          .copyWith(sceneSixMillRatKilled: true),
    );
  }

  void _exitMill(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceExitMill,
      localizations.sceneSixExitMillOutput,
      _gameState.copyWith(sceneSixInsideMill: false),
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

  void _askForestWarning(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceAskForestWarning,
      localizations.sceneSixAskForestWarningOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSixAskedForestWarning: true),
    );
  }

  void _takeFeverbark(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceTakeFeverbark,
      localizations.sceneSixTakeFeverbarkOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSixFeverbarkTaken: true),
    );
  }

  void _takeSilverYarrow(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceTakeSilverYarrow,
      localizations.sceneSixTakeSilverYarrowOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSixSilverYarrowTaken: true),
    );
  }

  void _boilCleanCloth(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceBoilCleanCloth,
      localizations.sceneSixBoilCleanClothOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 1))
          .copyWith(sceneSixCleanClothBoiled: true),
    );
  }

  void _prepareRemedy(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoicePrepareRemedy,
      localizations.sceneSixPrepareRemedyOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 2, conviction: 1))
          .copyWith(sceneSixRemedyPrepared: true, sceneSixUnaLeftAtMill: true),
    );
  }

  void _followForestPath(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceFollowForestPath,
      localizations.sceneSixFollowForestPathOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(
            sceneSixInsideMill: false,
            sceneSixForestPathFound: true,
            sceneSixBearEncountered: true,
          ),
    );
  }

  void _backAwayFromBear(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceBackAwayFromBear,
      localizations.sceneSixBackAwayFromBearOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 2))
          .copyWith(sceneSixBearResolved: true),
    );
  }

  void _driveOffBear(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceDriveOffBear,
      localizations.sceneSixDriveOffBearOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 2, health: -10))
          .copyWith(sceneSixBearResolved: true)
          .withStoryFlags(const [MpStoryFlags.bearWoundedPlayer]),
    );
  }

  void _inspectCaveMouth(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceInspectCaveMouth,
      localizations.sceneSixInspectCaveMouthOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(sceneSixCaveMouthFound: true, hasMarkedCloth: true),
    );
  }

  void _enterCave(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceEnterCave,
      localizations.sceneSixEnterCaveOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 1))
          .copyWith(sceneSixEnteredCave: true),
    );
  }

  void _openCaveCache(AppLocalizations localizations) {
    final hasQuietTool = _gameState.hasBobbyPin || _gameState.hasBentWire;
    final output = hasQuietTool
        ? localizations.sceneSixOpenCaveCacheCleanOutput
        : localizations.sceneSixOpenCaveCacheForcedOutput;
    final delta = hasQuietTool
        ? const GameStateDelta(awareness: 2)
        : const GameStateDelta(conviction: 1, awareness: -1);
    _applyChoice(
      localizations.sceneSixChoiceOpenCaveCache,
      '$output\n\n${localizations.sceneSixSecondBearEncounterOutput}',
      _gameState
          .applyDelta(delta)
          .copyWith(
            sceneSixCaveCacheOpened: true,
            hasRustySword: true,
            hasOldArmor: true,
            hasStrangeCoin: true,
          )
          .withStoryFlags(const [MpStoryFlags.secondBearEncountered]),
    );
  }

  void _killBear(AppLocalizations localizations) {
    if (_canKillBear) {
      _applyChoice(
        localizations.sceneSixChoiceKillBear,
        localizations.sceneSixKillBearSuccessOutput,
        _gameState
            .applyDelta(
              const GameStateDelta(conviction: 3, awareness: 1, health: -6),
            )
            .withStoryFlags(const [
              MpStoryFlags.secondBearResolved,
              MpStoryFlags.bearKilled,
              MpStoryFlags.crudeArmorDamaged,
            ]),
      );
      return;
    }

    final fatal =
        !_gameState.potionIngested ||
        !_gameState.bandageApplied ||
        !_gameState.hasRustySword ||
        !_gameState.hasOldArmor ||
        _gameState.health <= 25;
    if (fatal) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => GameOverView(
            deathText: localizations.sceneSixKillBearDeathOutput,
          ),
        ),
      );
      return;
    }

    _applyChoice(
      localizations.sceneSixChoiceKillBear,
      localizations.sceneSixKillBearFailInjuredOutput,
      _gameState
          .applyDelta(
            const GameStateDelta(conviction: -1, awareness: 1, health: -30),
          )
          .copyWith(hasStrangeCoin: false)
          .withStoryFlags(const [
            MpStoryFlags.secondBearResolved,
            MpStoryFlags.bearWoundedPlayer,
          ]),
    );
  }

  void _backDownSecondBear(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceBackDownSecondBear,
      localizations.sceneSixSecondBearBackDownOutput,
      _gameState.applyDelta(const GameStateDelta(awareness: 1)).withStoryFlags(
        const [MpStoryFlags.secondBearResolved],
      ),
    );
  }

  void _useArmorAsBait(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneSixChoiceUseArmorAsBait,
      localizations.sceneSixUseArmorAsBaitOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(hasOldArmor: false)
          .withStoryFlags(const [MpStoryFlags.secondBearResolved]),
    );
  }

  void _leaveForValley(AppLocalizations localizations) {
    final output = _secondBearResolved
        ? localizations.sceneSixLeaveForValleyOutput
        : '${localizations.sceneSixSecondBearBackDownOutput}\n\n'
              '${localizations.sceneSixLeaveForValleyOutput}';
    final nextGameState = _gameState
        .applyDelta(const GameStateDelta(awareness: 1))
        .copyWith(sceneSixLeftForValley: true, ravnicaRouteKnown: true)
        .withStoryFlags(const [MpStoryFlags.secondBearResolved])
        .addNarrativeHistoryEntry(
          sceneRoute: sceneSixRoute,
          choiceLabel: localizations.sceneSixChoiceLeaveForValley,
          output: output,
        );
    setState(() {
      _eventOutputs.add(output);
      _gameState = nextGameState;
    });
    unawaited(_saveAutosave(nextGameState, sceneSevenRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneSevenView(initialGameState: nextGameState),
      ),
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
