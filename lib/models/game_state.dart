enum GameStat {
  empathy('EMP'),
  ruthlessness('RUT'),
  awareness('AWR'),
  conviction('CNV'),
  influence('INF');

  const GameStat(this.code);

  final String code;
}

class GameStateDelta {
  const GameStateDelta({
    this.empathy = 0,
    this.ruthlessness = 0,
    this.awareness = 0,
    this.conviction = 0,
    this.influence = 0,
    this.health = 0,
  });

  final int empathy;
  final int ruthlessness;
  final int awareness;
  final int conviction;
  final int influence;
  final int health;
}

class NarrativeHistoryEntry {
  const NarrativeHistoryEntry({
    required this.sceneRoute,
    required this.choiceLabel,
    required this.output,
  });

  final String sceneRoute;
  final String choiceLabel;
  final String output;

  Map<String, Object> toJson() {
    return {
      'sceneRoute': sceneRoute,
      'choiceLabel': choiceLabel,
      'output': output,
    };
  }

  factory NarrativeHistoryEntry.fromJson(Map<String, dynamic> json) {
    return NarrativeHistoryEntry(
      sceneRoute: json['sceneRoute'] as String? ?? '',
      choiceLabel: json['choiceLabel'] as String? ?? '',
      output: json['output'] as String? ?? '',
    );
  }
}

class GameState {
  const GameState({
    this.empathy = 0,
    this.ruthlessness = 0,
    this.awareness = 0,
    this.conviction = 0,
    this.influence = 0,
    this.health = 50,
    this.lookedAtSelf = false,
    this.roomSearched = false,
    this.innerDoubtUnlocked = false,
    this.doorSuspicionUnlocked = false,
    this.potionIngested = false,
    this.thirdBodyRevealed = false,
    this.hasBobbyPin = false,
    this.hasKey = false,
    this.doorOpened = false,
    this.doorCorpseHandOpened = false,
    this.doorCorpseBeltSearched = false,
    this.doorCorpseWireInspected = false,
    this.doorCorpseBottleInspected = false,
    this.hasBentWire = false,
    this.hasDarkWax = false,
    this.hasSmallCoins = false,
    this.hasDarkPotion = false,
    this.darkPotionSpilled = false,
    this.wallCorpseCoatSearched = false,
    this.hasCrumpledLoveLetter = false,
    this.wallCorpseLoveLetterRead = false,
    this.wallCorpseBootsSearched = false,
    this.hasKnife = false,
    this.wallCorpseCarefullySearched = false,
    this.hasHalfThinRing = false,
    this.thirdCorpseFaceInspected = false,
    this.thirdCorpseHandsInspected = false,
    this.hasCharcoalMarkedCloth = false,
    this.diseaseSourceClueUnlocked = false,
    this.thirdCorpsePouchSearched = false,
    this.hasPlainIronKey = false,
    this.hasStrangeThinKey = false,
    this.thirdCorpsePlainKeyInspected = false,
    this.thirdCorpseStrangeKeyInspected = false,
    this.strangeKeyMemoryUnlocked = false,
    this.hasCleanBandage = false,
    this.bandageApplied = false,
    this.thirdCorpseOintmentInspected = false,
    this.hasElanorOintment = false,
    this.ointmentClueUnlocked = false,
    this.forceDoorAttempts = 0,
    this.callForHelpAttempts = 0,
    this.narrativeHistory = const [],
  });

  const GameState.initial()
    : empathy = 0,
      ruthlessness = 0,
      awareness = 0,
      conviction = 0,
      influence = 0,
      health = 50,
      lookedAtSelf = false,
      roomSearched = false,
      innerDoubtUnlocked = false,
      doorSuspicionUnlocked = false,
      potionIngested = false,
      thirdBodyRevealed = false,
      hasBobbyPin = false,
      hasKey = false,
      doorOpened = false,
      doorCorpseHandOpened = false,
      doorCorpseBeltSearched = false,
      doorCorpseWireInspected = false,
      doorCorpseBottleInspected = false,
      hasBentWire = false,
      hasDarkWax = false,
      hasSmallCoins = false,
      hasDarkPotion = false,
      darkPotionSpilled = false,
      wallCorpseCoatSearched = false,
      hasCrumpledLoveLetter = false,
      wallCorpseLoveLetterRead = false,
      wallCorpseBootsSearched = false,
      hasKnife = false,
      wallCorpseCarefullySearched = false,
      hasHalfThinRing = false,
      thirdCorpseFaceInspected = false,
      thirdCorpseHandsInspected = false,
      hasCharcoalMarkedCloth = false,
      diseaseSourceClueUnlocked = false,
      thirdCorpsePouchSearched = false,
      hasPlainIronKey = false,
      hasStrangeThinKey = false,
      thirdCorpsePlainKeyInspected = false,
      thirdCorpseStrangeKeyInspected = false,
      strangeKeyMemoryUnlocked = false,
      hasCleanBandage = false,
      bandageApplied = false,
      thirdCorpseOintmentInspected = false,
      hasElanorOintment = false,
      ointmentClueUnlocked = false,
      forceDoorAttempts = 0,
      callForHelpAttempts = 0,
      narrativeHistory = const [];

