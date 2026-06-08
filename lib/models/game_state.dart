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
  });

  const GameState.initial()
    : empathy = 0,
      ruthlessness = 0,
      awareness = 0,
      conviction = 0,
      influence = 0,
      health = 50;

  final int empathy;
  final int ruthlessness;
  final int awareness;
  final int conviction;
  final int influence;
  final int health;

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
  }) {
    return GameState(
      empathy: empathy ?? this.empathy,
      ruthlessness: ruthlessness ?? this.ruthlessness,
      awareness: awareness ?? this.awareness,
      conviction: conviction ?? this.conviction,
      influence: influence ?? this.influence,
      health: health ?? this.health,
    );
  }
}
