import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/sevices/auth/auth_exceptions.dart';
import 'package:scripta/sevices/auth/auth_provider.dart';
import 'package:scripta/sevices/auth/auth_service.dart';
import 'package:scripta/sevices/auth/auth_user.dart';
import 'package:scripta/views/login_view.dart';
import 'package:scripta/views/register_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeAuthProvider implements AuthProvider {
  AuthUser? _user;
  bool googleSignInCalled = false;
  bool googleCancelled = false;
  String? lastResetEmail;
  Exception? errorToThrow;

  @override
  AuthUser? get currentUser => _user;

  @override
  Future<void> initiliaze() async {}

  @override
  Future<AuthUser> logIn({
    required String email,
    required String password,
  }) async {
    if (errorToThrow != null) throw errorToThrow!;
    _user = AuthUser(id: 'uid-email', email: email, isEmailVerified: false);
    return _user!;
  }

  @override
  Future<AuthUser?> logInWithGoogle() async {
    googleSignInCalled = true;
    if (errorToThrow != null) throw errorToThrow!;
    if (googleCancelled) return null;
    _user = const AuthUser(
      id: 'uid-google',
      email: 'player@gmail.com',
      displayName: 'Player',
      isEmailVerified: true,
      isGoogleUser: true,
    );
    return _user;
  }

  @override
  Future<AuthUser> createUser({
    required String email,
    required String password,
  }) async {
    if (errorToThrow != null) throw errorToThrow!;
    _user = AuthUser(id: 'uid-new', email: email, isEmailVerified: false);
    return _user!;
  }

  @override
  Future<void> sendPasswordReset({required String email}) async {
    if (errorToThrow != null) throw errorToThrow!;
    lastResetEmail = email;
  }

  @override
  Future<void> logOut() async {
    _user = null;
  }

  @override
  Future<void> sendEmailVerification() async {}
}

Widget _buildAuthTestApp({
  required Widget home,
  required AuthService authService,
}) {
  return MaterialApp(
    locale: const Locale('sr'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    routes: {
      loginRoute: (_) => LoginView(authService: authService),
      registerRoute: (_) => RegisterView(authService: authService),
      mainMenuRoute: (_) => const Scaffold(body: Text('MAIN_MENU_REACHED')),
    },
    home: home,
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'selected_language_code': 'sr'});
  });

  testWidgets('LoginView signs in with Google and navigates to MainMenu', (
    tester,
  ) async {
    final provider = FakeAuthProvider();
    final service = AuthService(provider);

    await tester.pumpWidget(
      _buildAuthTestApp(
        home: LoginView(authService: service),
        authService: service,
      ),
    );
    await tester.pumpAndSettle();

    final googleButton = find.text('Brzi ulaz uz Google nalog');
    await tester.ensureVisible(googleButton);
    await tester.tap(googleButton);
    await tester.pumpAndSettle();

    expect(provider.googleSignInCalled, isTrue);
    expect(find.text('MAIN_MENU_REACHED'), findsOneWidget);
  });

  testWidgets('LoginView sends password reset email via dialog', (
    tester,
  ) async {
    final provider = FakeAuthProvider();
    final service = AuthService(provider);

    await tester.pumpWidget(
      _buildAuthTestApp(
        home: LoginView(authService: service),
        authService: service,
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'test@scripta.app');
    await tester.tap(find.text('Zaboravili ste lozinku?'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pošalji link'));
    await tester.pumpAndSettle();

    expect(provider.lastResetEmail, 'test@scripta.app');
    expect(
      find.text('Link za promenu lozinke je poslat na vašu e-poštu.'),
      findsOneWidget,
    );
  });

  testWidgets('RegisterView blocks mismatched passwords and registers valid user', (
    tester,
  ) async {
    final provider = FakeAuthProvider();
    final service = AuthService(provider);

    await tester.pumpWidget(
      _buildAuthTestApp(
        home: RegisterView(authService: service),
        authService: service,
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'valerija@scripta.app');
    await tester.enterText(fields.at(1), 'tajna1234!');
    await tester.pump();
    expect(find.text('Lomača'), findsOneWidget);

    await tester.enterText(fields.at(2), 'pogresna123');

    final registerButton = find.widgetWithText(ElevatedButton, 'Registracija');
    await tester.ensureVisible(registerButton);
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    expect(find.text('Lozinke se ne poklapaju.'), findsOneWidget);
    await tester.tap(find.text('U redu'));
    await tester.pumpAndSettle();

    await tester.enterText(fields.at(2), 'tajna1234!');
    await tester.ensureVisible(registerButton);
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    expect(find.text('MAIN_MENU_REACHED'), findsOneWidget);
  });

  testWidgets('LoginView shows localized error on wrong credentials', (
    tester,
  ) async {
    final provider = FakeAuthProvider()
      ..errorToThrow = WrongPasswordAuthException();
    final service = AuthService(provider);

    await tester.pumpWidget(
      _buildAuthTestApp(
        home: LoginView(authService: service),
        authService: service,
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'agent@scripta.app');
    await tester.enterText(fields.at(1), 'badpass');

    final loginButton = find.widgetWithText(ElevatedButton, 'Prijava');
    await tester.ensureVisible(loginButton);
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    expect(find.text('Pogrešni podaci za prijavu!'), findsOneWidget);
  });
}
