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
    this.forceDoorAttempts = 0,
    this.callForHelpAttempts = 0,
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
      forceDoorAttempts = 0,
      callForHelpAttempts = 0;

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
  final int forceDoorAttempts;
  final int callForHelpAttempts;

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
    int? forceDoorAttempts,
    int? callForHelpAttempts,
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
      forceDoorAttempts: forceDoorAttempts ?? this.forceDoorAttempts,
      callForHelpAttempts: callForHelpAttempts ?? this.callForHelpAttempts,
    );
  }
}
