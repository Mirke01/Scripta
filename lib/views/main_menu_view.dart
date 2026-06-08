import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart'; // Uvezen lokalizacioni paket
import 'package:scripta/sevices/auth/auth_service.dart';
import 'package:scripta/common_functions/showLanguageDialog.dart';
// import 'package:scripta/common_functions/show_language_dialog.dart';

enum MenuActions { logout }

// Funkcija za prikazivanje dialoga kada korisnik pritisne na tri tacke u gornjem desnom uglu
Future<bool> showLogOutDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(AppLocalizations.of(context)!.signOutTitle),
        content: Text(AppLocalizations.of(context)!.logoutConfirmation),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: Text(AppLocalizations.of(context)!.logout),
          ),
        ],
      );
    },
  ).then(
    // miricV: Ovo je za hendlovanje opcionog booleana. U principu sta se desava: Korisnicima ce se prikazati dva dugmeta kada
    // stisnu log out iz padajuceg menija. Medjutim, sta se desava ako odluce da pritisnu van ta dva dugmeta da bi cancel-ova akciju? Ovo je odgovor
    (value) => value ?? false,
  );
}

class MainMenuView extends StatefulWidget {
  const MainMenuView({super.key});

  @override
  State<MainMenuView> createState() => _MainMenuViewState();
}

