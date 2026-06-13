import 'package:scripta/models/game_save_snapshot.dart';

// miricV: Enum koji jasno definise o kom protagonisti se radi unutar kampanje
enum ProtagonistType { male, female }

class ChapterItem {
  const ChapterItem({
    required this.id,
    required this.title,
    required this.protagonist,
    required this.imageAsset,
    required this.route,
    this.currentProgress = 0.0, // miricV: Vrednost od 0.0 do 1.0 (0% do 100%)
    this.hasSavedGame = false,
    this.autosaveSnapshot,
  });

  final String id;
  final String title;
  final ProtagonistType protagonist;
  final String imageAsset;
  final String route;
  final double currentProgress;
  final bool hasSavedGame;
  final GameSaveSnapshot? autosaveSnapshot;

  // miricV: copyWith metoda u slucaju da kasnije budemo azurirali progress kroz State Management
  ChapterItem copyWith({
    String? id,
    String? title,
    ProtagonistType? protagonist,
    String? imageAsset,
    String? route,
    double? currentProgress,
    bool? hasSavedGame,
    GameSaveSnapshot? autosaveSnapshot,
  }) {
    return ChapterItem(
      id: id ?? this.id,
      title: title ?? this.title,
      protagonist: protagonist ?? this.protagonist,
      imageAsset: imageAsset ?? this.imageAsset,
      route: route ?? this.route,
      currentProgress: currentProgress ?? this.currentProgress,
      hasSavedGame: hasSavedGame ?? this.hasSavedGame,
      autosaveSnapshot: autosaveSnapshot ?? this.autosaveSnapshot,
    );
  }
}
