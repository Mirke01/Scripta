import 'package:flutter/material.dart';
import 'package:scripta/views/fp_chapter1_views/fp_base_view.dart';

class FpOppeningSceneView extends StatefulWidget {
  const FpOppeningSceneView({super.key});

  @override
  State<FpOppeningSceneView> createState() => _FpOppeningSceneViewState();
}

class _FpOppeningSceneViewState extends State<FpOppeningSceneView> {
  @override
  Widget build(BuildContext context) {
    // miricV: Cilj ove uvodne scene jeste da konfigurise i pokrene bazni šablon sa pocetnim stanjima kampanje
    return FpBaseView(
      // GENERIČKI PODACI SCENE (Privremeni dok ne razvijemo Zonu 2 i Zonu 3)
      title: 'The Throne Room',
      narrativeText: 'Placeholder narrative text for testing the layout.',
      choices: const ['Choice One', 'Choice Two'],
      onChoiceSelected: (index) {
        // miricV: Logika za obradu izbora biće implementirana u sledećem koraku
      },

      // VALERIJINI POČETNI ATRIBUTI (POI na 50, sve ostalo na 0)
      poi: 50,
      ind: 0,
      cun: 0,
      sig: 0,

      // PROSLEDRENI LIKOVI ZA CHAPTER 1 (Kapetan je otkriven, ostala dvojica su sakriveni pod velom misterije)
      campaignCharacters: const [
        FpCharacter(
          id: 'captain',
          defaultName: 'Captain of the Guard',
          dynamicDesc:
              'A stern man bound by centuries of military duty. He watches the court with suspicion, but holds a secret disgust for their corruption.',
          loyalty: 0.15,
          isDiscovered: true,
          icon: Icons.shield,
        ),
        FpCharacter(
          id: 'blacksmith_son',
          defaultName: 'Blacksmith\'s Son',
          dynamicDesc:
              'A revolutionary hiding in plain sight at the city furnaces. His hammer strikes for a different kind of justice.',
          loyalty: 0.0,
          isDiscovered:
              false, // miricV: Sakriven u dnevniku dok ga Valerija ne locira
          icon: Icons.gavel,
        ),
        FpCharacter(
          id: 'royal_doctor',
          defaultName: 'Royal Doctor',
          dynamicDesc:
              'The Emperor\'s personal physician. Beneath his healing elixirs lies an alchemical laboratory dedicated to a higher cause.',
          loyalty: 0.0,
          isDiscovered:
              false, // miricV: Prikazaće se kao ??? sa zaključanim barom
          icon: Icons.science,
        ),
      ],
    );
  }
}
