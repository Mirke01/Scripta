import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';

class FpTutorialView extends StatefulWidget {
  const FpTutorialView({super.key});

  @override
  State<FpTutorialView> createState() => _FpTutorialViewState();
}

class _FpTutorialViewState extends State<FpTutorialView> {
  @override
  void initState() {
    super.initState();

    // miricV: Pokrećemo dijalog odmah nakon što se frejm iscrta kako ne bi došlo do konflikta sa BuildContext-om
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showTutorialDialog();
    });
  }

  // miricV: Metoda koja kreira zaključani dijalog za izbor tutorijala
  void _showTutorialDialog() {
    showDialog(
      context: context,
      barrierDismissible:
          false, // miricV: Zaključava dijalog, korisnik mora kliknuti na dugme
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          child: AlertDialog(
            backgroundColor: Colors.grey.shade900,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Colors.orangeAccent, width: 1),
            ),
            title: const Text(
              'Princess Mechanics Tutorial',
              style: TextStyle(
                color: Colors.orangeAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            content: const Text(
              'Would you like to see a short tutorial to understand Princess Valeria\'s mind and mechanics?',
              style: TextStyle(color: Colors.white70),
            ),
            actions: [
              // Opcija NE: Prebacuje direktno na uvodnu scenu
              TextButton(
                onPressed: () {
                  // Prvo zatvaramo dijalog
                  Navigator.of(context).pop();
                  // Zatim idemo na Opening Scene (FP uvodnu scenu)
                  Navigator.of(
                    this.context,
                  ).pushReplacementNamed(fpOpeningSceneRoute);
                },
                child: const Text(
                  'NO',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Opcija DA: Zatvara dijalog i ostavlja korisnika na ovom (tutorijal) ekranu
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  // Zatvaramo samo dijalog, korisnik ostaje na FpTutorialView da uči mehanike
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'YES',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // miricV: Trenutno prazan view koji služi kao osnova za implementaciju tutorijala ako korisnik izabere "YES"
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Tutorial: Princess Valeria',
          style: TextStyle(color: Colors.orangeAccent),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.orangeAccent),
      ),
      body: const Center(
        child: Text(
          'Tutorial Content Placeholder',
          style: TextStyle(color: Colors.white54, fontSize: 16),
        ),
      ),
    );
  }
}
