import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const int gameSlotCount = 5;
  static const int manualSaveSlotCount = 5;

  // --- Ključevi za SharedPreferences ---
  static const String _localeKey = 'selected_language_code';
  static const String _activeGameSlotKey = 'active_game_slot';
  static const String _gameSlotKeyPrefix = 'game_slot_';

  // miricV: Pomoćna metoda za dobijanje SharedPreferences instance kako ne bismo ponavljali kod
  static Future<SharedPreferences> _getPrefs() async =>
      await SharedPreferences.getInstance();

  // ==========================================
  // 1. JEZICI/LOKALIZACIJA
  // ==========================================

  static Future<void> cacheLocale(String languageCode) async {
    final prefs = await _getPrefs();
    await prefs.setString(_localeKey, languageCode);
  }

  static Future<Locale?> getCachedLocale() async {
    final prefs = await _getPrefs();
    final languageCode = prefs.getString(_localeKey);
    if (languageCode == null) return null;
    return Locale(languageCode);
  }

  // ==========================================
  // 2. GAME SLOTOVI
  // ==========================================

  static Future<int?> getActiveGameSlot() async {
    final prefs = await _getPrefs();
    final slot = prefs.getInt(_activeGameSlotKey);
    if (slot == null || slot < 1 || slot > gameSlotCount) {
      return null;
    }
    return slot;
  }

  static Future<void> setActiveGameSlot(int gameSlot) async {
    if (!_isValidGameSlot(gameSlot)) return;

    final prefs = await _getPrefs();
    await prefs.setInt(_activeGameSlotKey, gameSlot);
    await prefs.setString(_gameSlotUpdatedAtKey(gameSlot), _nowString());
  }

  static Future<void> startNewGameSlot(int gameSlot) async {
    if (!_isValidGameSlot(gameSlot)) return;

    final prefs = await _getPrefs();
    if (await _hasGameSlotData(prefs, gameSlot)) return;

    final now = _nowString();
    await prefs.setInt(_activeGameSlotKey, gameSlot);
    await prefs.setString(_gameSlotCreatedAtKey(gameSlot), now);
    await prefs.setString(_gameSlotUpdatedAtKey(gameSlot), now);
  }

  static Future<void> restartGameSlot(int gameSlot) async {
    if (!_isValidGameSlot(gameSlot)) return;

    await deleteGameSlot(gameSlot);
    await startNewGameSlot(gameSlot);
  }

  static Future<void> deleteGameSlot(int gameSlot) async {
    if (!_isValidGameSlot(gameSlot)) return;

    final prefs = await _getPrefs();
    final slotPrefix = _gameSlotPrefix(gameSlot);
    for (final key in prefs.getKeys().where(
      (key) => key.startsWith(slotPrefix),
    )) {
      await prefs.remove(key);
    }

    if (prefs.getInt(_activeGameSlotKey) == gameSlot) {
      await prefs.remove(_activeGameSlotKey);
    }
  }

  static Future<bool> hasGameSlotData(int gameSlot) async {
    if (!_isValidGameSlot(gameSlot)) return false;

    final prefs = await _getPrefs();
    return _hasGameSlotData(prefs, gameSlot);
  }

  static Future<DateTime?> getGameSlotUpdatedAt(int gameSlot) async {
    if (!_isValidGameSlot(gameSlot)) return null;

    final prefs = await _getPrefs();
    return DateTime.tryParse(
      prefs.getString(_gameSlotUpdatedAtKey(gameSlot)) ?? '',
    );
  }

  static Future<GameSaveSnapshot?> getLatestSnapshotForGameSlot(
    int gameSlot,
  ) async {
    if (!_isValidGameSlot(gameSlot)) return null;

    final prefs = await _getPrefs();
    final snapshots = prefs
        .getKeys()
        .where((key) => key.startsWith(_gameSlotPrefix(gameSlot)))
        .map((key) => _readSnapshotFromPrefs(prefs, key))
        .whereType<GameSaveSnapshot>()
        .toList(growable: false);

    if (snapshots.isEmpty) return null;

    snapshots.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    return snapshots.first;
  }

  static Future<GameSaveSnapshot?> getLatestManualSaveSnapshotForGameSlot(
    int gameSlot,
  ) async {
    final snapshots = (await getManualSaveSnapshots(
      gameSlot,
    )).whereType<GameSaveSnapshot>().toList(growable: false);

    if (snapshots.isEmpty) return null;

    snapshots.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    return snapshots.first;
  }

  // ==========================================
  // 3. AUTOSAVE ZA CHAPTER SELECT / CONTINUE
  // ==========================================

  static Future<void> saveChapterAutosave(GameSaveSnapshot snapshot) async {
    if (!_isValidGameSlot(snapshot.gameSlot)) return;

    final prefs = await _getPrefs();
    await prefs.setString(
      _chapterAutosaveKey(snapshot.gameSlot, snapshot.chapterId),
      jsonEncode(
        snapshot
            .copyWith(
              isAutosave: true,
              manualSaveSlot: null,
              progress: snapshot.progress.clamp(0.0, 1.0),
              savedAt: DateTime.now(),
            )
            .toJson(),
      ),
    );
    await prefs.setString(
      _gameSlotUpdatedAtKey(snapshot.gameSlot),
      _nowString(),
    );
  }

  static Future<GameSaveSnapshot?> getChapterAutosaveSnapshot(
    int gameSlot,
    String chapterId,
  ) async {
    if (!_isValidGameSlot(gameSlot)) return null;

    final prefs = await _getPrefs();
    return _readSnapshotFromPrefs(
      prefs,
      _chapterAutosaveKey(gameSlot, chapterId),
    );
  }

  // ==========================================
  // 4. RUČNI SAVE SLOTOVI
  // ==========================================

  static Future<void> saveManualGame(
    int manualSaveSlot,
    GameSaveSnapshot snapshot,
  ) async {
    if (!_isValidGameSlot(snapshot.gameSlot) ||
        !_isValidManualSaveSlot(manualSaveSlot)) {
      return;
    }

    final prefs = await _getPrefs();
    await prefs.setString(
      _manualSaveKey(snapshot.gameSlot, manualSaveSlot),
      jsonEncode(
        snapshot
            .copyWith(
              isAutosave: false,
              manualSaveSlot: manualSaveSlot,
              progress: snapshot.progress.clamp(0.0, 1.0),
              savedAt: DateTime.now(),
            )
            .toJson(),
      ),
    );
    await prefs.setString(
      _gameSlotUpdatedAtKey(snapshot.gameSlot),
      _nowString(),
    );
  }

  static Future<GameSaveSnapshot?> getManualSaveSnapshot(
    int gameSlot,
    int manualSaveSlot,
  ) async {
    if (!_isValidGameSlot(gameSlot) ||
        !_isValidManualSaveSlot(manualSaveSlot)) {
      return null;
    }

    final prefs = await _getPrefs();
    return _readSnapshotFromPrefs(
      prefs,
      _manualSaveKey(gameSlot, manualSaveSlot),
    );
  }

  static Future<void> deleteManualSave(int gameSlot, int manualSaveSlot) async {
    if (!_isValidGameSlot(gameSlot) ||
        !_isValidManualSaveSlot(manualSaveSlot)) {
      return;
    }

    final prefs = await _getPrefs();
    await prefs.remove(_manualSaveKey(gameSlot, manualSaveSlot));
    await prefs.setString(_gameSlotUpdatedAtKey(gameSlot), _nowString());
  }

  static Future<List<GameSaveSnapshot?>> getManualSaveSnapshots(
    int gameSlot,
  ) async {
    final snapshots = <GameSaveSnapshot?>[];
    for (var slot = 1; slot <= manualSaveSlotCount; slot++) {
      snapshots.add(await getManualSaveSnapshot(gameSlot, slot));
    }
    return snapshots;
  }

  static GameSaveSnapshot? _readSnapshotFromPrefs(
    SharedPreferences prefs,
    String key,
  ) {
    final rawSnapshot = prefs.getString(key);
    if (rawSnapshot == null) return null;

    final Object? decodedSnapshot;
    try {
      decodedSnapshot = jsonDecode(rawSnapshot);
    } on FormatException {
      return null;
    }

    if (decodedSnapshot is! Map<String, dynamic>) {
      return null;
    }

    return GameSaveSnapshot.fromJson(decodedSnapshot);
  }

  static bool _isValidGameSlot(int gameSlot) {
    return gameSlot >= 1 && gameSlot <= gameSlotCount;
  }

  static bool _isValidManualSaveSlot(int manualSaveSlot) {
    return manualSaveSlot >= 1 && manualSaveSlot <= manualSaveSlotCount;
  }

  static Future<bool> _hasGameSlotData(
    SharedPreferences prefs,
    int gameSlot,
  ) async {
    final slotPrefix = _gameSlotPrefix(gameSlot);
    return prefs.getKeys().any((key) => key.startsWith(slotPrefix));
  }

  static String _gameSlotPrefix(int gameSlot) => '$_gameSlotKeyPrefix$gameSlot';

  static String _gameSlotCreatedAtKey(int gameSlot) {
    return '${_gameSlotPrefix(gameSlot)}_created_at';
  }

  static String _gameSlotUpdatedAtKey(int gameSlot) {
    return '${_gameSlotPrefix(gameSlot)}_updated_at';
  }

  static String _chapterAutosaveKey(int gameSlot, String chapterId) {
    return '${_gameSlotPrefix(gameSlot)}_autosave_$chapterId';
  }

  static String _manualSaveKey(int gameSlot, int manualSaveSlot) {
    return '${_gameSlotPrefix(gameSlot)}_manual_$manualSaveSlot';
  }

  static String _nowString() => DateTime.now().toIso8601String();
}
