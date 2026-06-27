import 'dart:math';

import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/widgets/narrative_scene_view.dart';

class GameOverView extends StatefulWidget {
  const GameOverView({
    super.key,
    required this.deathText,
    this.closingMessageIndex,
  }) : assert(
         closingMessageIndex == null ||
             (closingMessageIndex >= 0 && closingMessageIndex < 4),
       );

  final String deathText;
  final int? closingMessageIndex;

  @override
  State<GameOverView> createState() => _GameOverViewState();
}

class _GameOverViewState extends State<GameOverView> {
  late final int _closingMessageIndex =
      widget.closingMessageIndex ?? Random().nextInt(4);
  bool _isHandlingAction = false;

  String _closingMessage(AppLocalizations localizations) {
    return switch (_closingMessageIndex) {
      0 => localizations.gameOverClosingText1,
      1 => localizations.gameOverClosingText2,
      2 => localizations.gameOverClosingText3,
      _ => localizations.gameOverClosingText4,
    };
  }

  Future<void> _reloadLastSave(AppLocalizations localizations) async {
    if (_isHandlingAction) return;
    _isHandlingAction = true;

    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    final snapshot = activeGameSlot == null
        ? null
        : await LocalStorageService.getLatestSnapshotForGameSlot(
            activeGameSlot,
          );

    if (!mounted) return;
    if (snapshot == null) {
      _isHandlingAction = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(localizations.gameOverNoSaveAvailable)),
      );
      return;
    }

    await LocalStorageService.setActiveGameSlot(snapshot.gameSlot);
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      snapshot.routeName,
      (_) => false,
      arguments: snapshot,
    );
  }

  Future<void> _startOver() async {
    if (_isHandlingAction) return;
    _isHandlingAction = true;

    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (activeGameSlot != null) {
      await LocalStorageService.restartGameSlot(activeGameSlot);
    }

    if (!mounted) return;
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(introSceneRoute, (_) => false);
  }

  void _quit() {
    if (_isHandlingAction) return;
    Navigator.of(context).pushNamedAndRemoveUntil(mainMenuRoute, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return NarrativeSceneView(
      title: localizations.gameOverTitle,
      body: '${widget.deathText}\n\n${_closingMessage(localizations)}',
      choices: [
        NarrativeChoice(
          label: localizations.reloadLastSave,
          onSelected: () => _reloadLastSave(localizations),
        ),
        NarrativeChoice(label: localizations.startOver, onSelected: _startOver),
        NarrativeChoice(label: localizations.quitGameOption, onSelected: _quit),
      ],
    );
  }
}
