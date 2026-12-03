import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

/// Uma notificação já "traduzida" (sem tipos do Firebase), para o resto do app e para os testes.
@immutable
class PushMessage {
  const PushMessage({this.title = '', this.body = '', this.type, this.route});

  final String title;
  final String body;
  final String? type;
  final String? route;
}

enum PushPermission { notDetermined, granted, denied }

/// A ponta que fala com o Firebase. Fica separada para o app funcionar (e ser testado) sem ele.
abstract class PushGateway {
  /// Liga o Firebase. `false` = sem configuração (google-services.json / GoogleService-Info.plist): push desligado.
  Future<bool> init();
  Future<PushPermission> permission();
  Future<PushPermission> requestPermission();
  Future<String?> token();
  Future<void> deleteToken();
  Stream<String> get onTokenRefresh;
  Stream<PushMessage> get onForeground;
  Stream<PushMessage> get onOpened;
  Future<PushMessage?> initialMessage();
}

/// Sem push (navegador, testes, ou app sem Firebase).
class NoopPushGateway implements PushGateway {
  const NoopPushGateway();

  @override
  Future<bool> init() async => false;
  @override
  Future<PushPermission> permission() async => PushPermission.denied;
  @override
  Future<PushPermission> requestPermission() async => PushPermission.denied;
  @override
  Future<String?> token() async => null;
  @override
  Future<void> deleteToken() async {}
  @override
  Stream<String> get onTokenRefresh => const Stream.empty();
  @override
  Stream<PushMessage> get onForeground => const Stream.empty();
  @override
  Stream<PushMessage> get onOpened => const Stream.empty();
  @override
  Future<PushMessage?> initialMessage() async => null;
}

PushMessage _convert(RemoteMessage m) => PushMessage(
      title: m.notification?.title ?? m.data['title']?.toString() ?? '',
      body: m.notification?.body ?? m.data['body']?.toString() ?? '',
      type: m.data['type']?.toString(),
      route: m.data['route']?.toString(),
    );

PushPermission _convertStatus(AuthorizationStatus s) => switch (s) {
      AuthorizationStatus.authorized || AuthorizationStatus.provisional => PushPermission.granted,
      AuthorizationStatus.denied || AuthorizationStatus.deniedPermanently => PushPermission.denied,
      AuthorizationStatus.notDetermined => PushPermission.notDetermined,
    };

/// Firebase Cloud Messaging de verdade. Qualquer falha vira "desligado", nunca erro na tela.
class FirebasePushGateway implements PushGateway {
  bool _ready = false;

  FirebaseMessaging get _fm => FirebaseMessaging.instance;

  @override
  Future<bool> init() async {
    if (_ready) return true;
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp().timeout(const Duration(seconds: 10));
      }
      _ready = true;
    } catch (_) {
      // sem google-services.json / GoogleService-Info.plist (ou plugin ausente): push fica desligado
      _ready = false;
    }
    return _ready;
  }

  @override
  Future<PushPermission> permission() async {
    try {
      return _convertStatus((await _fm.getNotificationSettings()).authorizationStatus);
    } catch (_) {
      return PushPermission.denied;
    }
  }

  @override
  Future<PushPermission> requestPermission() async {
    try {
      return _convertStatus((await _fm.requestPermission()).authorizationStatus);
    } catch (_) {
      return PushPermission.denied;
    }
  }

  @override
  Future<String?> token() async {
    try {
      // getToken() é o token de registro clássico do FCM (o que a API HTTP v1 aceita em `token`).
      // O firebase_messaging 17 marca como obsoleto em favor de register() (ID de instalação, outro modelo de envio).
      // ignore: deprecated_member_use
      return await _fm.getToken();
    } catch (_) {
      // iOS sem APNs configurado, ou Google Play Services indisponível
      return null;
    }
  }

  @override
  Future<void> deleteToken() async {
    try {
      // ignore: deprecated_member_use
      await _fm.deleteToken();
    } catch (_) {}
  }

  @override
  // ignore: deprecated_member_use
  Stream<String> get onTokenRefresh => _ready ? _fm.onTokenRefresh : const Stream.empty();

  @override
  Stream<PushMessage> get onForeground => _ready ? FirebaseMessaging.onMessage.map(_convert) : const Stream.empty();

  @override
  Stream<PushMessage> get onOpened => _ready ? FirebaseMessaging.onMessageOpenedApp.map(_convert) : const Stream.empty();

  @override
  Future<PushMessage?> initialMessage() async {
    try {
      final m = await _fm.getInitialMessage();
      return m == null ? null : _convert(m);
    } catch (_) {
      return null;
    }
  }
}
