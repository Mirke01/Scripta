import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

class IntroSceneView extends StatelessWidget {
  const IntroSceneView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.introSceneTitle,
      body: localizations.introSceneBody,
      continueText: localizations.introSceneContinue,
      enableDebugScrollFiller: true,
      onContinue: () {
        Navigator.of(context).pushReplacementNamed(sceneOneRoute);
      },
    );
  }
}
