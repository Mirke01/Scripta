import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:flutter/material.dart';

@immutable
class AuthUser {
  final String id;
  final String? email;
  final String? displayName;
  final bool isEmailVerified;
  final bool isGoogleUser;

  const AuthUser({
    required this.id,
    this.email,
    this.displayName,
    required this.isEmailVerified,
    this.isGoogleUser = false,
  });

  factory AuthUser.fromFirebase(User user) {
    final hasGoogle = user.providerData.any(
      (info) => info.providerId == 'google.com',
    );
    return AuthUser(
      id: user.uid,
      email: user.email,
      displayName: user.displayName,
      isEmailVerified: user.emailVerified || hasGoogle,
      isGoogleUser: hasGoogle,
    );
  }
}
