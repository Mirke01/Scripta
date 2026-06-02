import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:scripta/firebase_options.dart';

// TODO: Promeniti dizajn i izgled login stranice da bude privlacniji za oci

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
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
    // Login    -> Kada je pritisnuto, user se sign in-uje sa Firebase serverom
    return Scaffold(
      appBar: AppBar(title: const Text('Login Page')),
      body: FutureBuilder(
        future: Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        ),
        builder: (context, asyncSnapshot) {
          switch (asyncSnapshot.connectionState) {
            case ConnectionState.done:
              return Column(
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
                      final email = _email.text;
                      final password = _password.text;
                      try {
                        final userCredential = await FirebaseAuth.instance
                            .signInWithEmailAndPassword(
                              email: email,
                              password: password,
                            );
                        print(userCredential);
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'user-not-found') {
                          print('Invalid Credential');
                        } else if (e.code == 'wrong-password') {
                          print("Wrong passsword");
                        }
                      }
                    },
                    child: Text('Login'),
                  ),
                ],
              );
            default: // miricV: Ovo je za slucaj da je korisniku jako spora mreza/uredjaj, pa da vidi tekstualni prikaz da mu se ocitava registracija
              return Center(
                child: const Text('Loading...'),
              ); // TODO: Moze umesto ovoga da bude progressBar neki
          }
        },
      ),
    );
  }
}
