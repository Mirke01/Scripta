import 'package:flutter/material.dart'; // Uvezi generisanu lokalizaciju
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/models/chapter_item.dart';
import 'package:scripta/sevices/local_storage_service.dart';

class ChapterSelectView extends StatefulWidget {
  const ChapterSelectView({super.key});

  @override
  State<ChapterSelectView> createState() => _ChapterSelectViewState();
}

class _ChapterSelectViewState extends State<ChapterSelectView> {
  late List<ChapterItem> _chapters;
  bool _isLoading = true; // loading indikator dok telefon čita sa fleš memorije

  @override
  void initState() {
    super.initState();
    // 1. Definiši osnovne (podrazumevane) podatke o poglavljima
    _chapters = [
      const ChapterItem(
        id: 'mp_ch1',
        title:
            '', // Prevodiće se dinamički u build-u preko ID-ja kako bi podržao lokalizaciju
        protagonist: ProtagonistType.male,
        imageAsset: 'assets/images/chapters/mp_ch1.png',
        route: introSceneRoute, // Podrazumevana ruta ako nema save-a
        currentProgress: 0.0,
      ),
      const ChapterItem(
        id: 'fp_ch1',
        title:
            '', // Prevodiće se dinamički u build-u preko ID-ja kako bi podržao lokalizaciju
        protagonist: ProtagonistType.female,
        imageAsset: 'assets/images/chapters/fp_ch1.png',
        route: fpTutorialRoute, // Podrazumevana ruta ako nema save-a
        currentProgress: 0.0,
      ),
    ];

    // 2. Pokrećemo asinhrono osvežavanje liste iz memorije telefona
    _loadChaptersProgressAndRoutes();
  }

