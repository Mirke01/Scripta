import 'package:firebase_auth/firebase_auth.dart'
    show
        FirebaseAuth,
        FirebaseAuthException,
        GoogleAuthProvider,
        OAuthCredential,
        Persistence;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:scripta/firebase_options.dart';
import 'package:scripta/sevices/auth/auth_exceptions.dart';
import 'package:scripta/sevices/auth/auth_provider.dart';
import 'package:scripta/sevices/auth/auth_user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseAuthProvider implements AuthProvider {
  static const explicitlyLoggedOutKey = 'auth_explicitly_logged_out';

  final FirebaseAuth? _injectedAuth;
  final GoogleSignIn? _injectedGoogleSignIn;
  final bool _isWeb;

  FirebaseAuthProvider({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
    bool? isWeb,
  }) : _injectedAuth = firebaseAuth,
       _injectedGoogleSignIn = googleSignIn,
       _isWeb = isWeb ?? kIsWeb;

  FirebaseAuth get _auth => _injectedAuth ?? FirebaseAuth.instance;
  GoogleSignIn get _googleSignIn => _injectedGoogleSignIn ?? GoogleSignIn();

  Future<void> _setExplicitlyLoggedOut(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(explicitlyLoggedOutKey, value);
    } catch (_) {}
  }

  Exception _mapFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return UserNotFoundAuthException();
      case 'wrong-password':
      case 'invalid-credential':
        return WrongPasswordAuthException();
      case 'weak-password':
        return WeakPasswordAuthException();
      case 'email-already-in-use':
        return EmailAlreadyInUseAuthException();
      case 'invalid-email':
        return InvalidEmailAuthException();
      case 'user-disabled':
        return UserDisabledAuthException();
      case 'account-exists-with-different-credential':
        return AccountExistsWithDifferentCredentialAuthException();
      case 'too-many-requests':
        return TooManyRequestsAuthException();
      case 'network-request-failed':
        return NetworkRequestFailedAuthException();
      default:
        return GenericAuthException();
    }
  }

  @override
  Future<AuthUser> createUser({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await _setExplicitlyLoggedOut(false);
      final user = currentUser;
      if (user != null) {
        return user;
      }
      throw UserNotLoggedInAuthException();
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } on UserNotLoggedInAuthException {
      rethrow;
    } catch (_) {
      throw GenericAuthException();
    }
  }

  @override
  AuthUser? get currentUser {
    final user = _auth.currentUser;
    if (user != null) {
      return AuthUser.fromFirebase(user);
    }
    return null;
  }

  @override
  Future<AuthUser> logIn({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await _setExplicitlyLoggedOut(false);
      final user = currentUser;
      if (user != null) {
        return user;
      }
      throw UserNotLoggedInAuthException();
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } on UserNotLoggedInAuthException {
      rethrow;
    } catch (_) {
      throw GenericAuthException();
    }
  }

  @override
  Future<AuthUser?> logInWithGoogle() async {
    try {
      if (_isWeb) {
        final provider = GoogleAuthProvider()
          ..setCustomParameters({'prompt': 'select_account'});
        await _auth.signInWithPopup(provider);
        await _setExplicitlyLoggedOut(false);
        return currentUser;
      }

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        // Korisnik je zatvorio prozor za izbor naloga bez greske
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _auth.signInWithCredential(credential);
      await _setExplicitlyLoggedOut(false);
      return currentUser;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'popup-closed-by-user' ||
          e.code == 'cancelled-popup-request') {
        return null;
      }
      throw _mapFirebaseAuthException(e);
    } catch (_) {
      throw GenericAuthException();
    }
  }

  @override
  Future<void> sendPasswordReset({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } catch (_) {
      throw GenericAuthException();
    }
  }

  @override
  Future<void> logOut() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw UserNotLoggedInAuthException();
    }
    await _setExplicitlyLoggedOut(true);
    if (_isWeb) {
      await _auth.signOut();
      return;
    }
    await Future.wait([
      _auth.signOut(),
      _googleSignIn.signOut().catchError((_) => null),
    ]);
  }

  @override
  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.sendEmailVerification();
    } else {
      throw UserNotLoggedInAuthException();
    }
  }

  Future<void> restorePersistedSession() async {
    if (_isWeb) {
      try {
        await _auth.setPersistence(Persistence.LOCAL);
      } catch (_) {}
      try {
        await _auth
            .authStateChanges()
            .first
            .timeout(const Duration(seconds: 4));
      } catch (_) {}
      return;
    }

    try {
      await _auth
          .authStateChanges()
          .first
          .timeout(const Duration(seconds: 4));
    } catch (_) {}
    if (_auth.currentUser != null) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(explicitlyLoggedOutKey) == true) return;
      final account = await _googleSignIn
          .signInSilently()
          .timeout(const Duration(seconds: 6));
      if (account == null) return;
      final googleAuth = await account.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await _auth.signInWithCredential(credential);
    } catch (_) {}
  }

  @override
  Future<void> initiliaze() async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    await restorePersistedSession();
  }
}
