// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'misc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Device _$DeviceFromJson(Map<String, dynamic> json) => _Device(
  id: (json['id'] as num).toInt(),
  device: json['device'] as String? ?? 'Aplicativo',
  method: json['method'] as String?,
  current: json['current'] as bool? ?? false,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  lastUsedAt: json['last_used_at'] == null
      ? null
      : DateTime.parse(json['last_used_at'] as String),
);

Map<String, dynamic> _$DeviceToJson(_Device instance) => <String, dynamic>{
  'id': instance.id,
  'device': instance.device,
  'method': instance.method,
  'current': instance.current,
  'created_at': instance.createdAt?.toIso8601String(),
  'last_used_at': instance.lastUsedAt?.toIso8601String(),
};

_WebMenuItem _$WebMenuItemFromJson(Map<String, dynamic> json) => _WebMenuItem(
  title: json['title'] as String,
  icon: json['icon'] as String? ?? 'link',
  path: json['path'] as String,
);

Map<String, dynamic> _$WebMenuItemToJson(_WebMenuItem instance) =>
    <String, dynamic>{
      'title': instance.title,
      'icon': instance.icon,
      'path': instance.path,
    };

_AppConfig _$AppConfigFromJson(Map<String, dynamic> json) => _AppConfig(
  minVersion: json['min_version'] as String? ?? '0.0.0',
  latestVersion: json['latest_version'] as String? ?? '0.0.0',
  storeUrls:
      (json['store_urls'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String?),
      ) ??
      const <String, String?>{},
  maintenanceMessage: json['maintenance_message'] as String?,
  features:
      (json['features'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as bool),
      ) ??
      const <String, bool>{},
  webMenu:
      (json['web_menu'] as List<dynamic>?)
          ?.map((e) => WebMenuItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WebMenuItem>[],
  webBaseUrl: json['web_base_url'] as String?,
  termsUrl: json['terms_url'] as String?,
  privacyUrl: json['privacy_url'] as String?,
);

Map<String, dynamic> _$AppConfigToJson(_AppConfig instance) =>
    <String, dynamic>{
      'min_version': instance.minVersion,
      'latest_version': instance.latestVersion,
      'store_urls': instance.storeUrls,
      'maintenance_message': instance.maintenanceMessage,
      'features': instance.features,
      'web_menu': instance.webMenu.map((e) => e.toJson()).toList(),
      'web_base_url': instance.webBaseUrl,
      'terms_url': instance.termsUrl,
      'privacy_url': instance.privacyUrl,
    };

_WebSession _$WebSessionFromJson(Map<String, dynamic> json) => _WebSession(
  url: json['url'] as String,
  expiresAt: json['expires_at'] == null
      ? null
      : DateTime.parse(json['expires_at'] as String),
);

Map<String, dynamic> _$WebSessionToJson(_WebSession instance) =>
    <String, dynamic>{
      'url': instance.url,
      'expires_at': instance.expiresAt?.toIso8601String(),
    };
