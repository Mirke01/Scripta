import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'dart:developer' as devtools show log;

import 'package:scripta/constants/routes.dart';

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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main menu'),
        actions: [
          PopupMenuButton<MenuActions>(
            onSelected: (value) async {
              switch (value) {
                case MenuActions.logout:
                  final shouldLogOut = await showLogOutDialog(context);
                  if (shouldLogOut) {
                    await FirebaseAuth.instance.signOut();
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
      body: Column(
        children: [
          Center(child: const Text('Hello world. Welcome to Scripta!')),
          // TextButton(onPressed: () {}, child: const Text('New game')),
          // TextButton(onPressed: () {}, child: const Text('Sacuvaj igru')),
          // TextButton(onPressed: () {}, child: const Text('Ocitaj igra')),
          // TextButton(onPressed: () {}, child: const Text('Podesavanja')),
        ],
      ),
    );
  }
}
