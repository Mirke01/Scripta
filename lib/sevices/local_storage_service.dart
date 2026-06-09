import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:scripta/models/game_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  // --- Ključevi za SharedPreferences ---
  static const String _localeKey = 'selected_language_code';
  static const String _routeKeyPrefix = 'saved_route_';
  static const String _progressKeyPrefix = 'chapter_progress_';
  static const String _gameStateKeyPrefix = 'chapter_game_state_';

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
  // 2. NAVIGACIJA / SAVE GAME RUTE
  // ==========================================

  // miricV: Čuva poslednju rutu na kojoj je igrač stao u specifičnom poglavlju (npr. 'mp_ch1' -> '/scene-three/')
  static Future<void> saveChapterRoute(
    String chapterId,
    String routeName,
  ) async {
    final prefs = await _getPrefs();
    await prefs.setString('$_routeKeyPrefix$chapterId', routeName);
  }

  // miricV: Čita sačuvanu rutu za poglavlje. Ako nema ništa, vratiće null (što znači da se kreće ispočetka)
  static Future<String?> getChapterRoute(String chapterId) async {
    final prefs = await _getPrefs();
    return prefs.getString('$_routeKeyPrefix$chapterId');
  }

  // ==========================================
  // 3. PROGRES POGLAVLJA (Progress Bar)
  // ==========================================

  // miricV: Čuva procenat prelaska poglavlja (double vrednost od 0.0 do 1.0)
  static Future<void> saveChapterProgress(
    String chapterId,
    double progress,
  ) async {
    final prefs = await _getPrefs();
    await prefs.setDouble(
      '$_progressKeyPrefix$chapterId',
      progress.clamp(0.0, 1.0),
    );
  }

  // miricV: Čita trenutni progres. Ako igrač nikada nije pokrenuo poglavlje, podrazumevano vraća 0.0 (0%)
  static Future<double> getChapterProgress(String chapterId) async {
    final prefs = await _getPrefs();
    return prefs.getDouble('$_progressKeyPrefix$chapterId') ?? 0.0;
  }

  // ==========================================
  // 4. GAME STATE SNAPSHOT
  // ==========================================

  static Future<void> saveChapterGameState(
    String chapterId,
    GameState gameState,
  ) async {
    final prefs = await _getPrefs();
    await prefs.setString(
      '$_gameStateKeyPrefix$chapterId',
      jsonEncode(gameState.toJson()),
    );
  }

  static Future<GameState?> getChapterGameState(String chapterId) async {
    final prefs = await _getPrefs();
    final rawGameState = prefs.getString('$_gameStateKeyPrefix$chapterId');
    if (rawGameState == null) {
      return null;
    }

    final decodedGameState = jsonDecode(rawGameState);
    if (decodedGameState is! Map<String, dynamic>) {
      return null;
    }

    return GameState.fromJson(decodedGameState);
  }
}
