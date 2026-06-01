import 'package:firebase_core/firebase_core.dart'; // Glavni Firebase paket
import 'package:flutter/material.dart'; // Glavni dart paket
import 'package:firebase_auth/firebase_auth.dart'; // Firebase paket potreban za autentifikaciju korisnika
import 'firebase_options.dart'; // Forebase paket za inicijalizaciju korisnika

// TODO: Upitnik: Da li registarska stranica moze da bude u ovom fajlu ili da se pravi poseban fajl?
// TODO: Promeniti dizajn i izgled registarske stranice da bude privlacniji za oci
// TODO: Dodati opcije jezika odmah na resitarskoj stranici

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // miricV: Potrebno za hendlovanje asihronih poziva(npr. Firebase.InitializeApp())
  runApp(
    MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    ),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
      appBar: AppBar(title: const Text('Register Page')),
      body: FutureBuilder(
        // Nemoj graditi decu(chilldren) dok Firebase nije obavio svoj posao do kraja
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
                      // Pokupi tekst iz kontrolera i smesti ih u email i passwork proemnjive
                      final email = _email.text;
                      final password = _password.text;
                      // Metoda koja kreira korisnika uz pomoc lozinke i email-a na Firebase
                      final userCredential = await FirebaseAuth.instance
                          .createUserWithEmailAndPassword(
                            email: email,
                            password: password,
                          );
                      print(userCredential);
                    },
                    child: Text('Register'),
                  ),
                ],
              );
            default: // miricV: Ovo je za slucaj da je korisniku jako spora mreza/uredjaj, pa da vidi tekstualni prikaz da mu se ocitava registracija
              return Center(
                child: const Text('Loading...'),
              ); // TODO: Moze umesto onoga da bude progressBar neki
          }
        },
      ),
    );
  }
}
