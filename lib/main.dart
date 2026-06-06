import 'package:flutter/material.dart'; // Glavni dart paket
import 'package:firebase_core/firebase_core.dart'; // Paket koji omogucava rad sa Firebase serverom
import 'package:firebase_auth/firebase_auth.dart'; // Paket za autentifikaciju korisnika na Firebase server
import 'package:scripta/firebase_options.dart';
import 'package:scripta/views/login_view.dart'; // Fajl u kome se nalazi login stranica
import 'package:scripta/views/register_view.dart'; // Fajl u kome se nalazi registarska stranica
import 'package:scripta/views/verify_email_view.dart'; // Fajl u kome se nalazi stranica za verifikaciju email-a
import 'package:scripta/views/main_menu_view.dart'; // Fajl u kome se nalazi stranica koja predstavlja glavni meni aplikacije
import 'package:scripta/constants/routes.dart'; // Fajl u kome se nalaze putanje do stranica

// TODO: Dodati opcije jezika odmah na resitarskoj stranici?

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // miricV: Potrebno za hendlovanje asihronih poziva(npr. Firebase.InitializeApp())
  runApp(
    MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      // home: const RegisterView(),
      home: const HomePage(),
      routes: {
        loginRoute: (context) => const LoginView(),
        registerRoute: (context) => const RegisterView(),
        mainMenuRoute: (context) => const MainMenuView(),
        verifyEmailRoute: (context) => const VerifyEmailView(),
      },
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      ),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        return StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final user = snapshot.data;
            if (user == null) {
              return const LoginView();
            }

            if (user.emailVerified) {
              return const MainMenuView();
            }

            return const VerifyEmailView();
          },
        );
      },
    );
  }
}
