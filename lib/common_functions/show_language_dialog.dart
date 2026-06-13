import 'package:flutter/material.dart';
import 'package:scripta/main.dart';

void showLanguageDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: const Color(0xFF0D0A08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        title: const Text(
          'Select Language / Izaberite jezik / Seleccionar idioma',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageTile(
              code: 'EN',
              label: 'English',
              onTap: () {
                MainApp.setLocale(context, const Locale('en'));
                Navigator.of(context).pop();
              },
            ),
            const Divider(color: Color(0x44FFAB40), height: 1),
            _LanguageTile(
              code: 'SR',
              label: 'Srpski',
              onTap: () {
                MainApp.setLocale(context, const Locale('sr'));
                Navigator.of(context).pop();
              },
            ),
            const Divider(color: Color(0x44FFAB40), height: 1),
            _LanguageTile(
              code: 'ES',
              label: 'Español',
              onTap: () {
                MainApp.setLocale(context, const Locale('es'));
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      );
    },
  );
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.code,
    required this.label,
    required this.onTap,
  });

  final String code;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      leading: SizedBox(
        width: 44,
        child: Text(
          code,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.orangeAccent,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ),
      title: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
