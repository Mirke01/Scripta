import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageStorageService {
  // Ključ pod kojim balansiramo string jezika u lokalnoj memoriji
  static const String _localeKey = 'selected_language_code';

  // miricV: Funkcija za trajno zapisivanje izabranog jezika na fleš memoriju telefona
  static Future<void> cacheLocale(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, languageCode);
  }

  // miricV: Čitamo sačuvan jezik. Ako korisnik prvi put pokreće igru (nema ništa u memoriji),
  // ako funkcija vraća null, to nam je signal da u LoginView-u treba da mu prikažemo dijalog za izbor jezika.
  static Future<Locale?> getCachedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_localeKey);

    if (languageCode == null) return null;
    return Locale(languageCode);
  }
}