  final int empathy;
  final int ruthlessness;
  final int awareness;
  final int conviction;
  final int influence;
  final int health;
  final bool lookedAtSelf;
  final bool roomSearched;
  final bool innerDoubtUnlocked;
  final bool doorSuspicionUnlocked;
  final bool potionIngested;
  final bool thirdBodyRevealed;
  final bool hasBobbyPin;
  final bool hasKey;
  final bool doorOpened;
  final bool doorCorpseHandOpened;
  final bool doorCorpseBeltSearched;
  final bool doorCorpseWireInspected;
  final bool doorCorpseBottleInspected;
  final bool hasBentWire;
  final bool hasDarkWax;
  final bool hasSmallCoins;
  final bool hasDarkPotion;
  final bool darkPotionSpilled;
  final bool wallCorpseCoatSearched;
  final bool hasCrumpledLoveLetter;
  final bool wallCorpseLoveLetterRead;
  final bool wallCorpseBootsSearched;
  final bool hasKnife;
  final bool wallCorpseCarefullySearched;
  final bool hasHalfThinRing;
  final bool thirdCorpseFaceInspected;
  final bool thirdCorpseHandsInspected;
  final bool hasCharcoalMarkedCloth;
  final bool diseaseSourceClueUnlocked;
  final bool thirdCorpsePouchSearched;
  final bool hasPlainIronKey;
  final bool hasStrangeThinKey;
  final bool thirdCorpsePlainKeyInspected;
  final bool thirdCorpseStrangeKeyInspected;
  final bool strangeKeyMemoryUnlocked;
  final bool hasCleanBandage;
  final bool bandageApplied;
  final bool thirdCorpseOintmentInspected;
  final bool hasElanorOintment;
  final bool ointmentClueUnlocked;
  final int forceDoorAttempts;
  final int callForHelpAttempts;
  final List<NarrativeHistoryEntry> narrativeHistory;

  GameState applyDelta(GameStateDelta delta) {
    return copyWith(
      empathy: empathy + delta.empathy,
      ruthlessness: ruthlessness + delta.ruthlessness,
      awareness: awareness + delta.awareness,
      conviction: conviction + delta.conviction,
      influence: influence + delta.influence,
      health: (health + delta.health).clamp(0, 100),
    );
  }

  GameState addNarrativeHistoryEntry({
    required String sceneRoute,
    required String choiceLabel,
    required String output,
  }) {
    return copyWith(
      narrativeHistory: [
        ...narrativeHistory,
        NarrativeHistoryEntry(
          sceneRoute: sceneRoute,
          choiceLabel: choiceLabel,
          output: output,
        ),
      ],
    );
  }

  List<NarrativeHistoryEntry> narrativeHistoryForScene(String sceneRoute) {
    return narrativeHistory
        .where((entry) => entry.sceneRoute == sceneRoute && entry.output != '')
        .toList(growable: false);
  }

