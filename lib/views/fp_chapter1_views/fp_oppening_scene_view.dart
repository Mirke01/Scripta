import 'package:flutter/material.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/views/fp_chapter1_views/fp_base_view.dart';
import 'package:scripta/views/fp_chapter1_views/fp_scene1_view.dart';

class FpOppeningSceneView extends StatefulWidget {
  const FpOppeningSceneView({super.key});

  @override
  State<FpOppeningSceneView> createState() => _FpOppeningSceneViewState();
}

class _FpOppeningSceneViewState extends State<FpOppeningSceneView> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return FpBaseView(
      title: l10n.prologueTitle,
      narrativeText: l10n.prologueNarrative,
      choices: [l10n.prologueChoiceBegin],
      onChoiceSelected: (index) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const FpScene1View()),
        );
      },

      // VALERIJINI POČETNI ATRIBUTI
      poi: 50,
      ind: 0,
      cun: 0,
      sig: 0,

      // LOKALIZOVANI LIKOVI ZA CHAPTER 1
      campaignCharacters: [
        FpCharacter(
          id: 'captain',
          defaultName: l10n.charCaptainName,
          realName: 'Andriano',
          dynamicDesc: l10n.charCaptainDesc,
          loyalty: 0.15,
          isDiscovered: true,
          icon: Icons.shield,
        ),
        FpCharacter(
          id: 'blacksmith_son',
          defaultName: l10n.charBlacksmithName,
          dynamicDesc: l10n.charBlacksmithDesc,
          loyalty: 0.0,
          isDiscovered: false,
          icon: Icons.gavel,
        ),
        FpCharacter(
          id: 'royal_doctor',
          defaultName: l10n.charDoctorName,
          dynamicDesc: l10n.charDoctorDesc,
          loyalty: 0.0,
          isDiscovered: false,
          icon: Icons.science,
        ),
      ],
    );
  }
}
