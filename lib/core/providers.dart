import 'dart:async';
import 'dart:io' show Platform;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../data/api_repository.dart';
import '../data/models/me.dart';
import '../data/models/misc.dart';
import 'api/api_client.dart';
import 'api/api_exception.dart';
import 'api/token_storage.dart';
import 'api/token_storage_factory.dart';
import 'env.dart';
import 'format.dart';
import 'push/push_service.dart';

// --------------------------------------------------------------------------- API
final tokenStorageProvider = Provider<TokenStorage>((ref) => createTokenStorage());

final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ApiClient(baseUrl: Env.apiUrl, storage: ref.watch(tokenStorageProvider));
  client.onUnauthorized = () => ref.read(sessionProvider.notifier).expired();
  client.onSignupRequired = (missing) => ref.read(sessionProvider.notifier).signupRequired(missing);
  return client;
});

final apiProvider = Provider<ApiRepository>((ref) => ApiRepository(ref.watch(apiClientProvider)));

/// Nome do aparelho enviado no login (aparece em Minha conta → Aparelhos).
String deviceName() {
  if (kIsWeb) return 'Navegador';
  if (Platform.isIOS) return 'iPhone (app)';
  if (Platform.isAndroid) return 'Android (app)';
  return 'Aplicativo';
}

// --------------------------------------------------------------------------- sessão
enum SessionStatus { unknown, loggedOut, loggedIn }

@immutable
class SessionState {
  const SessionState(this.status, [this.me]);

  final SessionStatus status;

  /// Pode ser nulo logado, quando o app abriu sem internet.
  final Me? me;

  bool get needsSignup => me != null && me!.signup.missing.isNotEmpty;

  static const unknown = SessionState(SessionStatus.unknown);
  static const loggedOut = SessionState(SessionStatus.loggedOut);
}

class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() => SessionState.unknown;

  ApiRepository get _api => ref.read(apiProvider);
  TokenStorage get _storage => ref.read(tokenStorageProvider);

  /// Abre o app: com token salvo, busca o /me.
  Future<void> bootstrap() async {
    final token = await _storage.read();
    if (token == null || token.isEmpty) {
      state = SessionState.loggedOut;
      return;
    }
    try {
      state = SessionState(SessionStatus.loggedIn, await _api.me());
    } on ApiException catch (e) {
      if (e.status == 401) {
        await _storage.clear();
        state = SessionState.loggedOut;
      } else {
        // sem internet ou servidor fora: entra assim mesmo; as telas mostram o erro e o "Tentar de novo"
        state = const SessionState(SessionStatus.loggedIn);
      }
    }
  }

  Future<void> signIn(AuthResponse response) async {
    await _storage.write(response.token);
    state = SessionState(SessionStatus.loggedIn, response.me);
  }

  void setMe(Me me) {
    if (state.status == SessionStatus.loggedIn) state = SessionState(SessionStatus.loggedIn, me);
  }

  Future<Me?> refreshMe() async {
    try {
      final me = await _api.me();
      setMe(me);
      return me;
    } on ApiException {
      return state.me;
    }
  }

  /// 401 numa chamada qualquer: o token já foi apagado pelo interceptador.
  void expired() {
    if (state.status != SessionStatus.loggedOut) state = SessionState.loggedOut;
  }

  /// 403 signup_required: abre "Complete seu cadastro".
  void signupRequired(List<String> missing) {
    final me = state.me;
    if (me == null || missing.isEmpty) {
      unawaited(refreshMe());
      return;
    }
    state = SessionState(SessionStatus.loggedIn, me.copyWith(signup: me.signup.copyWith(missing: missing)));
  }

  Future<void> logout() async {
    // tira este aparelho dos avisos enquanto ainda há login
    await ref.read(pushProvider.notifier).unregister();
    try {
      await _api.logout();
    } on ApiException {
      // sem internet: apaga o token local assim mesmo
    }
    await _storage.clear();
    state = SessionState.loggedOut;
  }
}

final sessionProvider = NotifierProvider<SessionController, SessionState>(SessionController.new);

// --------------------------------------------------------------------------- configuração remota
final packageInfoProvider = FutureProvider<PackageInfo>((ref) => PackageInfo.fromPlatform());

class AppConfigController extends AsyncNotifier<AppConfig> {
  @override
  Future<AppConfig> build() async {
    try {
      return await ref.read(apiProvider).appConfig();
    } on ApiException {
      // servidor antigo (sem /app/config) ou sem internet: tudo ligado, sem menu extra
      return const AppConfig();
    }
  }

  Future<void> reload() async {
    state = AsyncData(await build());
  }
}

final appConfigProvider = AsyncNotifierProvider<AppConfigController, AppConfig>(AppConfigController.new);

/// Versão abaixo da mínima: o app pede para atualizar.
final updateRequiredProvider = Provider<bool>((ref) {
  final config = ref.watch(appConfigProvider).value;
  final info = ref.watch(packageInfoProvider).value;
  if (config == null || info == null) return false;
  return compareVersions(info.version, config.minVersion) < 0;
});

/// Endereço do site para links e WebView.
final siteUriProvider = Provider<Uri>((ref) {
  // navegador e sabor dev: o endereço que o app usa (o servidor de teste pode mandar localhost)
  if (Env.sameOrigin || Env.isDev) return Env.siteUri;
  final fromServer = ref.watch(appConfigProvider).value?.webBaseUrl;
  final uri = fromServer != null && fromServer.isNotEmpty ? Uri.tryParse(fromServer) : null;
  if (uri != null && uri.hasScheme && (Env.isDev || uri.scheme == 'https')) return uri;
  return Env.siteUri;
});

/// Links dos Termos e da Política (vêm da API; o padrão é /termos e /privacidade do site).
final legalUrlsProvider = Provider<({String terms, String privacy})>((ref) {
  final me = ref.watch(sessionProvider).me;
  final config = ref.watch(appConfigProvider).value;
  final site = ref.watch(siteUriProvider);
  if (Env.sameOrigin || Env.isDev) return (terms: '$site/termos', privacy: '$site/privacidade');
  return (
    terms: me?.signup.termsUrl ?? config?.termsUrl ?? '$site/termos',
    privacy: me?.signup.privacyUrl ?? config?.privacyUrl ?? '$site/privacidade',
  );
});

// --------------------------------------------------------------------------- internet
final onlineProvider = StreamProvider<bool>((ref) async* {
  final connectivity = Connectivity();
  bool online(List<ConnectivityResult> r) => r.any((c) => c != ConnectivityResult.none);
  yield online(await connectivity.checkConnectivity());
  yield* connectivity.onConnectivityChanged.map(online);
});