  Map<String, Object> toJson() {
    return {
      'empathy': empathy,
      'ruthlessness': ruthlessness,
      'awareness': awareness,
      'conviction': conviction,
      'influence': influence,
      'health': health,
      'lookedAtSelf': lookedAtSelf,
      'roomSearched': roomSearched,
      'innerDoubtUnlocked': innerDoubtUnlocked,
      'doorSuspicionUnlocked': doorSuspicionUnlocked,
      'potionIngested': potionIngested,
      'thirdBodyRevealed': thirdBodyRevealed,
      'hasBobbyPin': hasBobbyPin,
      'hasKey': hasKey,
      'doorOpened': doorOpened,
      'doorCorpseHandOpened': doorCorpseHandOpened,
      'doorCorpseBeltSearched': doorCorpseBeltSearched,
      'doorCorpseWireInspected': doorCorpseWireInspected,
      'doorCorpseBottleInspected': doorCorpseBottleInspected,
      'hasBentWire': hasBentWire,
      'hasDarkWax': hasDarkWax,
      'hasSmallCoins': hasSmallCoins,
      'hasDarkPotion': hasDarkPotion,
      'darkPotionSpilled': darkPotionSpilled,
      'wallCorpseCoatSearched': wallCorpseCoatSearched,
      'hasCrumpledLoveLetter': hasCrumpledLoveLetter,
      'wallCorpseLoveLetterRead': wallCorpseLoveLetterRead,
      'wallCorpseBootsSearched': wallCorpseBootsSearched,
      'hasKnife': hasKnife,
      'wallCorpseCarefullySearched': wallCorpseCarefullySearched,
      'hasHalfThinRing': hasHalfThinRing,
      'thirdCorpseFaceInspected': thirdCorpseFaceInspected,
      'thirdCorpseHandsInspected': thirdCorpseHandsInspected,
      'hasCharcoalMarkedCloth': hasCharcoalMarkedCloth,
      'diseaseSourceClueUnlocked': diseaseSourceClueUnlocked,
      'thirdCorpsePouchSearched': thirdCorpsePouchSearched,
      'hasPlainIronKey': hasPlainIronKey,
      'hasStrangeThinKey': hasStrangeThinKey,
      'thirdCorpsePlainKeyInspected': thirdCorpsePlainKeyInspected,
      'thirdCorpseStrangeKeyInspected': thirdCorpseStrangeKeyInspected,
      'strangeKeyMemoryUnlocked': strangeKeyMemoryUnlocked,
      'hasCleanBandage': hasCleanBandage,
      'bandageApplied': bandageApplied,
      'thirdCorpseOintmentInspected': thirdCorpseOintmentInspected,
      'hasElanorOintment': hasElanorOintment,
      'ointmentClueUnlocked': ointmentClueUnlocked,
      'forceDoorAttempts': forceDoorAttempts,
      'callForHelpAttempts': callForHelpAttempts,
      'narrativeHistory': narrativeHistory
          .map((entry) => entry.toJson())
          .toList(growable: false),
    };
  }

