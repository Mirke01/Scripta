import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_crafting.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/scene_one_view.dart';
import 'package:scripta/views/scene_three_view.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

const _mpChapterOneId = 'mp_ch1';

class SceneTwoView extends StatefulWidget {
  const SceneTwoView({
    super.key,
    this.initialGameState = const GameState.initial(),
    this.loadSavedGameState = false,
  });

  final GameState initialGameState;
  final bool loadSavedGameState;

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
    });
  }

  void _applyChoice(String output, GameState gameState) {
    setState(() {
      _eventOutputs.add(output);
      _gameState = gameState;
    });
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
        onSelected: _openSceneThree,
      ),
      NarrativeChoice(
        label: localizations.sceneTwoChoiceLeaveBody,
        onSelected: _leaveBody,
      ),
    ];
  }

  void _searchCoat(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoSearchCoatOutput,
      _gameState.copyWith(
        wallCorpseCoatSearched: true,
        hasCrumpledLoveLetter: true,
      ),
    );
  }

  void _readLetter(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoReadLetterOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(wallCorpseLoveLetterRead: true),
    );
  }

  void _searchBoots(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoSearchBootsOutput,
      _gameState.copyWith(wallCorpseBootsSearched: true),
    );
  }

  void _takeKnife(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoTakeKnifeOutput,
      _gameState
          .applyDelta(const GameStateDelta(ruthlessness: 1))
          .copyWith(hasKnife: true),
    );
  }

  void _leaveKnife(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoLeaveKnifeOutput,
      _gameState
          .applyDelta(const GameStateDelta(empathy: 1))
          .copyWith(leftWallCorpseKnife: true),
    );
  }

  void _searchCorpseCarefully(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneTwoSearchCorpseCarefullyOutput,
      _gameState
          .applyDelta(const GameStateDelta(awareness: 1))
          .copyWith(wallCorpseCarefullySearched: true, hasHalfThinRing: true),
    );
  }

  void _craftBobbyPin(AppLocalizations localizations) {
    _applyChoice(
      localizations.sceneThreeCraftBobbyPinOutput,
      craftBobbyPin(_gameState),
    );
  }

  void _leaveBody() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneOneView(initialGameState: _gameState),
      ),
    );
  }

  void _openSceneThree() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneThreeView(initialGameState: _gameState),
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
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: sceneTwoRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
