import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_crafting.dart';
import 'package:scripta/models/mp_chapter_one_history.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/scene_one_view.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';

class SceneThreeView extends StatefulWidget {
  const SceneThreeView({
    super.key,
    this.initialGameState = const GameState.initial(),
    this.loadSavedGameState = false,
  });

  final GameState initialGameState;
  final bool loadSavedGameState;

  @override
  State<SceneThreeView> createState() => _SceneThreeViewState();
}

class _SceneThreeViewState extends State<SceneThreeView> {
  late GameState _gameState;
  final List<String> _eventOutputs = [];

  @override
  void initState() {
    super.initState();
    _gameState = widget.initialGameState;
    _restoreSceneHistory();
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
      _restoreSceneHistory();
    });
  }

  void _restoreSceneHistory() {
    _eventOutputs
      ..clear()
      ..addAll(
        _gameState
            .narrativeHistoryForScene(sceneThreeRoute)
            .map((entry) => entry.output),
      );
  }

  void _applyChoice(String choiceLabel, String output, GameState gameState) {
    setState(() {
      if (output.isNotEmpty) {
        _eventOutputs.add(output);
      }
      _gameState = gameState.addNarrativeHistoryEntry(
        sceneRoute: sceneThreeRoute,
        choiceLabel: choiceLabel,
        output: output,
      );
    });
  }

  void _recordChoice(String choiceLabel) {
    _gameState = _gameState.addNarrativeHistoryEntry(
      sceneRoute: sceneThreeRoute,
      choiceLabel: choiceLabel,
      output: '',
    );
  }

  String _sceneBody(AppLocalizations localizations) {
    if (_eventOutputs.isEmpty) {
      return localizations.sceneThreeBody;
    }

    return '${localizations.sceneThreeBody}\n\n${_eventOutputs.join('\n\n')}';
  }

  bool get _potionDecisionMade =>
      _gameState.potionIngested ||
      _gameState.hasDarkPotion ||
      _gameState.darkPotionSpilled;

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    return [
      if (!_gameState.doorCorpseHandOpened)
        NarrativeChoice(
          label: localizations.sceneThreeChoiceOpenHand,
          onSelected: () => _openHand(localizations),
        ),
      if (!_gameState.doorCorpseBeltSearched)
        NarrativeChoice(
          label: localizations.sceneThreeChoiceSearchBelt,
          onSelected: () => _searchBelt(localizations),
        ),
      if (_gameState.doorCorpseBeltSearched &&
          _gameState.hasBentWire &&
          !_gameState.doorCorpseWireInspected)
        NarrativeChoice(
          label: localizations.sceneThreeChoiceInspectWire,
          onSelected: () => _inspectWire(localizations),
        ),
      if (_gameState.doorCorpseBeltSearched &&
          !_gameState.doorCorpseBottleInspected &&
          !_potionDecisionMade)
        NarrativeChoice(
          label: localizations.sceneThreeChoiceInspectBottle,
          onSelected: () => _inspectBottle(localizations),
        ),
      if (_gameState.doorCorpseBottleInspected && !_potionDecisionMade) ...[
        NarrativeChoice(
          label: localizations.sceneThreeChoiceDrinkPotion,
          onSelected: () => _drinkPotion(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneThreeChoiceSavePotion,
          onSelected: () => _savePotion(localizations),
        ),
        NarrativeChoice(
          label: localizations.sceneThreeChoiceSpillPotion,
          onSelected: () => _spillPotion(localizations),
        ),
      ],
      if (canCraftBobbyPin(_gameState))
        NarrativeChoice(
          label: localizations.sceneThreeChoiceCraftBobbyPin,
          onSelected: () => _craftBobbyPin(localizations),
        ),
      NarrativeChoice(
        label: localizations.sceneThreeChoiceLeaveBody,
        onSelected: () => _leaveBody(localizations),
      ),
    ];
  }

  void _openHand(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceOpenHand,
      localizations.sceneThreeOpenHandOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(doorCorpseHandOpened: true, hasKey: true),
    );
  }

  void _searchBelt(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceSearchBelt,
      localizations.sceneThreeSearchBeltOutput,
      _gameState.copyWith(
        doorCorpseBeltSearched: true,
        hasBentWire: true,
        hasDarkWax: true,
        hasSmallCoins: true,
      ),
    );
  }

  void _inspectWire(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceInspectWire,
      localizations.sceneThreeInspectWireOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(doorCorpseWireInspected: true),
    );
  }

  void _inspectBottle(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceInspectBottle,
      localizations.sceneThreeInspectBottleOutput,
      _gameState.copyWith(doorCorpseBottleInspected: true),
    );
  }

  void _drinkPotion(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceDrinkPotion,
      localizations.sceneThreeDrinkPotionOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 1, health: 25))
          .copyWith(potionIngested: true, hasDarkPotion: false),
    );
  }

  void _savePotion(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceSavePotion,
      localizations.sceneThreeSavePotionOutput,
      _gameState.copyWith(hasDarkPotion: true),
    );
  }

  void _spillPotion(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeChoiceSpillPotion,
      localizations.sceneThreeSpillPotionOutput,
      _gameState
          .applyDelta(const GameStateDelta(conviction: 1))
          .copyWith(darkPotionSpilled: true, hasDarkPotion: false),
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
    _recordChoice(localizations.sceneThreeChoiceLeaveBody);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneOneView(initialGameState: _gameState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.sceneThreeTitle,
      body: _sceneBody(localizations),
      choices: _choices(localizations),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        localizations,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneThreeRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
