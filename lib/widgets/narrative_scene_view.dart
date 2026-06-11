import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/narrative_choice_history_group.dart';
import 'package:scripta/sevices/local_storage_service.dart';

const _narrativeScrollPixelsPerSecond = 18.0;
const _narrativeScrollStartDelay = Duration(seconds: 4);
const _debugNarrativeScrollFiller = '''

DEBUG SCROLL TEST
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789
END DEBUG SCROLL TEST
''';

class NarrativeSceneView extends StatefulWidget {
  const NarrativeSceneView({
    super.key,
    required this.title,
    required this.body,
    this.choices = const [],
    this.continueText,
    this.onContinue,
    this.saveGameData,
    this.previousChoiceGroups = const [],
    this.enableDebugScrollFiller = false,
  });

  final String title;
  final String body;
  final List<NarrativeChoice> choices;
  final String? continueText;
  final VoidCallback? onContinue;
  final SaveGameData? saveGameData;
  final List<NarrativeChoiceHistoryGroup> previousChoiceGroups;
  final bool enableDebugScrollFiller;

  @override
  State<NarrativeSceneView> createState() => _NarrativeSceneViewState();
}

class NarrativeChoice {
  const NarrativeChoice({required this.label, required this.onSelected});

  final String label;
  final VoidCallback onSelected;
}

class SaveGameData {
  const SaveGameData({
    required this.chapterId,
    required this.routeName,
    required this.progress,
    this.gameState,
  });

  final String chapterId;
  final String routeName;
  final double progress;
  final GameState? gameState;
}

class _NarrativeSceneViewState extends State<NarrativeSceneView> {
  final _scrollController = ScrollController();
  Timer? _autoScrollStartTimer;
  bool _autoScrollStarted = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _autoScrollStartTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant NarrativeSceneView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.body != widget.body || oldWidget.title != widget.title) {
      _autoScrollStartTimer?.cancel();
      _autoScrollStarted = false;
    }
  }

  void _startAutoScrollIfNeeded() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _autoScrollStarted || !_scrollController.hasClients) {
        return;
      }

      final maxScrollExtent = _scrollController.position.maxScrollExtent;
      if (maxScrollExtent <= 0) {
        return;
      }

      _autoScrollStarted = true;
      _autoScrollStartTimer = Timer(_narrativeScrollStartDelay, () {
        if (!mounted || !_scrollController.hasClients) {
          return;
        }

        final currentMaxScrollExtent =
            _scrollController.position.maxScrollExtent;
        final remainingScrollDistance =
            currentMaxScrollExtent - _scrollController.position.pixels;
        if (remainingScrollDistance <= 0) {
          return;
        }

        final seconds =
            (remainingScrollDistance / _narrativeScrollPixelsPerSecond).ceil();
        _scrollController.animateTo(
          currentMaxScrollExtent,
          duration: Duration(seconds: seconds),
          curve: Curves.linear,
        );
      });
    });
  }

  Future<void> _saveGame(AppLocalizations localizations) async {
    final saveGameData = widget.saveGameData;
    if (saveGameData == null || _isSaving) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    await LocalStorageService.saveChapterRoute(
      saveGameData.chapterId,
      saveGameData.routeName,
    );
    await LocalStorageService.saveChapterProgress(
      saveGameData.chapterId,
      saveGameData.progress,
    );
    final gameState = saveGameData.gameState;
    if (gameState != null) {
      await LocalStorageService.saveChapterGameState(
        saveGameData.chapterId,
        gameState,
      );
    }

    // check if user is on current screen - if not, just close function (crash save)
    if (!mounted) {
      return;
    }

    setState(() {
      _isSaving = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(localizations.saveGameSuccessMessage)),
    );
  }

  void _showPreviousChoices(AppLocalizations localizations) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizations.previousChoicesTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: widget.previousChoiceGroups.length,
                    itemBuilder: (context, groupIndex) {
                      final group = widget.previousChoiceGroups[groupIndex];
                      return Padding(
                        padding: EdgeInsets.only(top: groupIndex == 0 ? 0 : 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              group.sceneTitle,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 6),
                            for (
                              var index = 0;
                              index < group.choices.length;
                              index++
                            )
                              ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: Text('${index + 1}.'),
                                title: Text(group.choices[index]),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final body = kDebugMode && widget.enableDebugScrollFiller
        ? '${widget.body}$_debugNarrativeScrollFiller'
        : widget.body;
    final canSaveGame = widget.saveGameData != null;
    final hasPreviousChoices = widget.previousChoiceGroups.isNotEmpty;

    _startAutoScrollIfNeeded();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.orangeAccent,
        title: Text(widget.title),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(color: Color(0xFF0D0A08)),
              child: Opacity(
                opacity: 0.18,
                child: Image.asset(
                  'assets/images/scripta_logo.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: Colors.orangeAccent,
                              fontWeight: FontWeight.w700,
                              shadows: const [
                                Shadow(
                                  blurRadius: 8,
                                  color: Colors.black87,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        body,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Colors.white,
                              height: 1.55,
                              shadows: const [
                                Shadow(
                                  blurRadius: 6,
                                  color: Colors.black87,
                                  offset: Offset(0, 1),
                                ),
                              ],
                            ),
                      ),
                      if (widget.choices.isNotEmpty) ...[
                        const SizedBox(height: 32),
                        for (final choice in widget.choices) ...[
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.orangeAccent,
                                side: const BorderSide(
                                  color: Colors.orangeAccent,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 14,
                                ),
                              ),
                              onPressed: choice.onSelected,
                              child: Text(
                                choice.label,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ],
                      if (hasPreviousChoices) ...[
                        const SizedBox(height: 20),
                        Align(
                          alignment: Alignment.centerRight,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.orangeAccent,
                              side: const BorderSide(
                                color: Colors.orangeAccent,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 14,
                              ),
                            ),
                            onPressed: () =>
                                _showPreviousChoices(localizations),
                            icon: const Icon(Icons.history),
                            label: Text(localizations.previousChoicesButton),
                          ),
                        ),
                      ],
                      if (widget.continueText != null &&
                          widget.onContinue != null) ...[
                        const SizedBox(height: 32),
                        Wrap(
                          alignment: WrapAlignment.end,
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            if (canSaveGame) ...[
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.orangeAccent,
                                  side: const BorderSide(
                                    color: Colors.orangeAccent,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 14,
                                  ),
                                ),
                                onPressed: _isSaving
                                    ? null
                                    : () => _saveGame(localizations),
                                icon: _isSaving
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.save),
                                label: Text(localizations.saveGameButton),
                              ),
                            ],
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orangeAccent,
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 14,
                                ),
                              ),
                              onPressed: widget.onContinue,
                              child: Text(widget.continueText!),
                            ),
                          ],
                        ),
                      ],
                      if (canSaveGame &&
                          (widget.continueText == null ||
                              widget.onContinue == null)) ...[
                        const SizedBox(height: 32),
                        Align(
                          alignment: Alignment.centerRight,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.orangeAccent,
                              side: const BorderSide(
                                color: Colors.orangeAccent,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 14,
                              ),
                            ),
                            onPressed: _isSaving
                                ? null
                                : () => _saveGame(localizations),
                            icon: _isSaving
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.save),
                            label: Text(localizations.saveGameButton),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