class _MainMenuViewState extends State<MainMenuView> {
  @override
  Widget build(BuildContext context) {
    // miricV: Cilj ovog Scaffold-a jeste da vrati izgled Glavnog menija i da korisniku omoguci pocetak/load igre, izbor kampanje ili chaptera, kao i da mu omoguci
    //         menjanje podesavanje igrice.
    // AppBar           -> Providna gornja traka sa stilizovanim naslovom i padajucim menijem za odjavu sa sistema.
    // PopupMenuButton  -> Dugme sa tri tacke koje na selekciju otvara dijalog za odjavu.
    // Body             -> Pozadina i sredisnji sadrzaj organizovani radi slojevitog prikaza.
    // Stack            -> Omogucava postavljanje elemenata menija direktno preko pozadinske slike logotipa.
    // Positioned.fill  -> Siri pozadinsku sliku (ili placeholder tekst u slucaju greske) preko celog ekrana.
    // Center           -> Pozicionira karticu sa opcijama menija tacno na sredinu ekrana.
    // ConstrainedBox   -> Ogranicava sirinu glavnog menija na maksimalno 480 piksela radi konzistentnosti na tabletima.
    // Card             -> Poluprovidna crna kartica koja daje vizuelni kontrast i odvaja opcije od pozadinske slike.
    // Column           -> Vertikalno poravnava naslov igre i sva akciona dugmad jedno ispod drugog unutar kartice.
    // Text (Scripta)   -> Glavni stilizovani naslov igre sa narandzastim akcentom i efektom senke u pozadini.
    // New Game Button  -> Pokrece modalni prozor sa dna ekrana za odabir slobodnog slota i pocetak nove partije.
    // Load Game Button -> Otvara listu postojecih slotova sa dna ekrana za ucitavanje prethodno sacuvanog progresa.
    // Select Campaign  -> Dugme za izbor kampanje koje je trenutno onemoguceno (disabled) i vizuelno zakljucano.
    // Chapter Select   -> Dugme za izbor pojedinacnih poglavlja koje takodje ceka buducu implementaciju logike.
    // Settings Button  -> Otvara brza podesavanja sa dna ekrana gde je za sada predvidjena izmena jezika aplikacije.
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.mainMenuTitle,
          style: const TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.w700,
            shadows: [
              Shadow(
                blurRadius: 6.0,
                color: Colors.black54,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.orangeAccent),
        actions: [
          PopupMenuButton<MenuActions>(
            onSelected: (value) async {
              switch (value) {
                case MenuActions.logout:
                  final shouldLogOut = await showLogOutDialog(context);
                  if (shouldLogOut) {
                    await AuthService.firebase().logOut();
                    if (context.mounted) {
                      Navigator.of(
                        context,
                      ).pushNamedAndRemoveUntil(loginRoute, (_) => false);
                    }
                  }
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem<MenuActions>(
                  value: MenuActions.logout,
                  child: Text(AppLocalizations.of(context)!.logout),
                ),
              ];
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/scripta_logo.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Opacity(
                      opacity: 0.08,
                      child: FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'LOGO PLACEHOLDER',
                          style: TextStyle(
                            fontSize: 120,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                color: Colors.black.withValues(alpha: 0.55),
                elevation: 4,
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Scripta',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.orangeAccent,
                          fontWeight: FontWeight.w700,
                          shadows: const [
                            Shadow(
                              blurRadius: 6.0,
                              color: Colors.black54,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => _showNewGameSlots(context),
                        icon: const Icon(Icons.add),
                        label: Text(AppLocalizations.of(context)!.newGame),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => _showLoadGameSlots(context),
                        icon: const Icon(Icons.folder_open),
                        label: Text(AppLocalizations.of(context)!.loadGame),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        style: ButtonStyle(
                          backgroundColor:
                              WidgetStateProperty.resolveWith<Color?>((states) {
                                if (states.contains(WidgetState.disabled)) {
                                  return Colors.orange.shade700.withValues(
                                    alpha: 0.6,
                                  );
                                }
                                return Colors.orangeAccent;
                              }),
                          foregroundColor:
                              WidgetStateProperty.resolveWith<Color?>((states) {
                                return Colors.black87;
                              }),
                          padding: WidgetStateProperty.all(
                            const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 20,
                            ),
                          ),
                        ),
                        onPressed: null,
                        icon: const Icon(Icons.flag),
                        label: Text(
                          AppLocalizations.of(context)!.selectCampaignLocked,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        style: ButtonStyle(
                          backgroundColor:
                              WidgetStateProperty.resolveWith<Color?>((states) {
                                if (states.contains(WidgetState.disabled)) {
                                  return Colors.orange.shade700.withValues(
                                    alpha: 0.6,
                                  );
                                }
                                return Colors.orangeAccent;
                              }),
                          foregroundColor:
                              WidgetStateProperty.resolveWith<Color?>((states) {
                                return Colors.black87;
                              }),
                          padding: WidgetStateProperty.all(
                            const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 20,
                            ),
                          ),
                        ),
                        onPressed: null,
                        icon: const Icon(Icons.book),
                        label: Text(
                          AppLocalizations.of(context)!.chapterSelectLocked,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                        ),
                        onPressed: () => _showSettings(context),
                        icon: const Icon(Icons.settings),
                        label: Text(AppLocalizations.of(context)!.settings),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showNewGameSlots(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  AppLocalizations.of(context)!.createNewGameTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.save_outlined),
                    title: Text(
                      '${AppLocalizations.of(context)!.newSlot} ${index + 1}',
                    ),
                    subtitle: Text(
                      AppLocalizations.of(context)!.todoSlotPreview,
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        Navigator.of(context).pushNamed(introSceneRoute);
                      },
                      child: Text(AppLocalizations.of(context)!.start),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLoadGameSlots(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  AppLocalizations.of(context)!.loadGameTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.save),
                    title: Text(
                      '${AppLocalizations.of(context)!.saveSlot} ${index + 1}',
                    ),
                    subtitle: Text(
                      AppLocalizations.of(context)!.todoSaveTimestamp,
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(AppLocalizations.of(context)!.load),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  AppLocalizations.of(context)!.settings,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(AppLocalizations.of(context)!.language),
                subtitle: Text(
                  // miricV: Dohvatamo kod trenutnog jezika (sr, en, es) i prikazujemo lep tekst korisniku
                  Localizations.localeOf(context).languageCode == 'sr'
                      ? 'Srpski'
                      : Localizations.localeOf(context).languageCode == 'es'
                      ? 'Español'
                      : 'English',
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  showLanguageDialog(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
