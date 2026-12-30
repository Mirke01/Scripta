import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:scripta/sevices/auth/auth_service.dart';
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/models/game_state.dart';
import 'package:scripta/models/narrative_history_localizer.dart';
import 'package:scripta/sevices/local_storage_service.dart'; // Uvezen lokalni keš servis
import 'package:scripta/views/chapter_select_view.dart';
import 'package:scripta/views/fp_chapter1_views/fp_scene1_view.dart';
import 'package:scripta/views/fp_chapter1_views/fp_tutorial_view.dart';
import 'package:scripta/views/fp_chapter1_views/fp_oppening_scene_view.dart';
import 'package:scripta/views/login_view.dart';
import 'package:scripta/views/register_view.dart';
import 'package:scripta/views/verify_email_view.dart';
import 'package:scripta/views/main_menu_view.dart';
import 'package:scripta/views/mp_chapter1_views/intro_scene_view.dart';
import 'package:scripta/views/mp_chapter1_views/mp_travel_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_five_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_four_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_one_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_seven_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_eight_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_six_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_three_view.dart';
import 'package:scripta/views/mp_chapter1_views/scene_two_view.dart';
import 'package:scripta/constants/routes.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  // Inicilazijacije:
  WidgetsFlutterBinding.ensureInitialized();
  await NarrativeHistoryLocalizer.ensureInitialized();
  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS)) {
    await MobileAds.instance.initialize();
  }
  runApp(const MainApp()); // Pokrećemo MainApp koji drži stanje jezika
}

// MainApp klasa koja:
//  1. Poseduje metodu koja omogucava potomcima u stablu da pristupe stanju i promene jezik
//  2. Vrsi razne "konfiguracije" cele aplikacije(npr. potporu za jezike)
//  3. Pokrece build metodu klase Scripta
class MainApp extends StatefulWidget {
  const MainApp({super.key});

  static void setLocale(BuildContext context, Locale newLocale) {
    _MainAppState? state = context.findAncestorStateOfType<_MainAppState>();
    state?.changeLocale(newLocale);
  }

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  Locale? _locale; // Kada je null, Flutter koristi sistemski jezik uređaja
  bool _isLoadingLanguage = true;

  @override
  void initState() {
    super.initState();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final savedLocale = await LocalStorageService.getCachedLocale();
    setState(() {
      _locale = savedLocale;
      _isLoadingLanguage = false;
    });
  }

  void changeLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
    LocalStorageService.cacheLocale(locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingLanguage) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: Color(0xFF050404),
          body: Center(
            child: CircularProgressIndicator(color: Color(0xFFE8771A)),
          ),
        ),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations
          .supportedLocales, // Koristi automatski generisane lokale iz ARB fajlova
      routes: {
        loginRoute: (context) => const LoginView(),
        registerRoute: (context) => const RegisterView(),
        mainMenuRoute: (context) => const MainMenuView(),
        verifyEmailRoute: (context) => const VerifyEmailView(),
        introSceneRoute: (context) => const IntroSceneView(),
        sceneOneRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return SceneOneView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        sceneTwoRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return SceneTwoView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        sceneThreeRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return SceneThreeView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        sceneFourRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return SceneFourView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        sceneFiveRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return SceneFiveView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        sceneSixRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return SceneSixView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        sceneSevenRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return SceneSevenView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        sceneEightRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return SceneEightView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        mpTravelRoute: (context) {
          final snapshot = _snapshotFromRoute(context);
          return MpTravelView(
            initialGameState: snapshot?.gameState ?? const GameState.initial(),
          );
        },
        chapterSelectRoute: (context) => const ChapterSelectView(),
        fpTutorialRoute: (context) => const FpTutorialView(),
        fpOpeningSceneRoute: (context) => const FpOppeningSceneView(),
        fpScene1View: (context) => const FpScene1View(),
      },
      home: const Scripta(),
    );
  }
}

GameSaveSnapshot? _snapshotFromRoute(BuildContext context) {
  final arguments = ModalRoute.of(context)?.settings.arguments;
  if (arguments is GameSaveSnapshot) {
    return arguments;
  }
  return null;
}

// Scripta klasa:
//  1. Inicijalizuje aplikaciju na Firebase server
//  2. Odlucuje da li korisniku da prikaze LoginView, MainMenuVied ili VerifyEmailView
//    2.1 Dok neki od 3 View-a nije ucitan, prikazuje ocitavajuci bar(simbolizuje loading...)
class Scripta extends StatelessWidget {
  const Scripta({super.key});

  Widget _buildLoadingScaffold() {
    return const Scaffold(
      backgroundColor: Color(0xFF070504),
      body: Center(
        child: CircularProgressIndicator(color: Color(0xFFE8771A)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: AuthService.firebase().initiliaze(),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState != ConnectionState.done) {
          return _buildLoadingScaffold();
        }

        return StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildLoadingScaffold();
            }

            final user = snapshot.data;
            if (user == null) {
              return const LoginView();
            }

            return const MainMenuView();
          },
        );
      },
    );
  }
}
