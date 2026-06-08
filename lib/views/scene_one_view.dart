import 'package:flutter/material.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

class SceneOneView extends StatelessWidget {
  const SceneOneView({super.key, this.gameState = const GameState.initial()});

  final GameState gameState;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.sceneOneTitle,
      body: localizations.sceneOneBody,
    );
  }
}
