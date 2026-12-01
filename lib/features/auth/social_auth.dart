import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../core/env.dart';

enum SocialProvider { google, apple }

/// Token do Google ou da Apple, usado para entrar ou para criar a conta.
class SocialCredential {
  const SocialCredential({required this.provider, required this.token, this.name, this.email});

  final SocialProvider provider;
  final String token;
  final String? name;
  final String? email;

  String get label => provider == SocialProvider.google ? 'Google' : 'Apple';

  @override
  String toString() => 'SocialCredential($provider)'; // nunca mostra o token
}

/// Usuário fechou a janela do Google/Apple.
class SocialCancelled implements Exception {}

class SocialAuth {
  const SocialAuth._();

  static bool get googleAvailable => Env.googleServerClientId.isNotEmpty && !kIsWeb;

  /// A Apple exige "Entrar com Apple" no iOS quando existe login com Google.
  static bool get appleAvailable => !kIsWeb && Platform.isIOS;

  static bool _googleReady = false;

  static Future<SocialCredential> google() async {
    final signIn = GoogleSignIn.instance;
    if (!_googleReady) {
      await signIn.initialize(serverClientId: Env.googleServerClientId);
      _googleReady = true;
    }
    try {
      final account = await signIn.authenticate(scopeHint: const ['email']);
      final idToken = account.authentication.idToken;
      if (idToken == null) throw StateError('O Google não devolveu o token.');
      return SocialCredential(
          provider: SocialProvider.google, token: idToken, name: account.displayName, email: account.email);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) throw SocialCancelled();
      rethrow;
    }
  }

  static Future<SocialCredential> apple() async {
    try {
      final cred = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
      );
      final token = cred.identityToken;
      if (token == null) throw StateError('A Apple não devolveu o token.');
      final name = [cred.givenName, cred.familyName].whereType<String>().join(' ').trim();
      return SocialCredential(
          provider: SocialProvider.apple, token: token, name: name.isEmpty ? null : name, email: cred.email);
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) throw SocialCancelled();
      rethrow;
    }
  }

  static Future<void> signOutGoogle() async {
    if (_googleReady) await GoogleSignIn.instance.signOut();
  }
}
