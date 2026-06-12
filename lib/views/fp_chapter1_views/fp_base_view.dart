import 'package:flutter/material.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/journal_sheet.dart';

class FpBaseView extends StatefulWidget {
  // Genericke stvari koje idu u svaku scenu
  final String title;
  final String narrativeText;
  final List<String> choices;
  final Function(int) onChoiceSelected;

  // Valerijini atributi
  final int poi;
  final int ind;
  final int cun;
  final int sig;

  // Velerijini potencijalni saveznici i njeni utisci o njima
  final List<FpCharacter> campaignCharacters;

  const FpBaseView({
    super.key,
    required this.title,
    required this.narrativeText,
    required this.choices,
    required this.onChoiceSelected,
    required this.poi,
    required this.ind,
    required this.cun,
    required this.sig,
    required this.campaignCharacters,
  });

  @override
  State<FpBaseView> createState() => _FpBaseViewState();
}

class _FpBaseViewState extends State<FpBaseView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      // ZONA 1: Gornja traka (Naslov lokacije + Akcija za Dnevnik)
      appBar: AppBar(
        // TITLE: Naziv prostorije/mesta gde se Valerija nalazi
        title: Text(
          widget.title.toUpperCase(),
          style: const TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            letterSpacing: 2.0,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        // LEADING: Sistemski meni igre (Save, Quit, Jezik)
        leading: PopupMenuButton<String>(
          icon: const Icon(Icons.tune, color: Colors.orangeAccent, size: 26),
          onSelected: (value) {
            if (value == 'Save') {
              // TODO: Implementirati lokalni čuvanje stanja (SharedPreferences/Hive)
            } else if (value == 'Change Language') {
              // TODO: Postojeća logika za promenu jezika aplikacije
            } else if (value == 'Quit') {
              Navigator.of(context).pop();
            }
          },
          itemBuilder: (BuildContext context) {
            final localizations = AppLocalizations.of(context)!;
            return [
              PopupMenuItem<String>(
                value: 'Save',
                child: Row(
                  children: [
                    const Icon(
                      Icons.save,
                      color: Colors.orangeAccent,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      localizations.saveGameButton,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'Change Language',
                child: Row(
                  children: [
                    const Icon(
                      Icons.language,
                      color: Colors.orangeAccent,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      localizations.changeLanguageOption,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(color: Colors.white10),
              PopupMenuItem<String>(
                value: 'Quit',
                child: Row(
                  children: [
                    const Icon(Icons.logout, color: Colors.redAccent, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      localizations.quitGameOption,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  ],
                ),
              ),
            ];
          },
        ),
        // ACTIONS: Otvaranje dnevnika sa listom likova i Valerijinih trenutnih atributa
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(
                Icons.menu_book,
                color: Colors.orangeAccent,
                size: 26,
              ),
              onPressed: () {
                // miricV: Pozivamo prerađenu funkciju i prosleđujemo joj kompletnu listu likova iz ove scene
                showGameJournal(
                  context: context,
                  poi: widget.poi,
                  ind: widget.ind,
                  cun: widget.cun,
                  sig: widget.sig,
                  campaignCharacters: widget.campaignCharacters,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Klasa za likove iz dnevnika
class FpCharacter {
  final String id;
  final String defaultName;
  final String dynamicDesc;
  final double loyalty;
  final bool isDiscovered;
  final IconData icon;

  const FpCharacter({
    required this.id,
    required this.defaultName,
    required this.dynamicDesc,
    required this.loyalty,
    required this.isDiscovered,
    required this.icon,
  });

  // Pomoćna metoda koja vraća ime u zavisnosti od toga da li ga je Valerija upoznala
  String displayName(BuildContext context) {
    // Ovde možeš staviti i string iz lokalizacije npr. localizations.unknownCharacter
    return isDiscovered ? defaultName : '???';
  }
}
