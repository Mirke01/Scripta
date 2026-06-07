import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:scripta/constants/routes.dart';
import 'package:scripta/sevices/auth/auth_service.dart';

enum MenuActions { logout }

// Funkcija za prikazivanje dialoga kada korisnik pritisne na tri tacke u gornjem desnom uglu
Future<bool> showLogOutDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Sign out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: const Text('Log out'),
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
    //         da menja podesavanje igrice
    // AppBar          -> Definise naslov i log out logiku. Pritiskom na tri tacke u gornjem desnom uglu, korisniku se otvara log out dijalog
    // Body            -> Sredisnji deo stranice. U backgroud-u je definisan container koji ce sadrzati logo igrice i bice prikazivan u pozadini. Dodatno preko containera
    //                    body sadrzi glavnu UI logiku koja se sastoji od vise dugmadi
    // New Game        -> Dugme za zapocinjanje nove igre. Pritiskom na njega, korisniku se otvara do 5 slotova, svaki startuje novu igru
    // Load Game       -> Dugme za ocitavanje stanja igre. Pritislo, na njega, korisniku se otvara do 10 slotova, svaki moze imati korisnikovo sacuvano stanje igre
    // Select Campaign -> Dugme za odabir kampanja(Trenutno zakljucano, jer imamo samo jednu kampanju)
    // Chapter Select  -> miricV: NOTE: Jos uvek nije odluceno koja mu je funkcionalnost, da li korisnik moze da replay-uje chaptere ili samo da gleda statistiku?
    // Settings        -> Dugme koje otvara podesavanja. Za sada ce korisniku biti omoguceno samo da menja jezik
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Main menu',
          style: TextStyle(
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
                    Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil(loginRoute, (_) => false);
                  }
              }
            },
            itemBuilder: (context) {
              return const [
                PopupMenuItem<MenuActions>(
                  value: MenuActions.logout,
                  child: Text('Log out'),
                ),
              ];
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Background logo (full-page). Uses asset `assets/images/scripta_logo.png`.
          // If the asset is missing, the errorBuilder falls back to the placeholder.
          Positioned.fill(
            child: Image.asset(
              'assets/images/scripta_logo.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  child: Center(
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

          // Foreground menu
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                color: Colors.black.withOpacity(0.55),
                elevation: 4,
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // TODO: Replace Text with Image.asset when logo is available.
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
                        label: const Text('New Game'),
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
                        label: const Text('Load Game'),
                      ),
                      const SizedBox(height: 8),

                      // Select Campaign: Zakljucano dok ne budemo imali dve kampanje
                      ElevatedButton.icon(
                        style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.resolveWith<Color?>((
                                states,
                              ) {
                                // Keep orange look even when disabled
                                if (states.contains(MaterialState.disabled)) {
                                  return Colors.orange.shade700.withOpacity(
                                    0.6,
                                  );
                                }
                                return Colors.orangeAccent;
                              }),
                          foregroundColor:
                              MaterialStateProperty.resolveWith<Color?>((
                                states,
                              ) {
                                return Colors.black87;
                              }),
                          padding: MaterialStateProperty.all(
                            const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 20,
                            ),
                          ),
                        ),
                        onPressed: null, // locked
                        icon: const Icon(Icons.flag),
                        label: const Text('Select Campaign (Locked)'),
                      ),
                      const SizedBox(height: 8),

                      // Chapter select: locked until Chapter 2 release
                      ElevatedButton.icon(
                        style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.resolveWith<Color?>((
                                states,
                              ) {
                                if (states.contains(MaterialState.disabled)) {
                                  return Colors.orange.shade700.withOpacity(
                                    0.6,
                                  );
                                }
                                return Colors.orangeAccent;
                              }),
                          foregroundColor:
                              MaterialStateProperty.resolveWith<Color?>((
                                states,
                              ) {
                                return Colors.black87;
                              }),
                          padding: MaterialStateProperty.all(
                            const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 20,
                            ),
                          ),
                        ),
                        onPressed: null, // locked
                        icon: const Icon(Icons.book),
                        label: const Text('Chapter Select (Locked)'),
                      ),
                      const SizedBox(height: 8),

                      // Settings: language option
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                        ),
                        onPressed: () => _showSettings(context),
                        icon: const Icon(Icons.settings),
                        label: const Text('Settings'),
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
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Create New Game - Choose a slot (up to 5)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              // TODO: Implementirati logiku za slotove, UI trenutno pokazuje samo placeholdere
              ListView.builder(
                shrinkWrap: true,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.save_outlined),
                    title: Text('New Slot ${index + 1}'),
                    subtitle: const Text('TODO: show slot preview / metadata'),
                    trailing: ElevatedButton(
                      onPressed: () {
                        // TODO: Start new game in selected slot
                        Navigator.of(context).pop();
                      },
                      child: const Text('Start'),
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
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Load Game - Select a save slot (up to 10)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              // TODO: Populate with real save slots from persistent storage
              ListView.builder(
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.save),
                    title: Text('Save Slot ${index + 1}'),
                    subtitle: const Text(
                      'TODO: show save timestamp / progress',
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        // TODO: Load game from this slot
                        Navigator.of(context).pop();
                      },
                      child: const Text('Load'),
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
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Settings',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              // TODO: Implement language switcher that persists the selected locale
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Language'),
                subtitle: const Text(
                  'TODO: add language selection (e.g., English / Serbian)',
                ),
                onTap: () {
                  // TODO: open language selection
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
