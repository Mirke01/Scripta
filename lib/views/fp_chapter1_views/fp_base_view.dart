import 'package:flutter/material.dart';
import 'package:scripta/common_functions/show_language_dialog.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/journal_sheet.dart';
import 'package:scripta/sevices/local_storage_service.dart';

const _fpSceneBackgroundColor = Color(0xFF070504);
const _fpScenePanelColor = Color(0xFF0E0C0A);
const _fpSceneChoiceColor = Color(0xFF12100D);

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
  // Kontroler koji koristimo za automatsko spuštanje ekrana kada se doda novi tekst
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant FpBaseView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Ako je roditeljski View dodao tekst na osnovu "trivijalnog" izbora, skroluj na dno
    if (oldWidget.narrativeText != widget.narrativeText) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
          );
        }
      });
    }
  }

  Future<void> _showManualLoadSlots(AppLocalizations localizations) async {
    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (!mounted) {
      return;
    }

    if (activeGameSlot == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(localizations.startOrLoadGameSlotFirst)),
      );
      return;
    }

    final snapshots = await LocalStorageService.getManualSaveSnapshots(
      activeGameSlot,
    );
    if (!mounted) {
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: _fpSceneBackgroundColor,
      barrierColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Container(
            color: _fpSceneBackgroundColor,
            padding: const EdgeInsets.only(top: 8, bottom: 12),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: LocalStorageService.manualSaveSlotCount,
              itemBuilder: (context, index) {
                final manualSaveSlot = index + 1;
                final snapshot = snapshots[index];
                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _fpSceneChoiceColor,
                    border: Border.all(
                      color: Colors.orangeAccent.withValues(alpha: 0.2),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    iconColor: Colors.orangeAccent,
                    leading: const Icon(Icons.folder_open),
                    title: Text(
                      '${localizations.saveSlot} $manualSaveSlot',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      _saveSlotSubtitle(localizations, snapshot),
                      style: const TextStyle(color: Colors.white70),
                    ),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                        disabledBackgroundColor: Colors.orangeAccent.withValues(
                          alpha: 0.25,
                        ),
                        foregroundColor: Colors.black,
                        disabledForegroundColor: Colors.white54,
                      ),
                      onPressed: snapshot == null
                          ? null
                          : () async {
                              await LocalStorageService.setActiveGameSlot(
                                activeGameSlot,
                              );
                              if (sheetContext.mounted) {
                                Navigator.of(sheetContext).pop();
                              }
                              if (mounted) {
                                Navigator.of(context).pushReplacementNamed(
                                  snapshot.routeName,
                                  arguments: snapshot,
                                );
                              }
                            },
                      child: Text(localizations.load),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  String _saveSlotSubtitle(
    AppLocalizations localizations,
    GameSaveSnapshot? snapshot,
  ) {
    if (snapshot == null) {
      return localizations.emptySlot;
    }

    final savedAt = snapshot.savedAt.toLocal().toString();
    final timestamp = savedAt.length >= 16 ? savedAt.substring(0, 16) : savedAt;
    final progress = (snapshot.progress * 100).round();
    return '$timestamp - $progress%';
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: _fpSceneBackgroundColor,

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
          color: _fpSceneChoiceColor,
          icon: const Icon(Icons.tune, color: Colors.orangeAccent, size: 26),
          onSelected: (value) {
            if (value == 'Save') {
              // TODO: Implementirati lokalni čuvanje stanja (SharedPreferences/Hive)
            } else if (value == 'Load') {
              _showManualLoadSlots(localizations);
            } else if (value == 'Change Language') {
              showLanguageDialog(context);
            } else if (value == 'Quit') {
              Navigator.of(context).pop();
            }
          },
          itemBuilder: (BuildContext context) {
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
                value: 'Load',
                child: Row(
                  children: [
                    const Icon(
                      Icons.folder_open,
                      color: Colors.orangeAccent,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      localizations.loadGame,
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
              const PopupMenuDivider(color: Colors.white24),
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

      // ZONE 2: Centralni deo i Izbori složeni u vertikalni raspored
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: _fpScenePanelColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.orangeAccent.withValues(alpha: 0.15),
                      width: 1,
                    ),
                  ),
                  child: SingleChildScrollView(
                    controller:
                        _scrollController, // Povezujemo skrol sa kontrolerom
                    physics: const BouncingScrollPhysics(),
                    child: Text(
                      widget.narrativeText,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 16,
                        height:
                            1.6, // Komforan razmak između redova za čitanje monologa
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ZONA 3: Kostur za Izbore (Prikačen uvek za dno ekrana)
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 4.0, 16.0, 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: widget.choices.asMap().entries.map((entry) {
                  int idx = entry.key;
                  String choiceText = entry.value;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Material(
                      color: _fpSceneChoiceColor,
                      borderRadius: BorderRadius.circular(4),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => widget.onChoiceSelected(idx),
                        splashColor: Colors.orangeAccent.withValues(
                          alpha: 0.12,
                        ),
                        highlightColor: Colors.orangeAccent.withValues(
                          alpha: 0.05,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: Colors.orangeAccent.withValues(alpha: 0.2),
                              width: 1,
                            ),
                          ),
                          child: IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // Lijeva vertikalna akcentna traka
                                Container(
                                  width: 4,
                                  color: Colors.orangeAccent.withValues(
                                    alpha: 0.7,
                                  ),
                                ),
                                const SizedBox(width: 16),

                                // Indeks izbora (01., 02...)
                                Container(
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16.0,
                                  ),
                                  child: Text(
                                    '0${idx + 1}.',
                                    style: TextStyle(
                                      color: Colors.orangeAccent.withValues(
                                        alpha: 0.6,
                                      ),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),

                                // Tekst izbora - SADA SA ISPRAVLJENIM PADDINGOM I BOJOM
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      top: 16.0,
                                      bottom: 16.0,
                                      right: 8.0,
                                    ),
                                    child: Text(
                                      choiceText,
                                      style: TextStyle(
                                        color: Colors.white.withValues(
                                          alpha: 0.85,
                                        ), // miricV: Popravljeno
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.3,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ),

                                // Ikonica na kraju kartice
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                  ),
                                  child: Icon(
                                    Icons.chevron_right,
                                    color: Colors.orangeAccent.withValues(
                                      alpha: 0.4,
                                    ),
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Klasa za likove iz dnevnika
class FpCharacter {
  final String id;
  final String defaultName;
  final String? realName;
  final String dynamicDesc;
  final double loyalty;
  final bool isDiscovered;
  final IconData icon;

  const FpCharacter({
    required this.id,
    required this.defaultName,
    this.realName,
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
