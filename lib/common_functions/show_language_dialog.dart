import 'package:flutter/material.dart';
import 'package:scripta/main.dart';

void showLanguageDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          'Select Language / Izaberite jezik / Seleccionar idioma',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Text('🇬🇧', style: TextStyle(fontSize: 30)),
              title: const Text('English'),
              onTap: () {
                MainApp.setLocale(
                  context,
                  const Locale('en'),
                ); // Menja na engleski
                Navigator.of(context).pop();
              },
            ),
            const Divider(),
            ListTile(
              leading: const Text('🇷🇸', style: TextStyle(fontSize: 30)),
              title: const Text('Srpski'),
              onTap: () {
                MainApp.setLocale(
                  context,
                  const Locale('sr'),
                ); // Menja na srpski
                Navigator.of(context).pop();
              },
            ),
            const Divider(),
            ListTile(
              leading: const Text('🇪🇸', style: TextStyle(fontSize: 30)),
              title: const Text('Español'),
              onTap: () {
                MainApp.setLocale(
                  context,
                  const Locale('es'),
                ); // Menja na španski
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      );
    },
  );
}
