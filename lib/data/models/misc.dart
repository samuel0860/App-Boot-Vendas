import 'package:freezed_annotation/freezed_annotation.dart';

part 'misc.freezed.dart';
part 'misc.g.dart';

/// Aparelho com o app conectado (Minha conta → Aparelhos).
@freezed
abstract class Device with _$Device {
  const factory Device({
    required int id,
    @Default('Aplicativo') String device,
    String? method,
    @Default(false) bool current,
    DateTime? createdAt,
    DateTime? lastUsedAt,
  }) = _Device;

  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);
}

/// Item do menu que abre uma página do painel no WebView. Vem do servidor.
@freezed
abstract class WebMenuItem with _$WebMenuItem {
  const factory WebMenuItem({
    required String title,
    @Default('link') String icon,
    required String path,
  }) = _WebMenuItem;

  factory WebMenuItem.fromJson(Map<String, dynamic> json) => _$WebMenuItemFromJson(json);
}

/// Configuração remota (`GET /app/config`): muda o app sem publicar versão nova.
@freezed
abstract class AppConfig with _$AppConfig {
  const AppConfig._();

  const factory AppConfig({
    @Default('0.0.0') String minVersion,
    @Default('0.0.0') String latestVersion,
    @Default(<String, String?>{}) Map<String, String?> storeUrls,
    String? maintenanceMessage,
    @Default(<String, bool>{}) Map<String, bool> features,
    @Default(<WebMenuItem>[]) List<WebMenuItem> webMenu,
    String? webBaseUrl,
    String? termsUrl,
    String? privacyUrl,
  }) = _AppConfig;

  /// Tela nativa ligada? Se a chave não vier, fica ligada.
  bool feature(String key) => features[key] ?? true;

  factory AppConfig.fromJson(Map<String, dynamic> json) => _$AppConfigFromJson(json);
}

/// Link de uso único para abrir o painel já logado.
@freezed
abstract class WebSession with _$WebSession {
  const factory WebSession({
    required String url,
    DateTime? expiresAt,
  }) = _WebSession;

  factory WebSession.fromJson(Map<String, dynamic> json) => _$WebSessionFromJson(json);
}
