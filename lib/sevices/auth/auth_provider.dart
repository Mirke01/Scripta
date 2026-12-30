import 'package:scripta/sevices/auth/auth_user.dart';

abstract class AuthProvider {
  Future<void> initiliaze();
  AuthUser? get currentUser;
  Future<AuthUser> logIn({required String email, required String password});
  Future<AuthUser?> logInWithGoogle();
  Future<AuthUser> createUser({
    required String email,
    required String password,
  });
  Future<void> sendPasswordReset({required String email});
  Future<void> logOut();
  Future<void> sendEmailVerification();
}
