// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:scripta/common_functions/show_error_dialog.dart';
import 'package:scripta/common_functions/show_language_dialog.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/sevices/auth/auth_exceptions.dart';
import 'package:scripta/sevices/auth/auth_service.dart';
import 'package:scripta/sevices/language_storage_service.dart'; // Uvezen servis za proveru lokalne memorije

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final TextEditingController _email;
  late final TextEditingController _password;
  // prati da li je lozinka vidljiva
  bool _obscurePassword = true;

  @override
  void initState() {
    _email = TextEditingController();
    _password = TextEditingController();
    super.initState();

    // miricV: Nakon što se LoginView bezbedno iscrta, proveravamo lokalni storage.
    // Ako korisnik vec ima sacuvan jezik od ranije, necemo ga ponovo pitati.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLanguagePreference();
    });
  }

  // miricV: Pomocna asinhrona metoda koja proverava postojanje kesiranog jezika
  Future<void> _checkLanguagePreference() async {
    final savedLocale = await LanguageStorageService.getCachedLocale();
    if (savedLocale == null && mounted) {
      // Ako u uredjaju ne postoji upisan jezik (prvo pokretanje ikada), otvaramo dijalog za izbor
      showLanguageDialog(context);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  // miricV: Cilj ovog Scaffold-a jeste da vrati izgled login stranice, kao i da definise njenu funkcionalnost.
  // AppBar           -> Definise gornju traku ekrana sa lokalizovanim naslovom za prijavu.
  // Body             -> Sredisnji deo stranice koji sadrži formu za prijavu.
  // SingleChildScrollView -> Omogucava skrolovanje ekrana ukoliko se tastatura podigne, sprecavajući overflow greske.
  // Card             -> Vizuelno izoluje formu pomocu senke i zaobljenih ivica radi lepseg korisnickog iskustva.
  // Column           -> Vertikalno poravnava elemente unutar kartice i siri ih celom sirinom ekrana.
  // Text (Login)     -> Glavni naslov unutar kartice koji jasno stavlja do znanja korisniku gde se nalazi.
  // Email TextField  -> Tekstualno polje sa ikonicom koverte u koje korisnik unosi svoj email.
  // Password TextField -> Polje sa ikonicom katanca za lozinku, koje podrzava sakrivanje i prikazivanje teksta na klik ikonice oka.
  // ElevatedButton    -> Glavno dugme koje pokrece asinhroni Firebase proces prijave i proverava verifikaciju email-a.
  // TextButton       -> Pomocno dugme na dnu koje preusmerava neregistrovane korisnike na stranicu za registraciju.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.login)),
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
                    AppLocalizations.of(context)!.login,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.signInToContinue,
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
                          await AuthService.firebase().logIn(
                            email: email,
                            password: password,
                          );
                          final user = AuthService.firebase().currentUser;
                          if (user?.isEmailVerified ?? false) {
                            if (context.mounted) {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                mainMenuRoute,
                                (route) => false,
                              );
                            }
                          } else {
                            if (context.mounted) {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                verifyEmailRoute,
                                (route) => false,
                              );
                            }
                          }
                        } on UserNotFoundAuthException {
                          await showErrorDialog(
                            context,
                            AppLocalizations.of(context)!.errorUserNotFound,
                          );
                        } on WrongPasswordAuthException {
                          await showErrorDialog(
                            context,
                            AppLocalizations.of(context)!.errorWrongCredentials,
                          );
                        } on GenericAuthException {
                          await showErrorDialog(
                            context,
                            AppLocalizations.of(context)!.errorAuthError,
                          );
                        }
                      },
                      child: Text(AppLocalizations.of(context)!.login),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        registerRoute,
                        (route) => false,
                      );
                    },
                    child: Text(AppLocalizations.of(context)!.notRegisteredYet),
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
