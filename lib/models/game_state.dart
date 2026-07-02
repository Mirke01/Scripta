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
  static const healthEverLostFlag = 'health_ever_lost';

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
    this.doorOpenedByForce = false,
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
    this.hasThreeKnotThread = false,
    this.knowsEleanorName = false,
    this.sceneFiveSaidDontKnow = false,
    this.sceneFiveSaidWokeBelow = false,
    this.sceneFiveAskedChildAction = false,
    this.sceneFiveOrderedDropKnife = false,
    this.sceneFiveObservedSituation = false,
    this.sceneFiveAskedWhatHappened = false,
    this.sceneFiveChildHandInspected = false,
    this.sceneFiveOintmentProved = false,
    this.sceneFiveUncertainDiseaseClaim = false,
    this.sceneFiveHealerMessageShown = false,
    this.sceneFiveAskedLine = false,
    this.sceneFiveAskedLineContents = false,
    this.sceneFiveMentionedEleanor = false,
    this.sceneFiveThreadShown = false,
    this.sceneFiveKnifeDrawn = false,
    this.sceneFiveKnifeDrawnOnce = false,
    this.sceneFiveKnifeLowered = false,
    this.sceneFiveGuardThreatened = false,
    this.sceneFiveGuardDisarmed = false,
    this.sceneFiveGuardSpared = false,
    this.sceneFiveGuardKilled = false,
    this.sceneFiveGuardWeaponTaken = false,
    this.sceneFivePotionGivenToChild = false,
    this.sceneFivePotionHelpedChild = false,
    this.sceneFiveChildDead = false,
    this.sceneFiveHelpedGuard = false,
    this.sceneFiveTookChildAndRan = false,
    this.sceneFivePeacefulResolution = false,
    this.sceneFiveGuardDoubtCreated = false,
    this.sceneFiveFailedToCalm = false,
    this.sceneFiveGuardManipulated = false,
    this.sceneFiveGuardBribed = false,
    this.sceneFiveAskedNearbyPlaces = false,
    this.sceneFiveAloneWithUna = false,
    this.sceneFiveChildTravelsWithPlayer = false,
    this.sceneFiveChildLeftBehind = false,
    this.sceneFivePlayerLeftAlone = false,
    this.hasGuardToken = false,
    this.oldMillRouteKnown = false,
    this.dryCreekRouteKnown = false,
    this.ravnicaRouteKnown = false,
    this.mpTravelDestinationChosen = false,
    this.sceneSixReassuredUna = false,
    this.sceneSixHeardDeadClaim = false,
    this.sceneSixAskedMaraIdentity = false,
    this.sceneSixAskedFearMemory = false,
    this.sceneSixAskedAboutEleanor = false,
    this.sceneSixBitterWaterStarted = false,
    this.sceneSixShowedThread = false,
    this.sceneSixAskedAboutSelf = false,
    this.sceneSixAskedWhySaved = false,
    this.sceneSixAskedSickness = false,
    this.sceneSixAddressedMissingUna = false,
    this.sceneSixEnteredMill = false,
    this.sceneSixInsideMill = false,
    this.sceneSixMillRatKilled = false,
    this.sceneSixAskedSoundBelow = false,
    this.sceneSixAskedForestWarning = false,
    this.sceneSixFeverbarkTaken = false,
    this.sceneSixSilverYarrowTaken = false,
    this.sceneSixCleanClothBoiled = false,
    this.sceneSixRemedyPrepared = false,
    this.sceneSixUnaLeftAtMill = false,
    this.sceneSixForestPathFound = false,
    this.sceneSixBearEncountered = false,
    this.sceneSixBearResolved = false,
    this.sceneSixCaveMouthFound = false,
    this.sceneSixEnteredCave = false,
    this.sceneSixCaveCacheOpened = false,
    this.sceneSixLeftForValley = false,
    this.hasRustySword = false,
    this.hasOldArmor = false,
    this.hasStrangeCoin = false,
    this.hasMarkedCloth = false,
    this.sceneSevenDefendedTavernkeeper = false,
    this.sceneSevenStayedNeutral = false,
    this.sceneSevenJoinedBullies = false,
    this.sceneSevenMetJana = false,
    this.sceneSevenAcceptedChildQuest = false,
    this.sceneSevenRefusedChildQuest = false,
    this.sceneSevenFoundChildClue = false,
    this.sceneSevenConfrontedBullies = false,
    this.sceneSevenBetrayedBullies = false,
    this.sceneSevenChildRescued = false,
    this.sceneSevenChildAbandoned = false,
    this.sceneSevenRefusedReward = false,
    this.sceneSevenTookReward = false,
    this.sceneSevenDemandedSexualPayment = false,
    this.fragmentedMemoryUnlocked = false,
    this.forceDoorAttempts = 0,
    this.callForHelpAttempts = 0,
    this.storyFlags = const {},
    this.inventoryFlags = const {},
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
      doorOpenedByForce = false,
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
      hasThreeKnotThread = false,
      knowsEleanorName = false,
      sceneFiveSaidDontKnow = false,
      sceneFiveSaidWokeBelow = false,
      sceneFiveAskedChildAction = false,
      sceneFiveOrderedDropKnife = false,
      sceneFiveObservedSituation = false,
      sceneFiveAskedWhatHappened = false,
      sceneFiveChildHandInspected = false,
      sceneFiveOintmentProved = false,
      sceneFiveUncertainDiseaseClaim = false,
      sceneFiveHealerMessageShown = false,
      sceneFiveAskedLine = false,
      sceneFiveAskedLineContents = false,
      sceneFiveMentionedEleanor = false,
      sceneFiveThreadShown = false,
      sceneFiveKnifeDrawn = false,
      sceneFiveKnifeDrawnOnce = false,
      sceneFiveKnifeLowered = false,
      sceneFiveGuardThreatened = false,
      sceneFiveGuardDisarmed = false,
      sceneFiveGuardSpared = false,
      sceneFiveGuardKilled = false,
      sceneFiveGuardWeaponTaken = false,
      sceneFivePotionGivenToChild = false,
      sceneFivePotionHelpedChild = false,
      sceneFiveChildDead = false,
      sceneFiveHelpedGuard = false,
      sceneFiveTookChildAndRan = false,
      sceneFivePeacefulResolution = false,
      sceneFiveGuardDoubtCreated = false,
      sceneFiveFailedToCalm = false,
      sceneFiveGuardManipulated = false,
      sceneFiveGuardBribed = false,
      sceneFiveAskedNearbyPlaces = false,
      sceneFiveAloneWithUna = false,
      sceneFiveChildTravelsWithPlayer = false,
      sceneFiveChildLeftBehind = false,
      sceneFivePlayerLeftAlone = false,
      hasGuardToken = false,
      oldMillRouteKnown = false,
      dryCreekRouteKnown = false,
      ravnicaRouteKnown = false,
      mpTravelDestinationChosen = false,
      sceneSixReassuredUna = false,
      sceneSixHeardDeadClaim = false,
      sceneSixAskedMaraIdentity = false,
      sceneSixAskedFearMemory = false,
      sceneSixAskedAboutEleanor = false,
      sceneSixBitterWaterStarted = false,
      sceneSixShowedThread = false,
      sceneSixAskedAboutSelf = false,
      sceneSixAskedWhySaved = false,
      sceneSixAskedSickness = false,
      sceneSixAddressedMissingUna = false,
      sceneSixEnteredMill = false,
      sceneSixInsideMill = false,
      sceneSixMillRatKilled = false,
      sceneSixAskedSoundBelow = false,
      sceneSixAskedForestWarning = false,
      sceneSixFeverbarkTaken = false,
      sceneSixSilverYarrowTaken = false,
      sceneSixCleanClothBoiled = false,
      sceneSixRemedyPrepared = false,
      sceneSixUnaLeftAtMill = false,
      sceneSixForestPathFound = false,
      sceneSixBearEncountered = false,
      sceneSixBearResolved = false,
      sceneSixCaveMouthFound = false,
      sceneSixEnteredCave = false,
      sceneSixCaveCacheOpened = false,
      sceneSixLeftForValley = false,
      hasRustySword = false,
      hasOldArmor = false,
      hasStrangeCoin = false,
      hasMarkedCloth = false,
      sceneSevenDefendedTavernkeeper = false,
      sceneSevenStayedNeutral = false,
      sceneSevenJoinedBullies = false,
      sceneSevenMetJana = false,
      sceneSevenAcceptedChildQuest = false,
      sceneSevenRefusedChildQuest = false,
      sceneSevenFoundChildClue = false,
      sceneSevenConfrontedBullies = false,
      sceneSevenBetrayedBullies = false,
      sceneSevenChildRescued = false,
      sceneSevenChildAbandoned = false,
      sceneSevenRefusedReward = false,
      sceneSevenTookReward = false,
      sceneSevenDemandedSexualPayment = false,
      fragmentedMemoryUnlocked = false,
      forceDoorAttempts = 0,
      callForHelpAttempts = 0,
      storyFlags = const {},
      inventoryFlags = const {},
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
  final bool doorOpenedByForce;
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
  final bool hasThreeKnotThread;
  final bool knowsEleanorName;
  final bool sceneFiveSaidDontKnow;
  final bool sceneFiveSaidWokeBelow;
  final bool sceneFiveAskedChildAction;
  final bool sceneFiveOrderedDropKnife;
  final bool sceneFiveObservedSituation;
  final bool sceneFiveAskedWhatHappened;
  final bool sceneFiveChildHandInspected;
  final bool sceneFiveOintmentProved;
  final bool sceneFiveUncertainDiseaseClaim;
  final bool sceneFiveHealerMessageShown;
  final bool sceneFiveAskedLine;
  final bool sceneFiveAskedLineContents;
  final bool sceneFiveMentionedEleanor;
  final bool sceneFiveThreadShown;
  final bool sceneFiveKnifeDrawn;
  final bool sceneFiveKnifeDrawnOnce;
  final bool sceneFiveKnifeLowered;
  final bool sceneFiveGuardThreatened;
  final bool sceneFiveGuardDisarmed;
  final bool sceneFiveGuardSpared;
  final bool sceneFiveGuardKilled;
  final bool sceneFiveGuardWeaponTaken;
  final bool sceneFivePotionGivenToChild;
  final bool sceneFivePotionHelpedChild;
  final bool sceneFiveChildDead;
  final bool sceneFiveHelpedGuard;
  final bool sceneFiveTookChildAndRan;
  final bool sceneFivePeacefulResolution;
  final bool sceneFiveGuardDoubtCreated;
  final bool sceneFiveFailedToCalm;
  final bool sceneFiveGuardManipulated;
  final bool sceneFiveGuardBribed;
  final bool sceneFiveAskedNearbyPlaces;
  final bool sceneFiveAloneWithUna;
  final bool sceneFiveChildTravelsWithPlayer;
  final bool sceneFiveChildLeftBehind;
  final bool sceneFivePlayerLeftAlone;
  final bool hasGuardToken;
  final bool oldMillRouteKnown;
  final bool dryCreekRouteKnown;
  final bool ravnicaRouteKnown;
  final bool mpTravelDestinationChosen;
  final bool sceneSixReassuredUna;
  final bool sceneSixHeardDeadClaim;
  final bool sceneSixAskedMaraIdentity;
  final bool sceneSixAskedFearMemory;
  final bool sceneSixAskedAboutEleanor;
  final bool sceneSixBitterWaterStarted;
  final bool sceneSixShowedThread;
  final bool sceneSixAskedAboutSelf;
  final bool sceneSixAskedWhySaved;
  final bool sceneSixAskedSickness;
  final bool sceneSixAddressedMissingUna;
  final bool sceneSixEnteredMill;
  final bool sceneSixInsideMill;
  final bool sceneSixMillRatKilled;
  final bool sceneSixAskedSoundBelow;
  final bool sceneSixAskedForestWarning;
  final bool sceneSixFeverbarkTaken;
  final bool sceneSixSilverYarrowTaken;
  final bool sceneSixCleanClothBoiled;
  final bool sceneSixRemedyPrepared;
  final bool sceneSixUnaLeftAtMill;
  final bool sceneSixForestPathFound;
  final bool sceneSixBearEncountered;
  final bool sceneSixBearResolved;
  final bool sceneSixCaveMouthFound;
  final bool sceneSixEnteredCave;
  final bool sceneSixCaveCacheOpened;
  final bool sceneSixLeftForValley;
  final bool hasRustySword;
  final bool hasOldArmor;
  final bool hasStrangeCoin;
  final bool hasMarkedCloth;
  final bool sceneSevenDefendedTavernkeeper;
  final bool sceneSevenStayedNeutral;
  final bool sceneSevenJoinedBullies;
  final bool sceneSevenMetJana;
  final bool sceneSevenAcceptedChildQuest;
  final bool sceneSevenRefusedChildQuest;
  final bool sceneSevenFoundChildClue;
  final bool sceneSevenConfrontedBullies;
  final bool sceneSevenBetrayedBullies;
  final bool sceneSevenChildRescued;
  final bool sceneSevenChildAbandoned;
  final bool sceneSevenRefusedReward;
  final bool sceneSevenTookReward;
  final bool sceneSevenDemandedSexualPayment;
  final bool fragmentedMemoryUnlocked;
  final int forceDoorAttempts;
  final int callForHelpAttempts;
  final Set<String> storyFlags;
  final Set<String> inventoryFlags;
  final List<NarrativeHistoryEntry> narrativeHistory;

  bool hasStoryFlag(String flag) => storyFlags.contains(flag);

  bool hasInventoryFlag(String flag) => inventoryFlags.contains(flag);

  GameState withStoryFlags(Iterable<String> flags) {
    return copyWith(storyFlags: {...storyFlags, ...flags});
  }

  GameState withoutStoryFlags(Iterable<String> flags) {
    return copyWith(storyFlags: {...storyFlags}..removeAll(flags));
  }

  GameState withInventoryFlags(Iterable<String> flags) {
    return copyWith(inventoryFlags: {...inventoryFlags, ...flags});
  }

  GameState withoutInventoryFlags(Iterable<String> flags) {
    return copyWith(inventoryFlags: {...inventoryFlags}..removeAll(flags));
  }

  GameState applyDelta(GameStateDelta delta) {
    final nextState = copyWith(
      empathy: empathy + delta.empathy,
      ruthlessness: ruthlessness + delta.ruthlessness,
      awareness: awareness + delta.awareness,
      conviction: conviction + delta.conviction,
      influence: influence + delta.influence,
      health: (health + delta.health).clamp(0, 100),
    );
    return delta.health < 0
        ? nextState.withStoryFlags(const [healthEverLostFlag])
        : nextState;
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
      'doorOpenedByForce': doorOpenedByForce,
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
      'hasThreeKnotThread': hasThreeKnotThread,
      'knowsEleanorName': knowsEleanorName,
      'sceneFiveSaidDontKnow': sceneFiveSaidDontKnow,
      'sceneFiveSaidWokeBelow': sceneFiveSaidWokeBelow,
      'sceneFiveAskedChildAction': sceneFiveAskedChildAction,
      'sceneFiveOrderedDropKnife': sceneFiveOrderedDropKnife,
      'sceneFiveObservedSituation': sceneFiveObservedSituation,
      'sceneFiveAskedWhatHappened': sceneFiveAskedWhatHappened,
      'sceneFiveChildHandInspected': sceneFiveChildHandInspected,
      'sceneFiveOintmentProved': sceneFiveOintmentProved,
      'sceneFiveUncertainDiseaseClaim': sceneFiveUncertainDiseaseClaim,
      'sceneFiveHealerMessageShown': sceneFiveHealerMessageShown,
      'sceneFiveAskedLine': sceneFiveAskedLine,
      'sceneFiveAskedLineContents': sceneFiveAskedLineContents,
      'sceneFiveMentionedEleanor': sceneFiveMentionedEleanor,
      'sceneFiveThreadShown': sceneFiveThreadShown,
      'sceneFiveKnifeDrawn': sceneFiveKnifeDrawn,
      'sceneFiveKnifeDrawnOnce': sceneFiveKnifeDrawnOnce,
      'sceneFiveKnifeLowered': sceneFiveKnifeLowered,
      'sceneFiveGuardThreatened': sceneFiveGuardThreatened,
      'sceneFiveGuardDisarmed': sceneFiveGuardDisarmed,
      'sceneFiveGuardSpared': sceneFiveGuardSpared,
      'sceneFiveGuardKilled': sceneFiveGuardKilled,
      'sceneFiveGuardWeaponTaken': sceneFiveGuardWeaponTaken,
      'sceneFivePotionGivenToChild': sceneFivePotionGivenToChild,
      'sceneFivePotionHelpedChild': sceneFivePotionHelpedChild,
      'sceneFiveChildDead': sceneFiveChildDead,
      'sceneFiveHelpedGuard': sceneFiveHelpedGuard,
      'sceneFiveTookChildAndRan': sceneFiveTookChildAndRan,
      'sceneFivePeacefulResolution': sceneFivePeacefulResolution,
      'sceneFiveGuardDoubtCreated': sceneFiveGuardDoubtCreated,
      'sceneFiveFailedToCalm': sceneFiveFailedToCalm,
      'sceneFiveGuardManipulated': sceneFiveGuardManipulated,
      'sceneFiveGuardBribed': sceneFiveGuardBribed,
      'sceneFiveAskedNearbyPlaces': sceneFiveAskedNearbyPlaces,
      'sceneFiveAloneWithUna': sceneFiveAloneWithUna,
      'sceneFiveChildTravelsWithPlayer': sceneFiveChildTravelsWithPlayer,
      'sceneFiveChildLeftBehind': sceneFiveChildLeftBehind,
      'sceneFivePlayerLeftAlone': sceneFivePlayerLeftAlone,
      'hasGuardToken': hasGuardToken,
      'oldMillRouteKnown': oldMillRouteKnown,
      'dryCreekRouteKnown': dryCreekRouteKnown,
      'ravnicaRouteKnown': ravnicaRouteKnown,
      'mpTravelDestinationChosen': mpTravelDestinationChosen,
      'sceneSixReassuredUna': sceneSixReassuredUna,
      'sceneSixHeardDeadClaim': sceneSixHeardDeadClaim,
      'sceneSixAskedMaraIdentity': sceneSixAskedMaraIdentity,
      'sceneSixAskedFearMemory': sceneSixAskedFearMemory,
      'sceneSixAskedAboutEleanor': sceneSixAskedAboutEleanor,
      'sceneSixBitterWaterStarted': sceneSixBitterWaterStarted,
      'sceneSixShowedThread': sceneSixShowedThread,
      'sceneSixAskedAboutSelf': sceneSixAskedAboutSelf,
      'sceneSixAskedWhySaved': sceneSixAskedWhySaved,
      'sceneSixAskedSickness': sceneSixAskedSickness,
      'sceneSixAddressedMissingUna': sceneSixAddressedMissingUna,
      'sceneSixEnteredMill': sceneSixEnteredMill,
      'sceneSixInsideMill': sceneSixInsideMill,
      'sceneSixMillRatKilled': sceneSixMillRatKilled,
      'sceneSixAskedSoundBelow': sceneSixAskedSoundBelow,
      'sceneSixAskedForestWarning': sceneSixAskedForestWarning,
      'sceneSixFeverbarkTaken': sceneSixFeverbarkTaken,
      'sceneSixSilverYarrowTaken': sceneSixSilverYarrowTaken,
      'sceneSixCleanClothBoiled': sceneSixCleanClothBoiled,
      'sceneSixRemedyPrepared': sceneSixRemedyPrepared,
      'sceneSixUnaLeftAtMill': sceneSixUnaLeftAtMill,
      'sceneSixForestPathFound': sceneSixForestPathFound,
      'sceneSixBearEncountered': sceneSixBearEncountered,
      'sceneSixBearResolved': sceneSixBearResolved,
      'sceneSixCaveMouthFound': sceneSixCaveMouthFound,
      'sceneSixEnteredCave': sceneSixEnteredCave,
      'sceneSixCaveCacheOpened': sceneSixCaveCacheOpened,
      'sceneSixLeftForValley': sceneSixLeftForValley,
      'hasRustySword': hasRustySword,
      'hasOldArmor': hasOldArmor,
      'hasStrangeCoin': hasStrangeCoin,
      'hasMarkedCloth': hasMarkedCloth,
      'sceneSevenDefendedTavernkeeper': sceneSevenDefendedTavernkeeper,
      'sceneSevenStayedNeutral': sceneSevenStayedNeutral,
      'sceneSevenJoinedBullies': sceneSevenJoinedBullies,
      'sceneSevenMetJana': sceneSevenMetJana,
      'sceneSevenAcceptedChildQuest': sceneSevenAcceptedChildQuest,
      'sceneSevenRefusedChildQuest': sceneSevenRefusedChildQuest,
      'sceneSevenFoundChildClue': sceneSevenFoundChildClue,
      'sceneSevenConfrontedBullies': sceneSevenConfrontedBullies,
      'sceneSevenBetrayedBullies': sceneSevenBetrayedBullies,
      'sceneSevenChildRescued': sceneSevenChildRescued,
      'sceneSevenChildAbandoned': sceneSevenChildAbandoned,
      'sceneSevenRefusedReward': sceneSevenRefusedReward,
      'sceneSevenTookReward': sceneSevenTookReward,
      'sceneSevenDemandedSexualPayment': sceneSevenDemandedSexualPayment,
      'fragmentedMemoryUnlocked': fragmentedMemoryUnlocked,
      'forceDoorAttempts': forceDoorAttempts,
      'callForHelpAttempts': callForHelpAttempts,
      'storyFlags': storyFlags.toList(growable: false),
      'inventoryFlags': inventoryFlags.toList(growable: false),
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

    Set<String> readStringSet(String key) {
      final value = json[key];
      return value is List ? value.whereType<String>().toSet() : <String>{};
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
      doorOpenedByForce: readBool('doorOpenedByForce'),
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
      hasThreeKnotThread: readBool('hasThreeKnotThread'),
      knowsEleanorName: readBool('knowsEleanorName'),
      sceneFiveSaidDontKnow: readBool('sceneFiveSaidDontKnow'),
      sceneFiveSaidWokeBelow: readBool('sceneFiveSaidWokeBelow'),
      sceneFiveAskedChildAction: readBool('sceneFiveAskedChildAction'),
      sceneFiveOrderedDropKnife: readBool('sceneFiveOrderedDropKnife'),
      sceneFiveObservedSituation: readBool('sceneFiveObservedSituation'),
      sceneFiveAskedWhatHappened: readBool('sceneFiveAskedWhatHappened'),
      sceneFiveChildHandInspected: readBool('sceneFiveChildHandInspected'),
      sceneFiveOintmentProved: readBool('sceneFiveOintmentProved'),
      sceneFiveUncertainDiseaseClaim: readBool(
        'sceneFiveUncertainDiseaseClaim',
      ),
      sceneFiveHealerMessageShown: readBool('sceneFiveHealerMessageShown'),
      sceneFiveAskedLine: readBool('sceneFiveAskedLine'),
      sceneFiveAskedLineContents: readBool('sceneFiveAskedLineContents'),
      sceneFiveMentionedEleanor: readBool('sceneFiveMentionedEleanor'),
      sceneFiveThreadShown: readBool('sceneFiveThreadShown'),
      sceneFiveKnifeDrawn: readBool('sceneFiveKnifeDrawn'),
      sceneFiveKnifeDrawnOnce: readBool('sceneFiveKnifeDrawnOnce'),
      sceneFiveKnifeLowered: readBool('sceneFiveKnifeLowered'),
      sceneFiveGuardThreatened: readBool('sceneFiveGuardThreatened'),
      sceneFiveGuardDisarmed: readBool('sceneFiveGuardDisarmed'),
      sceneFiveGuardSpared: readBool('sceneFiveGuardSpared'),
      sceneFiveGuardKilled: readBool('sceneFiveGuardKilled'),
      sceneFiveGuardWeaponTaken: readBool('sceneFiveGuardWeaponTaken'),
      sceneFivePotionGivenToChild: readBool('sceneFivePotionGivenToChild'),
      sceneFivePotionHelpedChild: readBool('sceneFivePotionHelpedChild'),
      sceneFiveChildDead: readBool('sceneFiveChildDead'),
      sceneFiveHelpedGuard: readBool('sceneFiveHelpedGuard'),
      sceneFiveTookChildAndRan: readBool('sceneFiveTookChildAndRan'),
      sceneFivePeacefulResolution: readBool('sceneFivePeacefulResolution'),
      sceneFiveGuardDoubtCreated: readBool('sceneFiveGuardDoubtCreated'),
      sceneFiveFailedToCalm: readBool('sceneFiveFailedToCalm'),
      sceneFiveGuardManipulated: readBool('sceneFiveGuardManipulated'),
      sceneFiveGuardBribed: readBool('sceneFiveGuardBribed'),
      sceneFiveAskedNearbyPlaces: readBool('sceneFiveAskedNearbyPlaces'),
      sceneFiveAloneWithUna: readBool('sceneFiveAloneWithUna'),
      sceneFiveChildTravelsWithPlayer: readBool(
        'sceneFiveChildTravelsWithPlayer',
      ),
      sceneFiveChildLeftBehind: readBool('sceneFiveChildLeftBehind'),
      sceneFivePlayerLeftAlone: readBool('sceneFivePlayerLeftAlone'),
      hasGuardToken: readBool('hasGuardToken'),
      oldMillRouteKnown: readBool('oldMillRouteKnown'),
      dryCreekRouteKnown: readBool('dryCreekRouteKnown'),
      ravnicaRouteKnown: readBool('ravnicaRouteKnown'),
      mpTravelDestinationChosen: readBool('mpTravelDestinationChosen'),
      sceneSixReassuredUna: readBool('sceneSixReassuredUna'),
      sceneSixHeardDeadClaim: readBool('sceneSixHeardDeadClaim'),
      sceneSixAskedMaraIdentity: readBool('sceneSixAskedMaraIdentity'),
      sceneSixAskedFearMemory: readBool('sceneSixAskedFearMemory'),
      sceneSixAskedAboutEleanor: readBool('sceneSixAskedAboutEleanor'),
      sceneSixBitterWaterStarted: readBool('sceneSixBitterWaterStarted'),
      sceneSixShowedThread: readBool('sceneSixShowedThread'),
      sceneSixAskedAboutSelf: readBool('sceneSixAskedAboutSelf'),
      sceneSixAskedWhySaved: readBool('sceneSixAskedWhySaved'),
      sceneSixAskedSickness: readBool('sceneSixAskedSickness'),
      sceneSixAddressedMissingUna: readBool('sceneSixAddressedMissingUna'),
      sceneSixEnteredMill: readBool('sceneSixEnteredMill'),
      sceneSixInsideMill: readBool('sceneSixInsideMill'),
      sceneSixMillRatKilled: readBool('sceneSixMillRatKilled'),
      sceneSixAskedSoundBelow: readBool('sceneSixAskedSoundBelow'),
      sceneSixAskedForestWarning: readBool('sceneSixAskedForestWarning'),
      sceneSixFeverbarkTaken: readBool('sceneSixFeverbarkTaken'),
      sceneSixSilverYarrowTaken: readBool('sceneSixSilverYarrowTaken'),
      sceneSixCleanClothBoiled: readBool('sceneSixCleanClothBoiled'),
      sceneSixRemedyPrepared: readBool('sceneSixRemedyPrepared'),
      sceneSixUnaLeftAtMill: readBool('sceneSixUnaLeftAtMill'),
      sceneSixForestPathFound: readBool('sceneSixForestPathFound'),
      sceneSixBearEncountered: readBool('sceneSixBearEncountered'),
      sceneSixBearResolved: readBool('sceneSixBearResolved'),
      sceneSixCaveMouthFound: readBool('sceneSixCaveMouthFound'),
      sceneSixEnteredCave: readBool('sceneSixEnteredCave'),
      sceneSixCaveCacheOpened: readBool('sceneSixCaveCacheOpened'),
      sceneSixLeftForValley: readBool('sceneSixLeftForValley'),
      hasRustySword: readBool('hasRustySword'),
      hasOldArmor: readBool('hasOldArmor'),
      hasStrangeCoin: readBool('hasStrangeCoin'),
      hasMarkedCloth: readBool('hasMarkedCloth'),
      sceneSevenDefendedTavernkeeper: readBool(
        'sceneSevenDefendedTavernkeeper',
      ),
      sceneSevenStayedNeutral: readBool('sceneSevenStayedNeutral'),
      sceneSevenJoinedBullies: readBool('sceneSevenJoinedBullies'),
      sceneSevenMetJana: readBool('sceneSevenMetJana'),
      sceneSevenAcceptedChildQuest: readBool('sceneSevenAcceptedChildQuest'),
      sceneSevenRefusedChildQuest: readBool('sceneSevenRefusedChildQuest'),
      sceneSevenFoundChildClue: readBool('sceneSevenFoundChildClue'),
      sceneSevenConfrontedBullies: readBool('sceneSevenConfrontedBullies'),
      sceneSevenBetrayedBullies: readBool('sceneSevenBetrayedBullies'),
      sceneSevenChildRescued: readBool('sceneSevenChildRescued'),
      sceneSevenChildAbandoned: readBool('sceneSevenChildAbandoned'),
      sceneSevenRefusedReward: readBool('sceneSevenRefusedReward'),
      sceneSevenTookReward: readBool('sceneSevenTookReward'),
      sceneSevenDemandedSexualPayment: readBool(
        'sceneSevenDemandedSexualPayment',
      ),
      fragmentedMemoryUnlocked: readBool('fragmentedMemoryUnlocked'),
      forceDoorAttempts: readInt('forceDoorAttempts', 0),
      callForHelpAttempts: readInt('callForHelpAttempts', 0),
      storyFlags: readStringSet('storyFlags'),
      inventoryFlags: readStringSet('inventoryFlags'),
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
    bool? doorOpenedByForce,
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
    bool? hasThreeKnotThread,
    bool? knowsEleanorName,
    bool? sceneFiveSaidDontKnow,
    bool? sceneFiveSaidWokeBelow,
    bool? sceneFiveAskedChildAction,
    bool? sceneFiveOrderedDropKnife,
    bool? sceneFiveObservedSituation,
    bool? sceneFiveAskedWhatHappened,
    bool? sceneFiveChildHandInspected,
    bool? sceneFiveOintmentProved,
    bool? sceneFiveUncertainDiseaseClaim,
    bool? sceneFiveHealerMessageShown,
    bool? sceneFiveAskedLine,
    bool? sceneFiveAskedLineContents,
    bool? sceneFiveMentionedEleanor,
    bool? sceneFiveThreadShown,
    bool? sceneFiveKnifeDrawn,
    bool? sceneFiveKnifeDrawnOnce,
    bool? sceneFiveKnifeLowered,
    bool? sceneFiveGuardThreatened,
    bool? sceneFiveGuardDisarmed,
    bool? sceneFiveGuardSpared,
    bool? sceneFiveGuardKilled,
    bool? sceneFiveGuardWeaponTaken,
    bool? sceneFivePotionGivenToChild,
    bool? sceneFivePotionHelpedChild,
    bool? sceneFiveChildDead,
    bool? sceneFiveHelpedGuard,
    bool? sceneFiveTookChildAndRan,
    bool? sceneFivePeacefulResolution,
    bool? sceneFiveGuardDoubtCreated,
    bool? sceneFiveFailedToCalm,
    bool? sceneFiveGuardManipulated,
    bool? sceneFiveGuardBribed,
    bool? sceneFiveAskedNearbyPlaces,
    bool? sceneFiveAloneWithUna,
    bool? sceneFiveChildTravelsWithPlayer,
    bool? sceneFiveChildLeftBehind,
    bool? sceneFivePlayerLeftAlone,
    bool? hasGuardToken,
    bool? oldMillRouteKnown,
    bool? dryCreekRouteKnown,
    bool? ravnicaRouteKnown,
    bool? mpTravelDestinationChosen,
    bool? sceneSixReassuredUna,
    bool? sceneSixHeardDeadClaim,
    bool? sceneSixAskedMaraIdentity,
    bool? sceneSixAskedFearMemory,
    bool? sceneSixAskedAboutEleanor,
    bool? sceneSixBitterWaterStarted,
    bool? sceneSixShowedThread,
    bool? sceneSixAskedAboutSelf,
    bool? sceneSixAskedWhySaved,
    bool? sceneSixAskedSickness,
    bool? sceneSixAddressedMissingUna,
    bool? sceneSixEnteredMill,
    bool? sceneSixInsideMill,
    bool? sceneSixMillRatKilled,
    bool? sceneSixAskedSoundBelow,
    bool? sceneSixAskedForestWarning,
    bool? sceneSixFeverbarkTaken,
    bool? sceneSixSilverYarrowTaken,
    bool? sceneSixCleanClothBoiled,
    bool? sceneSixRemedyPrepared,
    bool? sceneSixUnaLeftAtMill,
    bool? sceneSixForestPathFound,
    bool? sceneSixBearEncountered,
    bool? sceneSixBearResolved,
    bool? sceneSixCaveMouthFound,
    bool? sceneSixEnteredCave,
    bool? sceneSixCaveCacheOpened,
    bool? sceneSixLeftForValley,
    bool? hasRustySword,
    bool? hasOldArmor,
    bool? hasStrangeCoin,
    bool? hasMarkedCloth,
    bool? sceneSevenDefendedTavernkeeper,
    bool? sceneSevenStayedNeutral,
    bool? sceneSevenJoinedBullies,
    bool? sceneSevenMetJana,
    bool? sceneSevenAcceptedChildQuest,
    bool? sceneSevenRefusedChildQuest,
    bool? sceneSevenFoundChildClue,
    bool? sceneSevenConfrontedBullies,
    bool? sceneSevenBetrayedBullies,
    bool? sceneSevenChildRescued,
    bool? sceneSevenChildAbandoned,
    bool? sceneSevenRefusedReward,
    bool? sceneSevenTookReward,
    bool? sceneSevenDemandedSexualPayment,
    bool? fragmentedMemoryUnlocked,
    int? forceDoorAttempts,
    int? callForHelpAttempts,
    Set<String>? storyFlags,
    Set<String>? inventoryFlags,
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
      doorOpenedByForce: doorOpenedByForce ?? this.doorOpenedByForce,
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
      hasThreeKnotThread: hasThreeKnotThread ?? this.hasThreeKnotThread,
      knowsEleanorName: knowsEleanorName ?? this.knowsEleanorName,
      sceneFiveSaidDontKnow:
          sceneFiveSaidDontKnow ?? this.sceneFiveSaidDontKnow,
      sceneFiveSaidWokeBelow:
          sceneFiveSaidWokeBelow ?? this.sceneFiveSaidWokeBelow,
      sceneFiveAskedChildAction:
          sceneFiveAskedChildAction ?? this.sceneFiveAskedChildAction,
      sceneFiveOrderedDropKnife:
          sceneFiveOrderedDropKnife ?? this.sceneFiveOrderedDropKnife,
      sceneFiveObservedSituation:
          sceneFiveObservedSituation ?? this.sceneFiveObservedSituation,
      sceneFiveAskedWhatHappened:
          sceneFiveAskedWhatHappened ?? this.sceneFiveAskedWhatHappened,
      sceneFiveChildHandInspected:
          sceneFiveChildHandInspected ?? this.sceneFiveChildHandInspected,
      sceneFiveOintmentProved:
          sceneFiveOintmentProved ?? this.sceneFiveOintmentProved,
      sceneFiveUncertainDiseaseClaim:
          sceneFiveUncertainDiseaseClaim ?? this.sceneFiveUncertainDiseaseClaim,
      sceneFiveHealerMessageShown:
          sceneFiveHealerMessageShown ?? this.sceneFiveHealerMessageShown,
      sceneFiveAskedLine: sceneFiveAskedLine ?? this.sceneFiveAskedLine,
      sceneFiveAskedLineContents:
          sceneFiveAskedLineContents ?? this.sceneFiveAskedLineContents,
      sceneFiveMentionedEleanor:
          sceneFiveMentionedEleanor ?? this.sceneFiveMentionedEleanor,
      sceneFiveThreadShown: sceneFiveThreadShown ?? this.sceneFiveThreadShown,
      sceneFiveKnifeDrawn: sceneFiveKnifeDrawn ?? this.sceneFiveKnifeDrawn,
      sceneFiveKnifeDrawnOnce:
          sceneFiveKnifeDrawnOnce ?? this.sceneFiveKnifeDrawnOnce,
      sceneFiveKnifeLowered:
          sceneFiveKnifeLowered ?? this.sceneFiveKnifeLowered,
      sceneFiveGuardThreatened:
          sceneFiveGuardThreatened ?? this.sceneFiveGuardThreatened,
      sceneFiveGuardDisarmed:
          sceneFiveGuardDisarmed ?? this.sceneFiveGuardDisarmed,
      sceneFiveGuardSpared: sceneFiveGuardSpared ?? this.sceneFiveGuardSpared,
      sceneFiveGuardKilled: sceneFiveGuardKilled ?? this.sceneFiveGuardKilled,
      sceneFiveGuardWeaponTaken:
          sceneFiveGuardWeaponTaken ?? this.sceneFiveGuardWeaponTaken,
      sceneFivePotionGivenToChild:
          sceneFivePotionGivenToChild ?? this.sceneFivePotionGivenToChild,
      sceneFivePotionHelpedChild:
          sceneFivePotionHelpedChild ?? this.sceneFivePotionHelpedChild,
      sceneFiveChildDead: sceneFiveChildDead ?? this.sceneFiveChildDead,
      sceneFiveHelpedGuard: sceneFiveHelpedGuard ?? this.sceneFiveHelpedGuard,
      sceneFiveTookChildAndRan:
          sceneFiveTookChildAndRan ?? this.sceneFiveTookChildAndRan,
      sceneFivePeacefulResolution:
          sceneFivePeacefulResolution ?? this.sceneFivePeacefulResolution,
      sceneFiveGuardDoubtCreated:
          sceneFiveGuardDoubtCreated ?? this.sceneFiveGuardDoubtCreated,
      sceneFiveFailedToCalm:
          sceneFiveFailedToCalm ?? this.sceneFiveFailedToCalm,
      sceneFiveGuardManipulated:
          sceneFiveGuardManipulated ?? this.sceneFiveGuardManipulated,
      sceneFiveGuardBribed: sceneFiveGuardBribed ?? this.sceneFiveGuardBribed,
      sceneFiveAskedNearbyPlaces:
          sceneFiveAskedNearbyPlaces ?? this.sceneFiveAskedNearbyPlaces,
      sceneFiveAloneWithUna:
          sceneFiveAloneWithUna ?? this.sceneFiveAloneWithUna,
      sceneFiveChildTravelsWithPlayer:
          sceneFiveChildTravelsWithPlayer ??
          this.sceneFiveChildTravelsWithPlayer,
      sceneFiveChildLeftBehind:
          sceneFiveChildLeftBehind ?? this.sceneFiveChildLeftBehind,
      sceneFivePlayerLeftAlone:
          sceneFivePlayerLeftAlone ?? this.sceneFivePlayerLeftAlone,
      hasGuardToken: hasGuardToken ?? this.hasGuardToken,
      oldMillRouteKnown: oldMillRouteKnown ?? this.oldMillRouteKnown,
      dryCreekRouteKnown: dryCreekRouteKnown ?? this.dryCreekRouteKnown,
      ravnicaRouteKnown: ravnicaRouteKnown ?? this.ravnicaRouteKnown,
      mpTravelDestinationChosen:
          mpTravelDestinationChosen ?? this.mpTravelDestinationChosen,
      sceneSixReassuredUna: sceneSixReassuredUna ?? this.sceneSixReassuredUna,
      sceneSixHeardDeadClaim:
          sceneSixHeardDeadClaim ?? this.sceneSixHeardDeadClaim,
      sceneSixAskedMaraIdentity:
          sceneSixAskedMaraIdentity ?? this.sceneSixAskedMaraIdentity,
      sceneSixAskedFearMemory:
          sceneSixAskedFearMemory ?? this.sceneSixAskedFearMemory,
      sceneSixAskedAboutEleanor:
          sceneSixAskedAboutEleanor ?? this.sceneSixAskedAboutEleanor,
      sceneSixBitterWaterStarted:
          sceneSixBitterWaterStarted ?? this.sceneSixBitterWaterStarted,
      sceneSixShowedThread: sceneSixShowedThread ?? this.sceneSixShowedThread,
      sceneSixAskedAboutSelf:
          sceneSixAskedAboutSelf ?? this.sceneSixAskedAboutSelf,
      sceneSixAskedWhySaved:
          sceneSixAskedWhySaved ?? this.sceneSixAskedWhySaved,
      sceneSixAskedSickness:
          sceneSixAskedSickness ?? this.sceneSixAskedSickness,
      sceneSixAddressedMissingUna:
          sceneSixAddressedMissingUna ?? this.sceneSixAddressedMissingUna,
      sceneSixEnteredMill: sceneSixEnteredMill ?? this.sceneSixEnteredMill,
      sceneSixInsideMill: sceneSixInsideMill ?? this.sceneSixInsideMill,
      sceneSixMillRatKilled:
          sceneSixMillRatKilled ?? this.sceneSixMillRatKilled,
      sceneSixAskedSoundBelow:
          sceneSixAskedSoundBelow ?? this.sceneSixAskedSoundBelow,
      sceneSixAskedForestWarning:
          sceneSixAskedForestWarning ?? this.sceneSixAskedForestWarning,
      sceneSixFeverbarkTaken:
          sceneSixFeverbarkTaken ?? this.sceneSixFeverbarkTaken,
      sceneSixSilverYarrowTaken:
          sceneSixSilverYarrowTaken ?? this.sceneSixSilverYarrowTaken,
      sceneSixCleanClothBoiled:
          sceneSixCleanClothBoiled ?? this.sceneSixCleanClothBoiled,
      sceneSixRemedyPrepared:
          sceneSixRemedyPrepared ?? this.sceneSixRemedyPrepared,
      sceneSixUnaLeftAtMill:
          sceneSixUnaLeftAtMill ?? this.sceneSixUnaLeftAtMill,
      sceneSixForestPathFound:
          sceneSixForestPathFound ?? this.sceneSixForestPathFound,
      sceneSixBearEncountered:
          sceneSixBearEncountered ?? this.sceneSixBearEncountered,
      sceneSixBearResolved: sceneSixBearResolved ?? this.sceneSixBearResolved,
      sceneSixCaveMouthFound:
          sceneSixCaveMouthFound ?? this.sceneSixCaveMouthFound,
      sceneSixEnteredCave: sceneSixEnteredCave ?? this.sceneSixEnteredCave,
      sceneSixCaveCacheOpened:
          sceneSixCaveCacheOpened ?? this.sceneSixCaveCacheOpened,
      sceneSixLeftForValley:
          sceneSixLeftForValley ?? this.sceneSixLeftForValley,
      hasRustySword: hasRustySword ?? this.hasRustySword,
      hasOldArmor: hasOldArmor ?? this.hasOldArmor,
      hasStrangeCoin: hasStrangeCoin ?? this.hasStrangeCoin,
      hasMarkedCloth: hasMarkedCloth ?? this.hasMarkedCloth,
      sceneSevenDefendedTavernkeeper:
          sceneSevenDefendedTavernkeeper ?? this.sceneSevenDefendedTavernkeeper,
      sceneSevenStayedNeutral:
          sceneSevenStayedNeutral ?? this.sceneSevenStayedNeutral,
      sceneSevenJoinedBullies:
          sceneSevenJoinedBullies ?? this.sceneSevenJoinedBullies,
      sceneSevenMetJana: sceneSevenMetJana ?? this.sceneSevenMetJana,
      sceneSevenAcceptedChildQuest:
          sceneSevenAcceptedChildQuest ?? this.sceneSevenAcceptedChildQuest,
      sceneSevenRefusedChildQuest:
          sceneSevenRefusedChildQuest ?? this.sceneSevenRefusedChildQuest,
      sceneSevenFoundChildClue:
          sceneSevenFoundChildClue ?? this.sceneSevenFoundChildClue,
      sceneSevenConfrontedBullies:
          sceneSevenConfrontedBullies ?? this.sceneSevenConfrontedBullies,
      sceneSevenBetrayedBullies:
          sceneSevenBetrayedBullies ?? this.sceneSevenBetrayedBullies,
      sceneSevenChildRescued:
          sceneSevenChildRescued ?? this.sceneSevenChildRescued,
      sceneSevenChildAbandoned:
          sceneSevenChildAbandoned ?? this.sceneSevenChildAbandoned,
      sceneSevenRefusedReward:
          sceneSevenRefusedReward ?? this.sceneSevenRefusedReward,
      sceneSevenTookReward: sceneSevenTookReward ?? this.sceneSevenTookReward,
      sceneSevenDemandedSexualPayment:
          sceneSevenDemandedSexualPayment ??
          this.sceneSevenDemandedSexualPayment,
      fragmentedMemoryUnlocked:
          fragmentedMemoryUnlocked ?? this.fragmentedMemoryUnlocked,
      forceDoorAttempts: forceDoorAttempts ?? this.forceDoorAttempts,
      callForHelpAttempts: callForHelpAttempts ?? this.callForHelpAttempts,
      storyFlags: storyFlags ?? this.storyFlags,
      inventoryFlags: inventoryFlags ?? this.inventoryFlags,
      narrativeHistory: narrativeHistory ?? this.narrativeHistory,
    );
  }
}
