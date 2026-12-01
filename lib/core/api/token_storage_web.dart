import 'package:web/web.dart' as web;

import 'token_storage.dart';

TokenStorage createTokenStorage() => WebTokenStorage();

/// Versão de navegador (só para testes no sabor dev): guarda o token no localStorage.
class WebTokenStorage implements TokenStorage {
  static const _key = 'achadinho_api_token';

  @override
  Future<String?> read() async => web.window.localStorage.getItem(_key);

  @override
  Future<void> write(String token) async => web.window.localStorage.setItem(_key, token);

  @override
  Future<void> clear() async => web.window.localStorage.removeItem(_key);
}
