import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/api_exception.dart';
import '../providers.dart';
import '../router.dart';
import 'push_gateway.dart';
import 'push_route.dart';

/// Notificações push (FCM). Funciona "dormente": sem a configuração do Firebase o app abre e funciona igual,
/// só não recebe aviso (`available` fica `false` e nada aparece na tela).
final pushGatewayProvider = Provider<PushGateway>((ref) => kIsWeb ? const NoopPushGateway() : FirebasePushGateway());

/// `android` ou `ios`: o que o servidor recebe no cadastro do token.
final pushPlatformProvider = Provider<String>((ref) => defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android');

@immutable
class PushState {
  const PushState({
    this.available = false,
    this.permission = PushPermission.notDetermined,
    this.enabled = true,
    this.prompted = false,
    this.token,
    this.banner,
  });

  /// Firebase configurado e funcionando neste aparelho.
  final bool available;
  final PushPermission permission;

  /// Escolha do usuário em Minha conta → Notificações.
  final bool enabled;

  /// Já mostramos a explicação antes de pedir a permissão.
  final bool prompted;
  final String? token;

  /// Aviso recebido com o app aberto.
  final PushMessage? banner;

  /// Hora de explicar e pedir a permissão (uma vez, depois do login).
  bool get shouldAsk => available && permission == PushPermission.notDetermined && !prompted;

  /// Está recebendo avisos agora.
  bool get active => available && enabled && permission == PushPermission.granted;

  PushState copyWith({
    bool? available,
    PushPermission? permission,
    bool? enabled,
    bool? prompted,
    String? token,
    bool clearToken = false,
    PushMessage? banner,
    bool clearBanner = false,
  }) =>
      PushState(
        available: available ?? this.available,
        permission: permission ?? this.permission,
        enabled: enabled ?? this.enabled,
        prompted: prompted ?? this.prompted,
        token: clearToken ? null : (token ?? this.token),
        banner: clearBanner ? null : (banner ?? this.banner),
      );
}

class PushController extends Notifier<PushState> {
  static const _kEnabled = 'push_enabled';
  static const _kPrompted = 'push_prompted';

  bool _started = false;
  final _subs = <StreamSubscription<Object?>>[];
  Timer? _bannerTimer;

  PushGateway get _gateway => ref.read(pushGatewayProvider);

  @override
  PushState build() {
    ref.onDispose(() {
      _cancel();
      _bannerTimer?.cancel();
    });
    final s = ref.read(sessionProvider);
    if (s.status == SessionStatus.loggedIn && !s.needsSignup) Future.microtask(start);
    return const PushState();
  }

  /// Chamado pela [pushSessionBridgeProvider] quando o login muda.
  void sessionChanged(SessionState next) {
    if (next.status == SessionStatus.loggedIn && !next.needsSignup) {
      unawaited(start());
    } else if (next.status == SessionStatus.loggedOut) {
      _reset();
    }
  }

  void _cancel() {
    for (final s in _subs) {
      unawaited(s.cancel());
    }
    _subs.clear();
  }

  void _reset() {
    _cancel();
    _started = false;
    state = PushState(available: state.available, enabled: state.enabled, prompted: state.prompted);
  }

  Future<bool?> _readBool(String key) async {
    try {
      return (await SharedPreferences.getInstance()).getBool(key);
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeBool(String key, bool value) async {
    try {
      await (await SharedPreferences.getInstance()).setBool(key, value);
    } catch (_) {}
  }

  /// Depois do login: liga o Firebase, lê a permissão e, se já estiver tudo certo, registra o aparelho.
  /// Nunca pede permissão sozinho (isso é feito por [enable], depois da explicação).
  Future<void> start() async {
    if (kIsWeb || _started) return;
    _started = true;
    final available = await _gateway.init();
    if (!available) {
      state = state.copyWith(available: false);
      return;
    }
    final enabled = await _readBool(_kEnabled) ?? true;
    final prompted = await _readBool(_kPrompted) ?? false;
    final permission = await _gateway.permission();
    state = state.copyWith(available: true, enabled: enabled, prompted: prompted, permission: permission);

    _subs
      ..add(_gateway.onTokenRefresh.listen((t) => unawaited(_register(t))))
      ..add(_gateway.onForeground.listen(_showBanner))
      ..add(_gateway.onOpened.listen(open));

    if (state.active) await _sync();
    final initial = await _gateway.initialMessage();
    if (initial != null) open(initial);
  }

  Future<void> _sync() async {
    final token = await _gateway.token();
    if (token != null && token.isNotEmpty) await _register(token);
  }

  Future<void> _register(String token) async {
    if (!state.active) return;
    try {
      await ref.read(apiProvider).registerPush(token, ref.read(pushPlatformProvider));
      state = state.copyWith(token: token);
    } on ApiException {
      // sem internet ou servidor sem push: tenta de novo na próxima abertura
    }
  }

  /// O usuário disse "agora não" na explicação: não perguntamos de novo (dá para ligar em Minha conta).
  Future<void> dismissPrompt() async {
    state = state.copyWith(prompted: true);
    await _writeBool(_kPrompted, true);
  }

  /// Pede a permissão do sistema e registra o aparelho. `true` = recebendo avisos.
  Future<bool> enable() async {
    if (!state.available) return false;
    final permission = await _gateway.requestPermission();
    state = state.copyWith(permission: permission, prompted: true, enabled: permission == PushPermission.granted ? true : null);
    await _writeBool(_kPrompted, true);
    if (permission != PushPermission.granted) return false;
    await _writeBool(_kEnabled, true);
    await _sync();
    return true;
  }

  /// Liga/desliga em Minha conta. Desligar tira o aparelho do servidor.
  Future<void> setEnabled(bool value) async {
    if (value) {
      await enable();
      return;
    }
    state = state.copyWith(enabled: false);
    await _writeBool(_kEnabled, false);
    await _unregisterToken();
  }

  Future<void> _unregisterToken() async {
    final token = state.token ?? await _gateway.token();
    if (token != null && token.isNotEmpty) {
      try {
        await ref.read(apiProvider).unregisterPush(token).timeout(const Duration(seconds: 5));
      } on ApiException {
        // o servidor também limpa tokens inválidos sozinho
      } on TimeoutException {
        // idem
      }
    }
    await _gateway.deleteToken();
    state = state.copyWith(clearToken: true);
  }

  /// Chamado ANTES de apagar a sessão (precisa do login para avisar o servidor).
  Future<void> unregister() async {
    if (!state.available || !_started) return;
    try {
      await _unregisterToken();
    } catch (_) {}
  }

  /// Botão "Enviar notificação de teste". `enabled == false` = servidor ainda sem push.
  Future<({bool enabled, int sent})> sendTest() => ref.read(apiProvider).pushTest();

  // ------------------------------------------------------------------ aviso com o app aberto
  void _showBanner(PushMessage m) {
    if (m.title.isEmpty && m.body.isEmpty) return;
    _bannerTimer?.cancel();
    state = state.copyWith(banner: m);
    _bannerTimer = Timer(const Duration(seconds: 6), dismissBanner);
  }

  void dismissBanner() {
    _bannerTimer?.cancel();
    if (state.banner != null) state = state.copyWith(clearBanner: true);
  }

  void openBanner() {
    final m = state.banner;
    dismissBanner();
    if (m != null) open(m);
  }

  // ------------------------------------------------------------------ toque na notificação
  /// Abre a tela da notificação. Só rotas internas conhecidas (veja [safePushRoute]); o resto é ignorado.
  void open(PushMessage m) {
    final route = safePushRoute(m.route);
    if (route == null) return;
    if (ref.read(sessionProvider).status != SessionStatus.loggedIn) return;
    final router = ref.read(routerProvider);
    if (isTabRoute(route)) {
      router.go(route);
    } else {
      router.go('/home');
      unawaited(router.push<void>(route));
    }
  }
}

final pushProvider = NotifierProvider<PushController, PushState>(PushController.new);

/// Liga o login ao push. Fica à parte porque a sessão já chama o push ao sair (sem ciclo entre os dois).
final pushSessionBridgeProvider = Provider<void>((ref) {
  ref.listen(sessionProvider, (_, next) => ref.read(pushProvider.notifier).sessionChanged(next));
});
