import 'package:scripta/models/game_state.dart';

const _unsetManualSaveSlot = Object();

class GameSaveSnapshot {
  const GameSaveSnapshot({
    required this.gameSlot,
    required this.chapterId,
    required this.routeName,
    required this.progress,
    required this.gameState,
    required this.savedAt,
    required this.isAutosave,
    this.manualSaveSlot,
  });

  final int gameSlot;
  final int? manualSaveSlot;
  final String chapterId;
  final String routeName;
  final double progress;
  final GameState gameState;
  final DateTime savedAt;
  final bool isAutosave;

  GameSaveSnapshot copyWith({
    int? gameSlot,
    Object? manualSaveSlot = _unsetManualSaveSlot,
    String? chapterId,
    String? routeName,
    double? progress,
    GameState? gameState,
    DateTime? savedAt,
    bool? isAutosave,
  }) {
    return GameSaveSnapshot(
      gameSlot: gameSlot ?? this.gameSlot,
      manualSaveSlot: identical(manualSaveSlot, _unsetManualSaveSlot)
          ? this.manualSaveSlot
          : manualSaveSlot as int?,
      chapterId: chapterId ?? this.chapterId,
      routeName: routeName ?? this.routeName,
      progress: progress ?? this.progress,
      gameState: gameState ?? this.gameState,
      savedAt: savedAt ?? this.savedAt,
      isAutosave: isAutosave ?? this.isAutosave,
    );
  }

  Map<String, Object?> toJson() {
    return {
      'gameSlot': gameSlot,
      'manualSaveSlot': manualSaveSlot,
      'chapterId': chapterId,
      'routeName': routeName,
      'progress': progress,
      'gameState': gameState.toJson(),
      'savedAt': savedAt.toIso8601String(),
      'isAutosave': isAutosave,
    };
  }

  factory GameSaveSnapshot.fromJson(Map<String, dynamic> json) {
    final rawGameState = json['gameState'];
    return GameSaveSnapshot(
      gameSlot: (json['gameSlot'] as num?)?.toInt() ?? 1,
      manualSaveSlot: (json['manualSaveSlot'] as num?)?.toInt(),
      chapterId: json['chapterId'] as String? ?? '',
      routeName: json['routeName'] as String? ?? '',
      progress: ((json['progress'] as num?)?.toDouble() ?? 0.0).clamp(0.0, 1.0),
      gameState: rawGameState is Map<String, dynamic>
          ? GameState.fromJson(rawGameState)
          : const GameState.initial(),
      savedAt:
          DateTime.tryParse(json['savedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      isAutosave: json['isAutosave'] as bool? ?? false,
    );
  }
}