  // miricV: Ključna metoda koja presreće podrazumevane rute i procente i menja ih pravim podacima iz SharedPreferences-a
  Future<void> _loadChaptersProgressAndRoutes() async {
    // miricV: Metode za testiranje:
    /*await LocalStorageService.saveChapterRoute(
      'mp_ch1',
      sceneOneRoute,
    ); 
    await LocalStorageService.saveChapterProgress('mp_ch1', 0.35); // 35%
    */
    List<ChapterItem> updatedChapters = [];

    for (var chapter in _chapters) {
      // Čitamo iz Local Storage servisa
      final savedRoute = await LocalStorageService.getChapterRoute(chapter.id);
      final savedProgress = await LocalStorageService.getChapterProgress(
        chapter.id,
      );

      // miricV: Pomoću copyWith metode menjamo samo ono što se promenilo u memoriji
      updatedChapters.add(
        chapter.copyWith(
          route:
              savedRoute ??
              chapter.route, // Ako ima save rute uzmi nju, inače ostaje početna
          currentProgress: savedProgress,
          hasSavedGame: savedRoute != null,
        ),
      );
    }

    // Kada se sve učita, osvežavamo state aplikacije
    setState(() {
      _chapters = updatedChapters;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Inicijalizacija lokalizacijskog objekta za dinamičke prevode
    final localizations = AppLocalizations.of(context)!;

    // miricV: Cilj ovog Scaffold-a jeste da vrati izgled stranice za izbor poglavlja i da mu omoguci da klikom na odredjeno poglavlje,
    //          zapocne odredjeni deo igrice.
    // _isLoading        -> Prikazuje kruzni indikator dok se podaci o progresu i ruti ucitavaju iz memorije telefona.
    // GridView.builder -> Kreira mrezu postera (2 u redu) koji se prilagodjavaju sirini kartice.
    // InkWell          -> Omogucava klik na poster sa prelepim vizuelnim efektom (ripple).
    // ClipRRect        -> Sece ivice postera kako bi slike i gradijenti imali moderne zaobljene coskove.
    // Container (Decoration) -> Pravi gradijent od providne ka crnoj boji na dnu postera da bi se tekst jasno video.
    // LinearProgressIndicator -> Prikazuje procenat predjenog poglavlja na samom dnu svakog postera.
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.orangeAccent),
        title: Text(
          localizations.chapterSelectTitle, // Lokalizovano preko ARB ključa
          style: const TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.w700,
            shadows: [
              Shadow(
                blurRadius: 6.0,
                color: Colors.black54,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/scripta_logo.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Opacity(
                      opacity: 0.08,
                      child: FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'LOGO PLACEHOLDER',
                          style: TextStyle(
                            fontSize: 120,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                color: Colors.black.withValues(alpha: 0.55),
                elevation: 4,
                margin: const EdgeInsets.only(
                  top: 100,
                  left: 16,
                  right: 16,
                  bottom: 16,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Ako se podaci ucitavaju sa flesa prikazujemo loader, u suprotnom rendersujemo grid
                      if (_isLoading)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 40),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Colors.orangeAccent,
                            ),
                          ),
                        )
                      else
                        // Grid sa posterima poglavlja
                        Flexible(
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const ClampingScrollPhysics(),
                            itemCount: _chapters.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2, // 2 postera u redu
                                  crossAxisSpacing: 12, // Razmak levo-desno
                                  mainAxisSpacing: 12, // Razmak gore-dole
                                  childAspectRatio:
                                      0.75, // Odnos sirine i visine postera (vertikalni pravougaonik)
                                ),
                            itemBuilder: (context, index) {
                              final chapter = _chapters[index];
                              final isMale =
                                  chapter.protagonist == ProtagonistType.male;

                              // Dinamički dohvatamo lokalizovani naslov na osnovu jedinstvenog ID-ja poglavlja
                              final localizedTitle = _getLocalizedTitle(
                                context,
                                chapter.id,
                              );

                              return InkWell(
                                onTap: () {
                                  // miricV: Idemo na odgovarajuci view u zavisnosti od izabranog chaptera
                                  Navigator.of(context).pushNamed(
                                    chapter.route,
                                    arguments: chapter.hasSavedGame,
                                  );
                                },
                                borderRadius: BorderRadius.circular(12),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Stack(
                                    children: [
                                      // 1. Pozadinska slika postera
                                      Positioned.fill(
                                        child: Image.asset(
                                          chapter.imageAsset,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return Container(
                                                  color: isMale
                                                      ? Colors.blueGrey.shade900
                                                      : Colors.purple.shade900,
                                                  child: const Icon(
                                                    Icons.image,
                                                    color: Colors.white30,
                                                    size: 40,
                                                  ),
                                                );
                                              },
                                        ),
                                      ),
                                      // 2. Tamni gradijent overlay na dnu radi citljivosti teksta
                                      Positioned.fill(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              colors: [
                                                Colors.transparent,
                                                Colors.black.withValues(
                                                  alpha: 0.8,
                                                ),
                                              ],
                                              stops: const [0.6, 1.0],
                                            ),
                                          ),
                                        ),
                                      ),
                                      // 3. Oznaka protagoniste u gornjem levom uglu (MP / FP)
                                      Positioned(
                                        top: 8,
                                        left: 8,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isMale
                                                ? Colors.blue.withValues(
                                                    alpha: 0.8,
                                                  )
                                                : Colors.pink.withValues(
                                                    alpha: 0.8,
                                                  ),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: Text(
                                            isMale ? 'MP' : 'FP',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // 4. Tekstualni sadrzaj i progress bar na dnu
                                      Positioned(
                                        left: 8,
                                        right: 8,
                                        bottom: 12,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              localizedTitle, // Prosleđujemo lokalizovani naslov umesto statičnog chapter.title
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 6),
                                            // miricV: Progress bar indicator integrisan na dno svakog postera
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              child: LinearProgressIndicator(
                                                value: chapter.currentProgress,
                                                backgroundColor: Colors.white24,
                                                valueColor:
                                                    const AlwaysStoppedAnimation<
                                                      Color
                                                    >(Colors.orangeAccent),
                                                minHeight: 4,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 20),
                      // miricV: Dugme za povratak na dnu kartice
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back),
                        label: Text(
                          localizations
                              .backToMenuButton, // Lokalizovano preko ARB ključa
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Pomoćna metoda za dinamičko mapiranje lokalizovanih naslova poglavlja preko njihovog ID-ja
  String _getLocalizedTitle(BuildContext context, String chapterId) {
    final localizations = AppLocalizations.of(context)!;
    switch (chapterId) {
      case 'mp_ch1':
        return localizations.chapterMpCh1Title;
      case 'fp_ch1':
        return localizations.chapterFpCh1Title;
      default:
        return '';
    }
  }
}
