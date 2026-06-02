import 'package:flutter/material.dart'; // Glavni dart paket
import 'package:scripta/views/login_view.dart'; // Fajl u kome se nalazi login stranica
import 'package:scripta/views/register_view.dart'; // Fajl u kome se nalazi registarska stranica

// TODO: Dodati opcije jezika odmah na resitarskoj stranici

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // miricV: Potrebno za hendlovanje asihronih poziva(npr. Firebase.InitializeApp())
  runApp(
    MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      // home: const RegisterView(),
      home: const LoginView(),
    ),
  );
}
