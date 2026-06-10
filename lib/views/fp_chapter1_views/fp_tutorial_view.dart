import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/models/journal_sheet.dart';

class FpTutorialView extends StatefulWidget {
  const FpTutorialView({super.key});

  @override
  State<FpTutorialView> createState() => _FpTutorialViewState();
}

class _FpTutorialViewState extends State<FpTutorialView>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;

  // Mock početni statovi za Valeriju koji prate naraciju
  int _poi = 30;
  int _ind = 50;
  int _cun = 40;
  int _sig = 20;

  double _captainLoyalty = 0.15;
  bool _journalOpened = false;

  late final AnimationController _arrowController;
  late final Animation<double> _arrowOpacity;
  late final Animation<double> _arrowScale;

  @override
  void initState() {
    super.initState();

    _arrowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..repeat(reverse: true);

    _arrowOpacity = Tween<double>(begin: 0.25, end: 1.0).animate(
      CurvedAnimation(parent: _arrowController, curve: Curves.easeInOut),
    );

    _arrowScale = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _arrowController, curve: Curves.easeInOut),
    );

    // Pokreće zaključani dijalog odmah nakon što se frejm iscrta
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showTutorialDialog();
    });
  }

  @override
  void dispose() {
    _arrowController.dispose();
    super.dispose();
  }

  // Zaključani dijalog koji forsira igrača na izbor i ne može se zaobići klikom sa strane
  void _showTutorialDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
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
              'Would you like to see a short tutorial to understand Princess Valeria\'s radical mind and court mechanics?',
              style: TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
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
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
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

  // Poziv eksterne globalne funkcije umesto starog masivnog koda
  void _wrapperOpenJournal() {
    // Kapetan garde -> Valerijin početni utisak(Primer za tutorij)
    final String captainValeriaComment =
        "This is the Captain of the Guard. A stern man, completely bound by duty and custom... yet, there is something about the rigid way he holds his line that I secretively admire. I must be careful not to show it.";

    showGameJournal(
      context: context,
      poi: _poi,
      ind: _ind,
      cun: _cun,
      sig: _sig,
      captainLoyalty: _captainLoyalty,
      captainDescription: captainValeriaComment,
      onClose: () {
        // Ako smo na poslednjem koraku, beležimo da je uslov ispunjen i osvežavamo UI
        if (_currentStep == _tutorialTexts.length - 1) {
          setState(() {
            _journalOpened = true;
          });
        }
      },
    );
  }

  // Tekst tutorijala
  List<String> get _tutorialTexts => [
    'Welcome. I am Princess Valeria. If you are to help me navigate the treacherous waters of this court and complete my campaign, you must first understand the rules I forced myself to play by.',
    'In my world, every choice you make ripples through the shadows. Every decision bears consequences—some will be clear and visible to your eyes, while others remain completely hidden, moving pieces on the board without your knowledge.',
    'Look at my core attributes. First is Poise (POI), my public mask and courtly composure. Guard it with your life. If my POI drops too low, my mask shatters, the court exposes my treason, and it is an absolute Game Over—forcing you to reload your last save.',
    'Then we have Individuality (IND), the measure of my free will, and Cunning (CUN), my sharpest weapon for strategic deceit. Keeping IND and CUN high is vital, as a high score in these attributes will unlock unique choices and hidden scenes that would otherwise remain closed to you.',
    'But remember the invisible threat: Suspicion (SIG). It is the court\'s silent metric of distrust. As SIG climbs higher, the nobility whispers, guards watch closer, and certain opportunities will vanish from your grasp. Do not let them peer behind my mask.',
    'I cannot break these chains alone. To light the sparks of a new dawn and tear down this old, decaying regime, I must interact with multiple key characters. To gain their allegiance, their Loyalty must pass a certain threshold; otherwise, they will refuse to stand by my side when the final hour of our rebellion strikes.',
    'However, you must be extremely careful. Whispering my radical ideas in public or reckless places will expose those who listen, directly altering the fate of these people and putting their lives in grave danger.',
    'Take the Captain of the Guard, for instance. A stern man, bound by duty. By exposing the court\'s corruption, his loyalty just shifted from 15% to 45%. Let us examine this change together.',
    'Look at the top right corner of your screen now. Follow the orange arrow and tap on the Journal icon to inspect my current stats and witness his progress. Click on any atribute in the journal to get more information.',
  ];

  void _nextStep() {
    if (_currentStep < _tutorialTexts.length - 1) {
      setState(() {
        _currentStep++;
        // Simulacija promena vrednosti statova tokom čitanja priče
        if (_currentStep == 1) {
          _poi += 10;
        } else if (_currentStep == 3) {
          _cun += 15;
        } else if (_currentStep == 4) {
          _sig += 10;
        } else if (_currentStep == 7) {
          _captainLoyalty = 0.45;
          _poi += 5;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // miricV: Cilj ovog Scaffold-a jeste da vrati izgled i strukturu ekrana za tutorijal
    // AppBar          -> Definise gornju traku ekrana sa naslovom i ikonicom za otvaranje Dnevnika (Journal) u desnom uglu.
    // Body (Stack)     -> Omogucava slaganje elemenata u slojevima: pozadinska tekstura, glavni tekst i navigaciona strelica iznad svega.
    // Positioned.fill  -> Razvlaci suptilni logo aplikacije preko cele pozadine radi postizanja mracne RPG atmosfere.
    // SafeArea         -> Osigurava da se tekstualni sadrzaj i kontrole ne preklapaju sa notch-om ili sistemskim trakama telefona.
    // Container        -> Predstavlja masivni, tezi boks sa dubokom crnom bojom i narandzastom ivicom koji jasno izdvaja tekst od pozadine.
    // SingleChildScrollView -> Spasava ekran od pucanja i omogucava skrolovanje monologa na manjim uredjajima.
    // AnimatedSwitcher -> Kreira glatku i suptilnu fade-in animaciju pri svakoj smeni teksta princeze Valerije.
    // Row (Donji deo)  -> Horizontalno poravnava tekstualni brojac trenutnog koraka sa glavnim akcionim dugmetom na dnu ekrana.
    // ElevatedButton (continue)   -> Glavno dugme 'Continue' koje prebacuje korake monologa i simulira dinamicku promenu statova u
    //                                 pozadini.
    // ElevatedButton (Back) -> Dugme koje omogucava korisniku da se vrati unazad i ponovo procita stari deo tutorijala
    // Text (Tap Journal) -> Zamena za dugme na poslednjem koraku koja obavestava igraca da je kontrola prebacena na Dnevnik.
    // Positioned (Arrow) -> Dinamicki iscrtava narandzastu strelicu na poslednjem koraku koja upire na gore direktno u ikonicu Dnevnika.
    return Scaffold(
      backgroundColor: Colors.black, // Pozadina ekrana ostaje potpuno crna
      appBar: AppBar(
        title: const Text(
          'Princess Valeria',
          style: TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            fontSize: 16,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading:
            false, // Onemogućava sistemsko back dugme u appBaru
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(
                Icons.menu_book,
                color: Colors.orangeAccent,
                size: 28,
              ),
              onPressed: _wrapperOpenJournal,
              tooltip: 'Open Journal',
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Suptilni logo u pozadini
          Positioned.fill(
            child: Opacity(
              opacity: 0.02,
              child: Image.asset(
                'assets/images/scripta_logo.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 24.0,
                    ),
                    child: Center(
                      // miricV: Robusniji, teži crni boks sa finim okvirom koji vizuelno odvaja tekst od crne pozadine
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24.0),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF121212,
                          ), // Izrazito drugačija, teža crna boja
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.orangeAccent.withValues(alpha: 0.25),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.6),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: SingleChildScrollView(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            child: Text(
                              _tutorialTexts[_currentStep],
                              key: ValueKey<int>(_currentStep),
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 17,
                                height: 1.6,
                                fontStyle: FontStyle.italic,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // miricV: Navigacioni red na dnu
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_currentStep + 1} / ${_tutorialTexts.length}',
                        style: const TextStyle(
                          color: Colors.white30,
                          fontSize: 12,
                        ),
                      ),
                      // Continue dugme; Sakrij dugme na poslednjem koraku i nateraj korisnika da otvori dnevnik
                      if (_currentStep < _tutorialTexts.length - 1)
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: _nextStep,
                          child: const Text(
                            'CONTINUE',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        )
                      else if (_journalOpened)
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            // miricV: Tek sada, svesnim klikom na dugme, igračka prelazi na uvodnu scenu
                            Navigator.of(
                              context,
                            ).pushReplacementNamed(fpOpeningSceneRoute);
                          },
                          child: const Text(
                            'FINISH TUTORIAL',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        )
                      else
                        const Text(
                          'TAP THE JOURNAL TO CONTINUE',
                          style: TextStyle(
                            color: Colors.orangeAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                        ),
                      // Back Dugme: Sakrij ga na prvom i poslednje tutorijal stepu
                      if (_currentStep != 0 &&
                          _currentStep < _tutorialTexts.length - 1)
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              _currentStep--;
                            });
                          },
                          child: const Text(
                            'BACK',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Narandžasta strelica koja upire u dnevnik kada se stigne do poslednjeg koraka objašnjenja
          if (_currentStep == _tutorialTexts.length - 1)
            Positioned(
              top: kToolbarHeight - 60,
              right: 8,
              child: FadeTransition(
                opacity: _arrowOpacity,
                child: ScaleTransition(
                  scale: _arrowScale,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_upward,
                        color: Colors.orangeAccent,
                        size: 60,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'OPEN HERE',
                        style: TextStyle(
                          color: Colors.orangeAccent,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
