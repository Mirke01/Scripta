import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:scripta/common_functions/show_language_dialog.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/narrative_choice_history_group.dart';
import 'package:scripta/models/narrative_history_localizer.dart';
import 'package:scripta/sevices/local_storage_service.dart';

const _narrativeScrollPixelsPerSecond = 10.0;
const _narrativeScrollStartDelay = Duration(seconds: 6);
const _newBodyStartIndicatorDuration = Duration(seconds: 2);
const _newBodyStartIndicatorFadeDuration = Duration(milliseconds: 350);
const _newBodyStartIndicatorGap = 8.0;
const _newBodyStartViewportInset = 44.0;
const _mpSceneBackgroundColor = Color(0xFF070504);
const _mpScenePanelColor = Color(0xFF0E0C0A);
const _mpSceneChoiceColor = Color(0xFF12100D);
const _mpSceneBorderColor = Color(0x33FFAB40);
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
  final _bodyTextKey = GlobalKey();
  Timer? _autoScrollStartTimer;
  Timer? _newBodyStartIndicatorFadeTimer;
  Timer? _newBodyStartIndicatorRemoveTimer;
  double? _newBodyStartIndicatorOffset;
  bool _autoScrollStarted = false;
  bool _isNewBodyStartIndicatorVisible = false;
  bool _isPreviousChoicesVisible = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _autoScrollStartTimer?.cancel();
    _newBodyStartIndicatorFadeTimer?.cancel();
    _newBodyStartIndicatorRemoveTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant NarrativeSceneView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.body != widget.body || oldWidget.title != widget.title) {
      _resetAutoScrollDelay();
      if (widget.body.startsWith(oldWidget.body) &&
          widget.body.length > oldWidget.body.length) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _jumpToNewBodyStart(oldWidget.body, widget.body);
        });
      }
    }
  }

  TextStyle _narrativeTextStyle() {
    return TextStyle(
      color: Colors.white.withValues(alpha: 0.9),
      fontSize: 16,
      height: 1.6,
      fontStyle: FontStyle.italic,
    );
  }

  void _jumpToNewBodyStart(String oldBody, String newBody) {
    if (!mounted ||
        !_scrollController.hasClients ||
        !newBody.startsWith(oldBody) ||
        newBody.length <= oldBody.length) {
      return;
    }

    final textContext = _bodyTextKey.currentContext;
    final renderObject = textContext?.findRenderObject();
    if (renderObject is! RenderParagraph || renderObject.size.width <= 0) {
      return;
    }

    var newTextStartIndex = oldBody.length;
    while (newTextStartIndex < newBody.length) {
      final codeUnit = newBody.codeUnitAt(newTextStartIndex);
      if (codeUnit != 10 && codeUnit != 13) {
        break;
      }
      newTextStartIndex++;
    }

    final newTextOffset = renderObject
        .getOffsetForCaret(TextPosition(offset: newTextStartIndex), Rect.zero)
        .dy;
    final position = _scrollController.position;
    final targetOffset = (newTextOffset - _newBodyStartViewportInset)
        .clamp(position.minScrollExtent, position.maxScrollExtent)
        .toDouble();
    _scrollController.jumpTo(targetOffset);

    final maxIndicatorOffset = position.viewportDimension <= 2
        ? 0.0
        : position.viewportDimension - 2;
    final indicatorOffset =
        (newTextOffset - targetOffset - _newBodyStartIndicatorGap)
            .clamp(0.0, maxIndicatorOffset)
            .toDouble();
    _showNewBodyStartIndicator(indicatorOffset);
  }

  void _showNewBodyStartIndicator(double offset) {
    _newBodyStartIndicatorFadeTimer?.cancel();
    _newBodyStartIndicatorRemoveTimer?.cancel();

    setState(() {
      _newBodyStartIndicatorOffset = offset;
      _isNewBodyStartIndicatorVisible = true;
    });

    _newBodyStartIndicatorFadeTimer = Timer(_newBodyStartIndicatorDuration, () {
      if (!mounted) {
        return;
      }
      setState(() {
        _isNewBodyStartIndicatorVisible = false;
      });
    });

    _newBodyStartIndicatorRemoveTimer = Timer(
      _newBodyStartIndicatorDuration + _newBodyStartIndicatorFadeDuration,
      () {
        if (!mounted) {
          return;
        }
        setState(() {
          _newBodyStartIndicatorOffset = null;
        });
      },
    );
  }

  void _startAutoScrollIfNeeded() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          _isPreviousChoicesVisible ||
          _autoScrollStarted ||
          !_scrollController.hasClients) {
        return;
      }

      final maxScrollExtent = _scrollController.position.maxScrollExtent;
      if (maxScrollExtent <= 0) {
        return;
      }

      _autoScrollStarted = true;
      _autoScrollStartTimer = Timer(_narrativeScrollStartDelay, () {
        if (!mounted ||
            _isPreviousChoicesVisible ||
            !_scrollController.hasClients) {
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

  void _resetAutoScrollDelay() {
    _autoScrollStartTimer?.cancel();
    _autoScrollStartTimer = null;
    _autoScrollStarted = false;
  }

  void _pauseAutoScroll() {
    _resetAutoScrollDelay();
    if (!_scrollController.hasClients) {
      return;
    }

    final position = _scrollController.position;
    _scrollController.jumpTo(
      position.pixels.clamp(position.minScrollExtent, position.maxScrollExtent),
    );
  }

  Future<void> _saveManualGame(
    AppLocalizations localizations,
    int manualSaveSlot,
  ) async {
    final saveGameData = widget.saveGameData;
    if (saveGameData == null || _isSaving) {
      return;
    }

    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (!mounted || activeGameSlot == null) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final gameState = saveGameData.gameState;
    if (gameState == null) {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
      return;
    }

    await LocalStorageService.saveManualGame(
      manualSaveSlot,
      GameSaveSnapshot(
        gameSlot: activeGameSlot,
        manualSaveSlot: manualSaveSlot,
        chapterId: saveGameData.chapterId,
        routeName: saveGameData.routeName,
        progress: saveGameData.progress,
        gameState: gameState,
        savedAt: DateTime.now(),
        isAutosave: false,
      ),
    );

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

  Future<void> _showManualSaveSlots(AppLocalizations localizations) async {
    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (!mounted || activeGameSlot == null) {
      return;
    }

    final snapshots = await LocalStorageService.getManualSaveSnapshots(
      activeGameSlot,
    );
    if (!mounted) {
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: _mpSceneBackgroundColor,
      barrierColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (sheetContext) {
        return _MpSheetSurface(
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: LocalStorageService.manualSaveSlotCount,
            itemBuilder: (context, index) {
              final manualSaveSlot = index + 1;
              final snapshot = snapshots[index];
              return _MpSheetTile(
                leading: Icons.save,
                title: '${localizations.saveSlot} $manualSaveSlot',
                subtitle: _saveSlotSubtitle(localizations, snapshot),
                trailing: ElevatedButton(
                  style: _mpSheetButtonStyle(),
                  onPressed: _isSaving
                      ? null
                      : () async {
                          await _saveManualGame(localizations, manualSaveSlot);
                          if (sheetContext.mounted) {
                            Navigator.of(sheetContext).pop();
                          }
                        },
                  child: Text(localizations.saveGameButton),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _showManualLoadSlots(AppLocalizations localizations) async {
    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (!mounted) {
      return;
    }

    if (activeGameSlot == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(localizations.startOrLoadGameSlotFirst)),
      );
      return;
    }

    final snapshots = await LocalStorageService.getManualSaveSnapshots(
      activeGameSlot,
    );
    if (!mounted) {
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: _mpSceneBackgroundColor,
      barrierColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (sheetContext) {
        return _MpSheetSurface(
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: LocalStorageService.manualSaveSlotCount,
            itemBuilder: (context, index) {
              final manualSaveSlot = index + 1;
              final snapshot = snapshots[index];
              return _MpSheetTile(
                leading: Icons.folder_open,
                title: '${localizations.saveSlot} $manualSaveSlot',
                subtitle: _saveSlotSubtitle(localizations, snapshot),
                trailing: ElevatedButton(
                  style: _mpSheetButtonStyle(),
                  onPressed: snapshot == null
                      ? null
                      : () async {
                          await LocalStorageService.setActiveGameSlot(
                            activeGameSlot,
                          );
                          if (sheetContext.mounted) {
                            Navigator.of(sheetContext).pop();
                          }
                          if (mounted) {
                            Navigator.of(context).pushReplacementNamed(
                              snapshot.routeName,
                              arguments: snapshot,
                            );
                          }
                        },
                  child: Text(localizations.load),
                ),
              );
            },
          ),
        );
      },
    );
  }

  String _saveSlotSubtitle(
    AppLocalizations localizations,
    GameSaveSnapshot? snapshot,
  ) {
    if (snapshot == null) {
      return localizations.emptySlot;
    }

    final savedAt = snapshot.savedAt.toLocal().toString();
    final timestamp = savedAt.length >= 16 ? savedAt.substring(0, 16) : savedAt;
    final progress = (snapshot.progress * 100).round();
    return '$timestamp - $progress%';
  }

  Future<void> _showPreviousChoices(AppLocalizations localizations) async {
    setState(() {
      _isPreviousChoicesVisible = true;
    });
    _pauseAutoScroll();

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: _mpSceneBackgroundColor,
      barrierColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (context) {
        final localeCode = Localizations.localeOf(context).languageCode;
        final choiceGroups = NarrativeHistoryLocalizer.localizeChoiceGroups(
          widget.previousChoiceGroups,
          localeCode,
        );
        return _MpSheetSurface(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizations.previousChoicesTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.orangeAccent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: choiceGroups.length,
                    itemBuilder: (context, groupIndex) {
                      final group = choiceGroups[groupIndex];
                      return Padding(
                        padding: EdgeInsets.only(top: groupIndex == 0 ? 0 : 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              group.sceneTitle,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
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
                                leading: Text(
                                  '${index + 1}.',
                                  style: const TextStyle(
                                    color: Colors.orangeAccent,
                                  ),
                                ),
                                title: Text(
                                  group.choices[index],
                                  style: const TextStyle(color: Colors.white70),
                                ),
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

    if (!mounted) {
      return;
    }

    setState(() {
      _isPreviousChoicesVisible = false;
    });
    _resetAutoScrollDelay();
    _startAutoScrollIfNeeded();
  }

  void _handleMenuAction(String value, AppLocalizations localizations) {
    if (value == 'save') {
      _showManualSaveSlots(localizations);
      return;
    }
    if (value == 'load') {
      _showManualLoadSlots(localizations);
      return;
    }
    if (value == 'language') {
      showLanguageDialog(context);
      return;
    }
    if (value == 'quit') {
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(mainMenuRoute, (_) => false);
    }
  }

  PopupMenuItem<String> _menuItem({
    required String value,
    required IconData icon,
    required String label,
    Color color = Colors.white,
  }) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(
            icon,
            color: color == Colors.white ? Colors.orangeAccent : color,
          ),
          const SizedBox(width: 10),
          Text(label, style: TextStyle(color: color)),
        ],
      ),
    );
  }

  Widget _choiceTile({
    required int index,
    required String label,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: _mpSceneChoiceColor,
        borderRadius: BorderRadius.circular(4),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          splashColor: Colors.orangeAccent.withValues(alpha: 0.12),
          highlightColor: Colors.orangeAccent.withValues(alpha: 0.05),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: _mpSceneBorderColor),
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 4,
                    color: Colors.orangeAccent.withValues(alpha: 0.7),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      '${index + 1}'.padLeft(2, '0'),
                      style: TextStyle(
                        color: Colors.orangeAccent.withValues(alpha: 0.65),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 16,
                        bottom: 16,
                        right: 8,
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.88),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.3,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Icon(
                      Icons.chevron_right,
                      color: Colors.orangeAccent.withValues(alpha: 0.4),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final localeCode = Localizations.localeOf(context).languageCode;
    final localizedBody = NarrativeHistoryLocalizer.localizeText(
      widget.body,
      localeCode,
    );
    final body = kDebugMode && widget.enableDebugScrollFiller
        ? '$localizedBody$_debugNarrativeScrollFiller'
        : localizedBody;
    final canSaveGame = widget.saveGameData != null;
    final hasPreviousChoices = widget.previousChoiceGroups.isNotEmpty;

    _startAutoScrollIfNeeded();

    return Scaffold(
      backgroundColor: _mpSceneBackgroundColor,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: PopupMenuButton<String>(
          color: _mpSceneChoiceColor,
          icon: const Icon(Icons.tune, color: Colors.orangeAccent, size: 26),
          onSelected: (value) => _handleMenuAction(value, localizations),
          itemBuilder: (context) {
            return [
              if (canSaveGame)
                _menuItem(
                  value: 'save',
                  icon: Icons.save,
                  label: localizations.saveGameButton,
                ),
              _menuItem(
                value: 'load',
                icon: Icons.folder_open,
                label: localizations.loadGame,
              ),
              _menuItem(
                value: 'language',
                icon: Icons.language,
                label: localizations.changeLanguageOption,
              ),
              const PopupMenuDivider(color: Colors.white24),
              _menuItem(
                value: 'quit',
                icon: Icons.logout,
                label: localizations.quitGameOption,
                color: Colors.redAccent,
              ),
            ];
          },
        ),
        actions: const [],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _mpScenePanelColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _mpSceneBorderColor),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: SingleChildScrollView(
                              controller: _scrollController,
                              physics: const BouncingScrollPhysics(),
                              child: Text(
                                key: _bodyTextKey,
                                body,
                                style: _narrativeTextStyle(),
                              ),
                            ),
                          ),
                          if (_newBodyStartIndicatorOffset != null)
                            Positioned(
                              left: 0,
                              right: 0,
                              top: _newBodyStartIndicatorOffset,
                              child: IgnorePointer(
                                child: AnimatedOpacity(
                                  key: const Key(
                                    'new-body-start-indicator-opacity',
                                  ),
                                  opacity: _isNewBodyStartIndicatorVisible
                                      ? 1
                                      : 0,
                                  duration: _newBodyStartIndicatorFadeDuration,
                                  curve: Curves.easeOut,
                                  child: Container(
                                    key: const Key('new-body-start-indicator'),
                                    height: 2,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(
                                        alpha: 0.92,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.white.withValues(
                                            alpha: 0.45,
                                          ),
                                          blurRadius: 6,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * 0.38,
                    ),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (
                            var index = 0;
                            index < widget.choices.length;
                            index++
                          )
                            _choiceTile(
                              index: index,
                              label: widget.choices[index].label,
                              onTap: widget.choices[index].onSelected,
                            ),
                          if (hasPreviousChoices)
                            _choiceTile(
                              index: widget.choices.length,
                              label: localizations.previousChoicesButton,
                              onTap: () => _showPreviousChoices(localizations),
                            ),
                          if (widget.continueText != null &&
                              widget.onContinue != null)
                            _choiceTile(
                              index:
                                  widget.choices.length +
                                  (hasPreviousChoices ? 1 : 0),
                              label: widget.continueText!,
                              onTap: widget.onContinue!,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

ButtonStyle _mpSheetButtonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: Colors.orangeAccent,
    disabledBackgroundColor: Colors.orangeAccent.withValues(alpha: 0.25),
    foregroundColor: Colors.black,
    disabledForegroundColor: Colors.white54,
  );
}

class _MpSheetSurface extends StatelessWidget {
  const _MpSheetSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: _mpSceneBackgroundColor,
        padding: const EdgeInsets.only(top: 8, bottom: 12),
        child: child,
      ),
    );
  }
}

class _MpSheetTile extends StatelessWidget {
  const _MpSheetTile({
    required this.leading,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final IconData leading;
  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _mpSceneChoiceColor,
        border: Border.all(color: _mpSceneBorderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        iconColor: Colors.orangeAccent,
        leading: Icon(leading),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
        trailing: trailing,
      ),
    );
  }
}
