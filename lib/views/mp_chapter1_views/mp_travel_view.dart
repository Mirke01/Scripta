import 'dart:async';

import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/mp_chapter_one_history.dart';
import 'package:scripta/models/mp_chapter_one_progress.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/mp_chapter1_views/scene_six_view.dart';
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

  Future<void> _saveAutosave(
    GameState gameState, [
    String routeName = mpTravelRoute,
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
        label: localizations.mpTravelChoiceOldMill,
        onSelected: () => _chooseOldMill(localizations),
      ),
    ];
  }

  void _chooseOldMill(AppLocalizations localizations) {
    final nextGameState = _gameState
        .copyWith(mpTravelDestinationChosen: true)
        .addNarrativeHistoryEntry(
          sceneRoute: mpTravelRoute,
          choiceLabel: localizations.mpTravelChoiceOldMill,
          output: localizations.mpTravelOldMillOutput,
        );
    setState(() {
      _eventOutputs.add(localizations.mpTravelOldMillOutput);
      _gameState = nextGameState;
    });
    unawaited(_saveAutosave(nextGameState, sceneSixRoute));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => SceneSixView(initialGameState: nextGameState),
      ),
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
