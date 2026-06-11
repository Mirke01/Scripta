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
    this.leftWallCorpseKnife = false,
    this.wallCorpseCarefullySearched = false,
    this.hasHalfThinRing = false,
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
      leftWallCorpseKnife = false,
      wallCorpseCarefullySearched = false,
      hasHalfThinRing = false,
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
  final bool leftWallCorpseKnife;
  final bool wallCorpseCarefullySearched;
  final bool hasHalfThinRing;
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
      'leftWallCorpseKnife': leftWallCorpseKnife,
      'wallCorpseCarefullySearched': wallCorpseCarefullySearched,
      'hasHalfThinRing': hasHalfThinRing,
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
      leftWallCorpseKnife: readBool('leftWallCorpseKnife'),
      wallCorpseCarefullySearched: readBool('wallCorpseCarefullySearched'),
      hasHalfThinRing: readBool('hasHalfThinRing'),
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
    bool? leftWallCorpseKnife,
    bool? wallCorpseCarefullySearched,
    bool? hasHalfThinRing,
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
      leftWallCorpseKnife: leftWallCorpseKnife ?? this.leftWallCorpseKnife,
      wallCorpseCarefullySearched:
          wallCorpseCarefullySearched ?? this.wallCorpseCarefullySearched,
      hasHalfThinRing: hasHalfThinRing ?? this.hasHalfThinRing,
      forceDoorAttempts: forceDoorAttempts ?? this.forceDoorAttempts,
      callForHelpAttempts: callForHelpAttempts ?? this.callForHelpAttempts,
      narrativeHistory: narrativeHistory ?? this.narrativeHistory,
    );
  }
}
