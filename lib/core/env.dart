/// Ambiente do app, definido na hora do build:
///
///   flutter run --dart-define-from-file=config/dev.json
///   flutter build appbundle --dart-define-from-file=config/prod.json
class Env {
  const Env._();

  /// `dev` (servidor de teste, aceita HTTP) ou `prod` (só HTTPS).
  static const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'prod');

  /// Endereço do site, sem `/api/v1` no final.
  static const apiBaseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'https://bot.raizdev.com.br');

  /// ID do cliente **Web** do Google (o mesmo `GOOGLE_CLIENT_ID` do servidor). Vazio = sem botão do Google.
  static const googleServerClientId = String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');

  static bool get isDev => flavor == 'dev';

  static Uri get siteUri => Uri.parse(apiBaseUrl.endsWith('/') ? apiBaseUrl.substring(0, apiBaseUrl.length - 1) : apiBaseUrl);

  static String get apiUrl => '$siteUri/api/v1';

  /// Em produção, só HTTPS. HTTP só no sabor `dev`.
  static void ensureSecure() => checkSecure(siteUri, isDev: isDev);

  static void checkSecure(Uri uri, {required bool isDev}) {
    if (!isDev && uri.scheme != 'https') {
      throw StateError('Em produção o app só conversa com o servidor por HTTPS.');
    }
  }
}