  factory GameState.fromJson(Map<String, dynamic> json) {
    int readInt(String key, int fallback) =>
        (json[key] as num?)?.toInt() ?? fallback;
    bool readBool(String key) => json[key] as bool? ?? false;
    List<NarrativeHistoryEntry> readNarrativeHistory() {
      final rawHistory = json['narrativeHistory'];
      if (rawHistory is! List) {
        return const [];
      }

      return rawHistory
          .whereType<Map<String, dynamic>>()
          .map(NarrativeHistoryEntry.fromJson)
          .where((entry) => entry.choiceLabel != '')
          .toList(growable: false);
    }

    return GameState(
      empathy: readInt('empathy', 0),
      ruthlessness: readInt('ruthlessness', 0),
      awareness: readInt('awareness', 0),
      conviction: readInt('conviction', 0),
      influence: readInt('influence', 0),
      health: readInt('health', 50),
      lookedAtSelf: readBool('lookedAtSelf'),
      roomSearched: readBool('roomSearched'),
      innerDoubtUnlocked: readBool('innerDoubtUnlocked'),
      doorSuspicionUnlocked: readBool('doorSuspicionUnlocked'),
      potionIngested: readBool('potionIngested'),
      thirdBodyRevealed: readBool('thirdBodyRevealed'),
      hasBobbyPin: readBool('hasBobbyPin'),
      hasKey: readBool('hasKey'),
      doorOpened: readBool('doorOpened'),
      doorCorpseHandOpened: readBool('doorCorpseHandOpened'),
      doorCorpseBeltSearched: readBool('doorCorpseBeltSearched'),
      doorCorpseWireInspected: readBool('doorCorpseWireInspected'),
      doorCorpseBottleInspected: readBool('doorCorpseBottleInspected'),
      hasBentWire: readBool('hasBentWire'),
      hasDarkWax: readBool('hasDarkWax'),
      hasSmallCoins: readBool('hasSmallCoins'),
      hasDarkPotion: readBool('hasDarkPotion'),
      darkPotionSpilled: readBool('darkPotionSpilled'),
      wallCorpseCoatSearched: readBool('wallCorpseCoatSearched'),
      hasCrumpledLoveLetter: readBool('hasCrumpledLoveLetter'),
      wallCorpseLoveLetterRead: readBool('wallCorpseLoveLetterRead'),
      wallCorpseBootsSearched: readBool('wallCorpseBootsSearched'),
      hasKnife: readBool('hasKnife'),
      wallCorpseCarefullySearched: readBool('wallCorpseCarefullySearched'),
      hasHalfThinRing: readBool('hasHalfThinRing'),
      thirdCorpseFaceInspected: readBool('thirdCorpseFaceInspected'),
      thirdCorpseHandsInspected: readBool('thirdCorpseHandsInspected'),
      hasCharcoalMarkedCloth: readBool('hasCharcoalMarkedCloth'),
      diseaseSourceClueUnlocked: readBool('diseaseSourceClueUnlocked'),
      thirdCorpsePouchSearched: readBool('thirdCorpsePouchSearched'),
      hasPlainIronKey: readBool('hasPlainIronKey'),
      hasStrangeThinKey: readBool('hasStrangeThinKey'),
      thirdCorpsePlainKeyInspected: readBool('thirdCorpsePlainKeyInspected'),
      thirdCorpseStrangeKeyInspected: readBool(
        'thirdCorpseStrangeKeyInspected',
      ),
      strangeKeyMemoryUnlocked: readBool('strangeKeyMemoryUnlocked'),
      hasCleanBandage: readBool('hasCleanBandage'),
      bandageApplied: readBool('bandageApplied'),
      thirdCorpseOintmentInspected: readBool('thirdCorpseOintmentInspected'),
      hasElanorOintment: readBool('hasElanorOintment'),
      ointmentClueUnlocked: readBool('ointmentClueUnlocked'),
      forceDoorAttempts: readInt('forceDoorAttempts', 0),
      callForHelpAttempts: readInt('callForHelpAttempts', 0),
      narrativeHistory: readNarrativeHistory(),
    );
  }

