/// Zajednički ugovor za sve portrete i facijalne ekspresije likova u igri Scripta.
abstract interface class CharacterExpressionSpec {
  String get id;
  String get assetPath;
}

/// 10 kanonskih facijalnih ekspresija za Princezu Valeriju (22 god.).
/// Sve slike su piksel-poravnate u `assets/images/characters/valerija/*.webp` (1024x1536).
enum ValerijaExpression implements CharacterExpressionSpec {
  /// Bazni portret: smirena kraljevska pribranost, uvod u scenu i neutralno slušanje.
  neutralRegal('neutral_regal'),

  /// Uglađen, lažni dvorski osmeh uz hladne proračunate oči (gluma poslušnosti pred dvorom/crkvom).
  politeMask('polite_mask'),

  /// Jedan ugao usana podignut, izvijena obrva (ironija, nadmudrivanje, proziranje laži).
  ironicSmirk('ironic_smirk'),

  /// Duboka filozofska kontemplacija, prisećanje učenja starog mentora i vaganje teških odluka.
  deepThought('deep_thought'),

  /// Hladan plemićki prezir i odbojnost prema crkvenoj dogmi i slepoj tradiciji.
  coldDisdain('cold_disdain'),

  /// Govor pun žara o slobodi, ljudskom potencijalu i stvaralaštvu; pridobijanje saveznika.
  inspiringPassion('inspiring_passion'),

  /// Prigušen, hladan gnev i radikalna odlučnost u trenucima bunta ili suočavanja sa izdajom.
  controlledAnger('controlled_anger'),

  /// Oprez i sumnja — pogled iskosa kada oseti nadzor ili ispituje lojalnost sagovornika.
  suspicionAlert('suspicion_alert'),

  /// Dostojanstvena tuga i empatija (sećanje na mentora, patnja naroda, cena sopstvenih odluka).
  sorrowEmpathy('sorrow_empathy'),

  /// Iznenadni šok, opasnost ili mračna spoznaja velikog preokreta.
  shockRevelation('shock_revelation');

  @override
  final String id;

  const ValerijaExpression(this.id);

  @override
  String get assetPath => 'assets/images/characters/valerija/$id.webp';

  static List<String> get allAssetPaths =>
      values.map((e) => e.assetPath).toList(growable: false);
}

/// 10 kanonskih facijalnih ekspresija za Muškog protagonistu (31 god., čovek bez sećanja).
/// Sve slike su piksel-poravnate u `assets/images/characters/mp/*.webp` (1024x1536).
enum MpExpression implements CharacterExpressionSpec {
  /// Bazni portret: budna tišina i oprez tokom istraživanja i neutralnih razgovora.
  neutralGuarded('neutral_guarded'),

  /// Deziorijentisanost i magla amnezije (buđenje u podrumu crkve, groznica, dejstvo napitka).
  disorientedFog('disoriented_fog'),

  /// Fizički bol, grč i iscrpljenost (rana na boku, udarac u vrata, borba, gubitak HP-a).
  physicalPain('physical_pain'),

  /// Specijalni okidač sećanja: širom otvorene oči sa odsjajem plamena pri povratku fragmenta rituala zaborava.
  memoryFlash('memory_flash'),

  /// Hladni analitički fokus operativca kada refleksi sami preuzmu (obijanje brave, čitanje tragova).
  analyticalFocus('analytical_focus'),

  /// Ljudska toplina, milost i zaštitnička blagost (visok EMP — Una, Mila, pomoć slabijima).
  empathyMercy('empathy_mercy'),

  /// Ledena surovost i pretnja bez milosti (visok RUT — zastrašivanje, iznuda, izdaja).
  coldRuthless('cold_ruthless'),

  /// Agresivni borbeni juriš i tenzija (sukob sa stražarom, medvedom, bandom).
  combatFury('combat_fury'),

  /// Suvi, umorni poluosmeh preživelog (crni humor, uspešna prevara, beg za dlaku).
  grimSmirk('grim_smirk'),

  /// Skamenjeni užas i mračna spoznaja sopstvene prošlosti ili prave misije.
  dreadRealization('dread_realization');

  @override
  final String id;

  const MpExpression(this.id);

  @override
  String get assetPath => 'assets/images/characters/mp/$id.webp';

  static List<String> get allAssetPaths =>
      values.map((e) => e.assetPath).toList(growable: false);
}
