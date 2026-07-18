import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:scripta/models/narrative_choice_history_group.dart';

/// Re-localizes narrative text that was persisted as an already translated
/// string by older and current game saves.
///
/// Narrative history can contain text from more than one locale when the
/// language is changed during a game. The ARB files let us map those persisted
/// strings back to their localization keys and render them in one locale.
class NarrativeHistoryLocalizer {
  NarrativeHistoryLocalizer._();

  static const _supportedLocaleCodes = ['en', 'sr', 'es'];
  static final Map<String, Map<String, String>> _translations = {};
  static Future<void>? _initialization;

  static Future<void> ensureInitialized({AssetBundle? bundle}) {
    return _initialization ??= _loadTranslations(bundle ?? rootBundle);
  }

  static Future<void> _loadTranslations(AssetBundle bundle) async {
    final loadedTranslations = await Future.wait(
      _supportedLocaleCodes.map((localeCode) async {
        final json =
            jsonDecode(await bundle.loadString('lib/l10n/app_$localeCode.arb'))
                as Map<String, dynamic>;
        return MapEntry(localeCode, <String, String>{
          for (final entry in json.entries)
            if (_isNarrativeKey(entry.key) && entry.value is String)
              entry.key: entry.value as String,
        });
      }),
    );

    _translations
      ..clear()
      ..addEntries(loadedTranslations);
  }

  static bool _isNarrativeKey(String key) {
    return key.startsWith('sceneOne') ||
        key.startsWith('sceneTwo') ||
        key.startsWith('sceneThree') ||
        key.startsWith('sceneFour') ||
        key.startsWith('sceneFive') ||
        key.startsWith('sceneSix') ||
        key.startsWith('sceneSeven') ||
        key.startsWith('sceneEight') ||
        key.startsWith('mpTravel') ||
        key == 'useRoadBobbyPinOutput';
  }

  static String localizeText(String text, String targetLocaleCode) {
    if (text.isEmpty || _translations.isEmpty) {
      return text;
    }

    final targetTranslations = _translations[targetLocaleCode];
    if (targetTranslations == null) {
      return text;
    }

    var localizedText = text;
    final tokenValues = <String>[];

    String tokenFor(String value) {
      final token = '\u{E000}${tokenValues.length}\u{E001}';
      tokenValues.add(value);
      return token;
    }

    // Protect text that is already in the requested locale. This is important
    // for a body made from a freshly localized introduction and stale history.
    final targetValues =
        targetTranslations.values
            .where(_canReplace)
            .toSet()
            .toList(growable: false)
          ..sort((a, b) => b.length.compareTo(a.length));
    for (final value in targetValues) {
      if (localizedText.contains(value)) {
        localizedText = localizedText.replaceAll(value, tokenFor(value));
      }
    }

    final replacements = <String, String>{};
    for (final localeEntry in _translations.entries) {
      if (localeEntry.key == targetLocaleCode) {
        continue;
      }
      for (final translationEntry in localeEntry.value.entries) {
        final sourceValue = translationEntry.value;
        final targetValue = targetTranslations[translationEntry.key];
        if (targetValue == null ||
            targetValue == sourceValue ||
            !_canReplace(sourceValue)) {
          continue;
        }
        replacements.putIfAbsent(sourceValue, () => targetValue);
      }
    }

    final sourceValues = replacements.keys.toList(growable: false)
      ..sort((a, b) => b.length.compareTo(a.length));
    for (final sourceValue in sourceValues) {
      if (localizedText.contains(sourceValue)) {
        localizedText = localizedText.replaceAll(
          sourceValue,
          tokenFor(replacements[sourceValue]!),
        );
      }
    }

    for (var index = 0; index < tokenValues.length; index++) {
      localizedText = localizedText.replaceAll(
        '\u{E000}$index\u{E001}',
        tokenValues[index],
      );
    }
    return localizedText;
  }

  static bool _canReplace(String value) {
    // Parameterized strings cannot be matched reliably after interpolation.
    return value.isNotEmpty && !value.contains(RegExp(r'\{[^}]+\}'));
  }

  static List<NarrativeChoiceHistoryGroup> localizeChoiceGroups(
    List<NarrativeChoiceHistoryGroup> groups,
    String targetLocaleCode,
  ) {
    return groups
        .map(
          (group) => NarrativeChoiceHistoryGroup(
            sceneTitle: localizeText(group.sceneTitle, targetLocaleCode),
            choices: group.choices
                .map((choice) => localizeText(choice, targetLocaleCode))
                .toList(growable: false),
          ),
        )
        .toList(growable: false);
  }
}
