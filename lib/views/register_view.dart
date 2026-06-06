import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/common_functions/showErrorDialog.dart';

// TODO: Promeniti dizajn i izgled registarske stranice da bude privlacniji za oci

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
    // miricV: Cilj ovog Scaffold-a jeste da vrati izgled registarske stranice, kao i da definise njenu funkcionalnost
    // AppBar   -> Definise naslov i eventualno gornje delove stranice
    // Body     -> Sredisnji deo stranice. U njemu ce biti registar i lgoin dugme:
    // Email    -> Text polje u koje korisnik unosi email
    // Password -> Text polje u koje korisnik unosi svoju lozinku
    // Register -> Kada je pritisnuto, user se registruje na firebase server
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Column(
        children: [
          TextField(
            controller: _email,
            enableSuggestions: false,
            autocorrect: false,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              hintText: 'Enter your email here',
            ),
          ),
          TextField(
            controller: _password,
            obscureText: true,
            enableSuggestions: false,
            autocorrect: false,
            decoration: const InputDecoration(
              hintText: 'Enter your password here',
            ),
          ),
          TextButton(
            onPressed: () async {
              // Pokupi tekst iz kontrolera i smesti ih u email i passwork proemnjive
              final email = _email.text;
              final password = _password.text;
              // Metoda koja kreira korisnika uz pomoc lozinke i email-a na Firebase
              try {
                await FirebaseAuth.instance.createUserWithEmailAndPassword(
                  email: email,
                  password: password,
                );
                final user = FirebaseAuth.instance.currentUser;
                user?.sendEmailVerification();
                Navigator.of(context).pushNamed(verifyEmailRoute);
              } on FirebaseAuthException catch (e) {
                if (e.code == 'weak-password') {
                  await showErrorDialog(context, 'Weak Password');
                } else if (e.code == 'email-already-in-use') {
                  await showErrorDialog(context, 'Email already in use');
                } else if (e.code == 'invalid-email') {
                  await showErrorDialog(context, 'This is an invalid email');
                } else {
                  await showErrorDialog(context, 'Error: ${e.code}');
                }
              } catch (e) {
                await showErrorDialog(context, e.toString());
              }
            },
            child: Text('Register'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(loginRoute, (route) => false);
            },
            child: const Text('Already registered? Login here'),
          ),
        ],
      ),
    );
  }
}
