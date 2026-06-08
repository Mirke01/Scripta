import 'package:flutter/material.dart';
import 'package:scripta/common_functions/show_error_dialog.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/sevices/auth/auth_exceptions.dart';
import 'package:scripta/sevices/auth/auth_service.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  // miricV: TextEditingController sluzi za povezivanje UI-a i programske logike neke komponente
  // _email i _password su kontroleri u koje ce biti upisani stringovi za email i lozinku koje korisnik unese
  late final TextEditingController _email;
  late final TextEditingController _password;
  // prati da li je lozinka vidljiva
  bool _obscurePassword = true;

  @override
  void initState() {
    _email = TextEditingController();
    _password = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // miricV: Cilj ovog Scaffold-a jeste da vrati izgled registarske stranice, kao i da definise njenu funkcionalnost.
    // AppBar           -> Definise gornju traku ekrana sa lokalizovanim naslovom za registraciju.
    // Body             -> Sredisnji deo stranice koji sadrzi formu za registraciju novog korisnika.
    // SingleChildScrollView -> Omogucava skrolovanje ekrana i sprecava greske sa preklapanjem kada se tastatura podigne.
    // Card             -> Estetski izdvaja formu sa senkom i oblim ivicama na sredini ekrana.
    // Column           -> Vertikalno nize elemente forme i automatski ih siri celom dostupnom sirinom.
    // Text (Register)  -> Glavni naslov unutar kartice prilagodjen trenutno izabranom jeziku.
    // Email TextField  -> Polje sa ikonicom koverte u koje korisnik unosi svoj buduci email nalog.
    // Password TextField -> Polje za lozinku sa ikonicom katanca i mehanizmom za sakrivanje/prikazivanje teksta na klik oka.
    // ElevatedButton    -> Glavno dugme koje pokrece asinhroni Firebase proces kreiranja korisnika i slanja verifikacije.
    // TextButton       -> Pomocno dugme na dnu koje vraca vec registrovane korisnike nazad na ekran za prijavu.
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.register)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.register,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.createAccountToGetStarted,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _email,
                    enableSuggestions: false,
                    autocorrect: false,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.email,
                      prefixIcon: const Icon(Icons.email),
                      hintText: AppLocalizations.of(context)!.enterEmailHint,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _password,
                    obscureText: _obscurePassword,
                    enableSuggestions: false,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.password,
                      prefixIcon: const Icon(Icons.lock),
                      hintText: AppLocalizations.of(context)!.enterPasswordHint,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () async {
                        final email = _email.text;
                        final password = _password.text;
                        try {
                          await AuthService.firebase().createUser(
                            email: email,
                            password: password,
                          );
                          AuthService.firebase().sendEmailVerification();
                          if (context.mounted) {
                            Navigator.of(context).pushNamed(verifyEmailRoute);
                          }
                        } on WeakPasswordAuthException {
                          await showErrorDialog(
                            context,
                            AppLocalizations.of(context)!.errorWeakPassword,
                          );
                        } on EmailAlreadyInUseAuthException {
                          await showErrorDialog(
                            context,
                            AppLocalizations.of(
                              context,
                            )!.errorEmailAlreadyInUse,
                          );
                        } on InvalidEmailAuthException {
                          await showErrorDialog(
                            context,
                            AppLocalizations.of(context)!.errorInvalidEmail,
                          );
                        } on GenericAuthException {
                          await showErrorDialog(
                            context,
                            AppLocalizations.of(context)!.errorFailedToRegister,
                          );
                        }
                      },
                      child: Text(AppLocalizations.of(context)!.register),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).pushNamedAndRemoveUntil(loginRoute, (route) => false);
                    },
                    child: Text(
                      AppLocalizations.of(context)!.alreadyRegistered,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
