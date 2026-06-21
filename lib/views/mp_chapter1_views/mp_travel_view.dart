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

class MpTravelView extends StatefulWidget {
  const MpTravelView({
    super.key,
    this.initialGameState = const GameState.initial(),
  });

  final GameState initialGameState;

  @override
  State<MpTravelView> createState() => _MpTravelViewState();
}

class _MpTravelViewState extends State<MpTravelView> {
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
            .narrativeHistoryForScene(mpTravelRoute)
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
        sceneRoute: mpTravelRoute,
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
        routeName: mpTravelRoute,
        progress: calculateMpChapterOneProgress(gameState),
        gameState: gameState,
        savedAt: DateTime.now(),
        isAutosave: true,
      ),
    );
  }

  String _sceneBody(AppLocalizations localizations) {
    if (_eventOutputs.isEmpty) {
      return localizations.mpTravelBody;
    }

    return '${localizations.mpTravelBody}\n\n${_eventOutputs.join('\n\n')}';
  }

  List<NarrativeChoice> _choices(AppLocalizations localizations) {
    if (_gameState.mpTravelDestinationChosen) {
      return const [];
    }

    return [
      NarrativeChoice(
        label: localizations.mpTravelChoiceMainRoad,
        onSelected: () => _chooseMainRoad(localizations),
      ),
      if (_gameState.dryCreekRouteKnown)
        NarrativeChoice(
          label: localizations.mpTravelChoiceDryCreek,
          onSelected: () => _chooseDryCreek(localizations),
        ),
      if (_gameState.oldMillRouteKnown)
        NarrativeChoice(
          label: localizations.mpTravelChoiceOldMill,
          onSelected: () => _chooseOldMill(localizations),
        ),
      if (_gameState.ravnicaRouteKnown)
        NarrativeChoice(
          label: localizations.mpTravelChoiceRavnica,
          onSelected: () => _chooseRavnica(localizations),
        ),
    ];
  }

  void _chooseMainRoad(AppLocalizations localizations) {
    _applyChoice(
      localizations.mpTravelChoiceMainRoad,
      localizations.mpTravelMainRoadOutput,
      _gameState.copyWith(mpTravelDestinationChosen: true),
    );
  }

  void _chooseDryCreek(AppLocalizations localizations) {
    _applyChoice(
      localizations.mpTravelChoiceDryCreek,
      localizations.mpTravelDryCreekOutput,
      _gameState.copyWith(mpTravelDestinationChosen: true),
    );
  }

  void _chooseOldMill(AppLocalizations localizations) {
    _applyChoice(
      localizations.mpTravelChoiceOldMill,
      localizations.mpTravelOldMillOutput,
      _gameState.copyWith(mpTravelDestinationChosen: true),
    );
  }

  void _chooseRavnica(AppLocalizations localizations) {
    _applyChoice(
      localizations.mpTravelChoiceRavnica,
      localizations.mpTravelRavnicaOutput,
      _gameState.copyWith(mpTravelDestinationChosen: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.mpTravelTitle,
      body: _sceneBody(localizations),
      choices: _choices(localizations),
      previousChoiceGroups: buildMpChapterOneChoiceHistoryGroups(
        _gameState,
        localizations,
      ),
      saveGameData: SaveGameData(
        chapterId: _mpChapterOneId,
        routeName: mpTravelRoute,
        progress: calculateMpChapterOneProgress(_gameState),
        gameState: _gameState,
      ),
    );
  }
}
