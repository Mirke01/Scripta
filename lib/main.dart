import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scripta/sevices/auth/auth_service.dart';
import 'package:scripta/views/login_view.dart';
import 'package:scripta/views/register_view.dart';
import 'package:scripta/views/verify_email_view.dart';
import 'package:scripta/views/main_menu_view.dart';
import 'package:scripta/constants/routes.dart';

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
      future: AuthService.firebase().initiliaze(),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        return StreamBuilder<User?>(
          stream: FirebaseAuth.instance
              .authStateChanges(), // NOTE(optional): Unaprediti nas firebase layer da ima i ovu funkciju i tako eleminisati svaku direktnu komuniakciju izmedju UI koda i Firebas-a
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
