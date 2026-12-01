// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stores.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoreActions _$StoreActionsFromJson(Map<String, dynamic> json) =>
    _StoreActions(
      save: json['save'] as bool? ?? false,
      test: json['test'] as bool? ?? false,
      connect: json['connect'] as bool? ?? false,
      disconnect: json['disconnect'] as bool? ?? false,
    );

Map<String, dynamic> _$StoreActionsToJson(_StoreActions instance) =>
    <String, dynamic>{
      'save': instance.save,
      'test': instance.test,
      'connect': instance.connect,
      'disconnect': instance.disconnect,
    };

_StoreOAuth _$StoreOAuthFromJson(Map<String, dynamic> json) => _StoreOAuth(
  connected: json['connected'] as bool? ?? false,
  accountName: json['account_name'] as String?,
  ready: json['ready'] as bool? ?? false,
  redirectUri: json['redirect_uri'] as String?,
  steps:
      (json['steps'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$StoreOAuthToJson(_StoreOAuth instance) =>
    <String, dynamic>{
      'connected': instance.connected,
      'account_name': instance.accountName,
      'ready': instance.ready,
      'redirect_uri': instance.redirectUri,
      'steps': instance.steps,
    };

_StoreItem _$StoreItemFromJson(Map<String, dynamic> json) => _StoreItem(
  key: json['key'] as String,
  name: json['name'] as String,
  icon: json['icon'] as String? ?? 'key',
  status: json['status'] as String? ?? 'not_configured',
  statusLabel: json['status_label'] as String? ?? '',
  configured: json['configured'] as bool? ?? false,
  description: json['description'] as String?,
  helpUrl: json['help_url'] as String?,
  notes:
      (json['notes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  fields:
      (json['fields'] as List<dynamic>?)
          ?.map((e) => ServerField.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ServerField>[],
  actions: json['actions'] == null
      ? const StoreActions()
      : StoreActions.fromJson(json['actions'] as Map<String, dynamic>),
  oauth: json['oauth'] == null
      ? null
      : StoreOAuth.fromJson(json['oauth'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StoreItemToJson(_StoreItem instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name': instance.name,
      'icon': instance.icon,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'configured': instance.configured,
      'description': instance.description,
      'help_url': instance.helpUrl,
      'notes': instance.notes,
      'fields': instance.fields.map((e) => e.toJson()).toList(),
      'actions': instance.actions.toJson(),
      'oauth': instance.oauth?.toJson(),
    };

_StoresResponse _$StoresResponseFromJson(Map<String, dynamic> json) =>
    _StoresResponse(
      canEdit: json['can_edit'] as bool? ?? false,
      offersModuleOnline: json['offers_module_online'] as bool? ?? true,
      secretsNote: json['secrets_note'] as String?,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => StoreItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StoreItem>[],
    );

Map<String, dynamic> _$StoresResponseToJson(_StoresResponse instance) =>
    <String, dynamic>{
      'can_edit': instance.canEdit,
      'offers_module_online': instance.offersModuleOnline,
      'secrets_note': instance.secretsNote,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_TestStep _$TestStepFromJson(Map<String, dynamic> json) => _TestStep(
  step: json['step'] as String? ?? '',
  ok: json['ok'] as bool? ?? false,
  detail: json['detail'] as String?,
);

Map<String, dynamic> _$TestStepToJson(_TestStep instance) => <String, dynamic>{
  'step': instance.step,
  'ok': instance.ok,
  'detail': instance.detail,
};

_StoreTestResult _$StoreTestResultFromJson(Map<String, dynamic> json) =>
    _StoreTestResult(
      ok: json['ok'] as bool? ?? false,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => TestStep.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TestStep>[],
    );

Map<String, dynamic> _$StoreTestResultToJson(_StoreTestResult instance) =>
    <String, dynamic>{
      'ok': instance.ok,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };
