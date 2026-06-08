import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/sevices/auth/auth_service.dart';

class VerifyEmailView extends StatefulWidget {
  const VerifyEmailView({super.key});

  @override
  State<VerifyEmailView> createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  bool _isSending = false;

  @override
  Widget build(BuildContext context) {
    // miricV: Cilj ovog Scaffold-a jeste da prikaze ekran za verifikaciju email-a i pruzi opcije za ponovno slanje ili restart.
    // AppBar           -> Gornja traka ekrana sa lokalizovanim naslovom za verifikaciju e-pošte.
    // Body             -> Centralni deo ekrana koji sadrzi obaveštenje i akciona dugmad.
    // SingleChildScrollView -> Spava i osigurava fleksibilnost izgleda na manjim ekranima ili u landscape rezimu.
    // ConstrainedBox   -> Ogranicava maksimalnu sirinu forme na 420 piksela radi boljeg izgleda na tabletima ili vecim ekranima.
    // Card             -> Vizuelno uokviruje tekstualna uputstva i dugmad dajuci im blagu senku.
    // Column           -> Poravnava tekstualni sadrzaj i dugmad vertikalno, sa poravnanjem na levu ivicu (start).
    // Text (Naslov)    -> Istaknuti lokalizovani naslov unutar kartice koji koristi fabricki stil aplikacije.
    // Text (Uputstvo 1)-> Glavna poruka koja obaveštava korisnika da mu je poslat verifikacioni link.
    // Text (Uputstvo 2)-> Pomocna poruka koja skrece paznju na spam, junk i promotions foldere u klijentu.
    // ElevatedButton    -> Dugme koje pokrece ponovno asinhrono slanje verifikacije i prikazuje loading indikator dok proces traje.
    // TextButton       -> Dugme na dnu koje odjavljuje korisnika sa Firebase-a i vraca ga na ekran za registraciju.
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.verifyEmailTitle),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.verifyYourEmail,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(AppLocalizations.of(context)!.verificationEmailSent),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(
                          context,
                        )!.checkSpamFolderInstruction,
                        style: const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _isSending
                            ? null
                            : () async {
                                setState(() => _isSending = true);
                                await AuthService.firebase()
                                    .sendEmailVerification();
                                setState(() => _isSending = false);
                              },
                        child: _isSending
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                AppLocalizations.of(
                                  context,
                                )!.resendVerification,
                              ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: TextButton(
                          onPressed: () async {
                            await AuthService.firebase().logOut();
                            if (context.mounted) {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                registerRoute,
                                (route) => false,
                              );
                            }
                          },
                          child: Text(AppLocalizations.of(context)!.restart),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