  GameState copyWith({
    int? empathy,
    int? ruthlessness,
    int? awareness,
    int? conviction,
    int? influence,
    int? health,
    bool? lookedAtSelf,
    bool? roomSearched,
    bool? innerDoubtUnlocked,
    bool? doorSuspicionUnlocked,
    bool? potionIngested,
    bool? thirdBodyRevealed,
    bool? hasBobbyPin,
    bool? hasKey,
    bool? doorOpened,
    bool? doorCorpseHandOpened,
    bool? doorCorpseBeltSearched,
    bool? doorCorpseWireInspected,
    bool? doorCorpseBottleInspected,
    bool? hasBentWire,
    bool? hasDarkWax,
    bool? hasSmallCoins,
    bool? hasDarkPotion,
    bool? darkPotionSpilled,
    bool? wallCorpseCoatSearched,
    bool? hasCrumpledLoveLetter,
    bool? wallCorpseLoveLetterRead,
    bool? wallCorpseBootsSearched,
    bool? hasKnife,
    bool? wallCorpseCarefullySearched,
    bool? hasHalfThinRing,
    bool? thirdCorpseFaceInspected,
    bool? thirdCorpseHandsInspected,
    bool? hasCharcoalMarkedCloth,
    bool? diseaseSourceClueUnlocked,
    bool? thirdCorpsePouchSearched,
    bool? hasPlainIronKey,
    bool? hasStrangeThinKey,
    bool? thirdCorpsePlainKeyInspected,
    bool? thirdCorpseStrangeKeyInspected,
    bool? strangeKeyMemoryUnlocked,
    bool? hasCleanBandage,
    bool? bandageApplied,
    bool? thirdCorpseOintmentInspected,
    bool? hasElanorOintment,
    bool? ointmentClueUnlocked,
    int? forceDoorAttempts,
    int? callForHelpAttempts,
    List<NarrativeHistoryEntry>? narrativeHistory,
  }) {
    return GameState(
      empathy: empathy ?? this.empathy,
      ruthlessness: ruthlessness ?? this.ruthlessness,
      awareness: awareness ?? this.awareness,
      conviction: conviction ?? this.conviction,
      influence: influence ?? this.influence,
      health: health ?? this.health,
      lookedAtSelf: lookedAtSelf ?? this.lookedAtSelf,
      roomSearched: roomSearched ?? this.roomSearched,
      innerDoubtUnlocked: innerDoubtUnlocked ?? this.innerDoubtUnlocked,
      doorSuspicionUnlocked:
          doorSuspicionUnlocked ?? this.doorSuspicionUnlocked,
      potionIngested: potionIngested ?? this.potionIngested,
      thirdBodyRevealed: thirdBodyRevealed ?? this.thirdBodyRevealed,
      hasBobbyPin: hasBobbyPin ?? this.hasBobbyPin,
      hasKey: hasKey ?? this.hasKey,
      doorOpened: doorOpened ?? this.doorOpened,
      doorCorpseHandOpened: doorCorpseHandOpened ?? this.doorCorpseHandOpened,
      doorCorpseBeltSearched:
          doorCorpseBeltSearched ?? this.doorCorpseBeltSearched,
      doorCorpseWireInspected:
          doorCorpseWireInspected ?? this.doorCorpseWireInspected,
      doorCorpseBottleInspected:
          doorCorpseBottleInspected ?? this.doorCorpseBottleInspected,
      hasBentWire: hasBentWire ?? this.hasBentWire,
      hasDarkWax: hasDarkWax ?? this.hasDarkWax,
      hasSmallCoins: hasSmallCoins ?? this.hasSmallCoins,
      hasDarkPotion: hasDarkPotion ?? this.hasDarkPotion,
      darkPotionSpilled: darkPotionSpilled ?? this.darkPotionSpilled,
      wallCorpseCoatSearched:
          wallCorpseCoatSearched ?? this.wallCorpseCoatSearched,
      hasCrumpledLoveLetter:
          hasCrumpledLoveLetter ?? this.hasCrumpledLoveLetter,
      wallCorpseLoveLetterRead:
          wallCorpseLoveLetterRead ?? this.wallCorpseLoveLetterRead,
      wallCorpseBootsSearched:
          wallCorpseBootsSearched ?? this.wallCorpseBootsSearched,
      hasKnife: hasKnife ?? this.hasKnife,
      wallCorpseCarefullySearched:
          wallCorpseCarefullySearched ?? this.wallCorpseCarefullySearched,
      hasHalfThinRing: hasHalfThinRing ?? this.hasHalfThinRing,
      thirdCorpseFaceInspected:
          thirdCorpseFaceInspected ?? this.thirdCorpseFaceInspected,
      thirdCorpseHandsInspected:
          thirdCorpseHandsInspected ?? this.thirdCorpseHandsInspected,
      hasCharcoalMarkedCloth:
          hasCharcoalMarkedCloth ?? this.hasCharcoalMarkedCloth,
      diseaseSourceClueUnlocked:
          diseaseSourceClueUnlocked ?? this.diseaseSourceClueUnlocked,
      thirdCorpsePouchSearched:
          thirdCorpsePouchSearched ?? this.thirdCorpsePouchSearched,
      hasPlainIronKey: hasPlainIronKey ?? this.hasPlainIronKey,
      hasStrangeThinKey: hasStrangeThinKey ?? this.hasStrangeThinKey,
      thirdCorpsePlainKeyInspected:
          thirdCorpsePlainKeyInspected ?? this.thirdCorpsePlainKeyInspected,
      thirdCorpseStrangeKeyInspected:
          thirdCorpseStrangeKeyInspected ?? this.thirdCorpseStrangeKeyInspected,
      strangeKeyMemoryUnlocked:
          strangeKeyMemoryUnlocked ?? this.strangeKeyMemoryUnlocked,
      hasCleanBandage: hasCleanBandage ?? this.hasCleanBandage,
      bandageApplied: bandageApplied ?? this.bandageApplied,
      thirdCorpseOintmentInspected:
          thirdCorpseOintmentInspected ?? this.thirdCorpseOintmentInspected,
      hasElanorOintment: hasElanorOintment ?? this.hasElanorOintment,
      ointmentClueUnlocked: ointmentClueUnlocked ?? this.ointmentClueUnlocked,
      forceDoorAttempts: forceDoorAttempts ?? this.forceDoorAttempts,
      callForHelpAttempts: callForHelpAttempts ?? this.callForHelpAttempts,
      narrativeHistory: narrativeHistory ?? this.narrativeHistory,
    );
  }
}
