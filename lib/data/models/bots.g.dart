// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bots.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BotSetupStep _$BotSetupStepFromJson(Map<String, dynamic> json) =>
    _BotSetupStep(
      label: json['label'] as String,
      done: json['done'] as bool? ?? false,
      optional: json['optional'] as bool? ?? false,
    );

Map<String, dynamic> _$BotSetupStepToJson(_BotSetupStep instance) =>
    <String, dynamic>{
      'label': instance.label,
      'done': instance.done,
      'optional': instance.optional,
    };

_BotSetup _$BotSetupFromJson(Map<String, dynamic> json) => _BotSetup(
  done: (json['done'] as num?)?.toInt() ?? 0,
  required: (json['required'] as num?)?.toInt() ?? 0,
  steps:
      (json['steps'] as List<dynamic>?)
          ?.map((e) => BotSetupStep.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BotSetupStep>[],
);

Map<String, dynamic> _$BotSetupToJson(_BotSetup instance) => <String, dynamic>{
  'done': instance.done,
  'required': instance.required,
  'steps': instance.steps.map((e) => e.toJson()).toList(),
};

_Bot _$BotFromJson(Map<String, dynamic> json) => _Bot(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  isActive: json['is_active'] as bool? ?? false,
  telegramUsername: json['telegram_username'] as String?,
  level: json['level'] as String? ?? 'unknown',
  levelLabel: json['level_label'] as String? ?? '',
  problems:
      (json['problems'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  stores:
      (json['stores'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  telegramTargets: (json['telegram_targets'] as num?)?.toInt() ?? 0,
  whatsappTargets: (json['whatsapp_targets'] as num?)?.toInt() ?? 0,
  posted24h: (json['posted_24h'] as num?)?.toInt() ?? 0,
  whatsapp24h: (json['whatsapp_24h'] as num?)?.toInt() ?? 0,
  queued: (json['queued'] as num?)?.toInt() ?? 0,
  waiting: (json['waiting'] as num?)?.toInt() ?? 0,
  lastPostAt: json['last_post_at'] == null
      ? null
      : DateTime.parse(json['last_post_at'] as String),
  nextSearchAt: json['next_search_at'] == null
      ? null
      : DateTime.parse(json['next_search_at'] as String),
  setup: json['setup'] == null
      ? const BotSetup()
      : BotSetup.fromJson(json['setup'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BotToJson(_Bot instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'is_active': instance.isActive,
  'telegram_username': instance.telegramUsername,
  'level': instance.level,
  'level_label': instance.levelLabel,
  'problems': instance.problems,
  'stores': instance.stores,
  'telegram_targets': instance.telegramTargets,
  'whatsapp_targets': instance.whatsappTargets,
  'posted_24h': instance.posted24h,
  'whatsapp_24h': instance.whatsapp24h,
  'queued': instance.queued,
  'waiting': instance.waiting,
  'last_post_at': instance.lastPostAt?.toIso8601String(),
  'next_search_at': instance.nextSearchAt?.toIso8601String(),
  'setup': instance.setup.toJson(),
};

_BotsResponse _$BotsResponseFromJson(Map<String, dynamic> json) =>
    _BotsResponse(
      offersModuleOnline: json['offers_module_online'] as bool? ?? true,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => Bot.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Bot>[],
    );

Map<String, dynamic> _$BotsResponseToJson(_BotsResponse instance) =>
    <String, dynamic>{
      'offers_module_online': instance.offersModuleOnline,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };
