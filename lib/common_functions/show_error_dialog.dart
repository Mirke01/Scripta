import 'package:flutter/material.dart';
import 'package:scripta/l10n/app_localizations.dart';

Future<void> showErrorDialog(BuildContext context, String text) {
  return showDialog(
    context: context,
    builder: (dialogContext) {
      final l10n = AppLocalizations.of(dialogContext);
      return AlertDialog(
        backgroundColor: const Color(0xFF120E0B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: Color(0xFFE8771A), width: 1.5),
        ),
        title: Text(
          l10n?.errorDialogTitle ?? 'Error',
          style: const TextStyle(
            color: Color(0xFFFFAB40),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          text,
          style: const TextStyle(color: Color(0xFFF2E3C6), height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              l10n?.okButton ?? 'OK',
              style: const TextStyle(
                color: Color(0xFFFFAB40),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  );
}
