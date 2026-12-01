// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountUser _$AccountUserFromJson(Map<String, dynamic> json) => _AccountUser(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String? ?? '',
  email: json['email'] as String?,
  isSuperuser: json['is_superuser'] as bool? ?? false,
  role: json['role'] as String?,
  lastLoginAt: json['last_login_at'] == null
      ? null
      : DateTime.parse(json['last_login_at'] as String),
);

Map<String, dynamic> _$AccountUserToJson(_AccountUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'is_superuser': instance.isSuperuser,
      'role': instance.role,
      'last_login_at': instance.lastLoginAt?.toIso8601String(),
    };

_AccountData _$AccountDataFromJson(Map<String, dynamic> json) => _AccountData(
  name: json['name'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  documentKind: json['document_kind'] as String?,
  document: json['document'] as String?,
  termsVersion: json['terms_version'] as String?,
  termsAcceptedAt: json['terms_accepted_at'] == null
      ? null
      : DateTime.parse(json['terms_accepted_at'] as String),
  canEdit: json['can_edit'] as bool? ?? false,
  termsUrl: json['terms_url'] as String?,
  privacyUrl: json['privacy_url'] as String?,
);

Map<String, dynamic> _$AccountDataToJson(_AccountData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'document_kind': instance.documentKind,
      'document': instance.document,
      'terms_version': instance.termsVersion,
      'terms_accepted_at': instance.termsAcceptedAt?.toIso8601String(),
      'can_edit': instance.canEdit,
      'terms_url': instance.termsUrl,
      'privacy_url': instance.privacyUrl,
    };

_DeletionInfo _$DeletionInfoFromJson(Map<String, dynamic> json) =>
    _DeletionInfo(
      requestedAt: json['requested_at'] == null
          ? null
          : DateTime.parse(json['requested_at'] as String),
      canRequest: json['can_request'] as bool? ?? false,
    );

Map<String, dynamic> _$DeletionInfoToJson(_DeletionInfo instance) =>
    <String, dynamic>{
      'requested_at': instance.requestedAt?.toIso8601String(),
      'can_request': instance.canRequest,
    };

_TwoFactorInfo _$TwoFactorInfoFromJson(Map<String, dynamic> json) =>
    _TwoFactorInfo(
      enabled: json['enabled'] as bool? ?? false,
      recommended: json['recommended'] as bool? ?? false,
    );

Map<String, dynamic> _$TwoFactorInfoToJson(_TwoFactorInfo instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'recommended': instance.recommended,
    };

_LinkedLogin _$LinkedLoginFromJson(Map<String, dynamic> json) => _LinkedLogin(
  available: json['available'] as bool? ?? false,
  linked: json['linked'] as bool? ?? false,
  email: json['email'] as String?,
);

Map<String, dynamic> _$LinkedLoginToJson(_LinkedLogin instance) =>
    <String, dynamic>{
      'available': instance.available,
      'linked': instance.linked,
      'email': instance.email,
    };

_TelegramLinkCode _$TelegramLinkCodeFromJson(Map<String, dynamic> json) =>
    _TelegramLinkCode(
      code: json['code'] as String,
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      command: json['command'] as String? ?? '',
    );

Map<String, dynamic> _$TelegramLinkCodeToJson(_TelegramLinkCode instance) =>
    <String, dynamic>{
      'code': instance.code,
      'expires_at': instance.expiresAt?.toIso8601String(),
      'command': instance.command,
    };

_TelegramInfo _$TelegramInfoFromJson(Map<String, dynamic> json) =>
    _TelegramInfo(
      linkedIds:
          (json['linked_ids'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
      envIds:
          (json['env_ids'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
      canUnlink: json['can_unlink'] as bool? ?? false,
      botUsername: json['bot_username'] as String?,
      linkCode: json['link_code'] == null
          ? null
          : TelegramLinkCode.fromJson(
              json['link_code'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$TelegramInfoToJson(_TelegramInfo instance) =>
    <String, dynamic>{
      'linked_ids': instance.linkedIds,
      'env_ids': instance.envIds,
      'can_unlink': instance.canUnlink,
      'bot_username': instance.botUsername,
      'link_code': instance.linkCode?.toJson(),
    };

_AlertsInfo _$AlertsInfoFromJson(Map<String, dynamic> json) => _AlertsInfo(
  enabled: json['enabled'] as bool? ?? false,
  dailySummaryHour: (json['daily_summary_hour'] as num?)?.toInt(),
);

Map<String, dynamic> _$AlertsInfoToJson(_AlertsInfo instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'daily_summary_hour': instance.dailySummaryHour,
    };

_AccountSettings _$AccountSettingsFromJson(Map<String, dynamic> json) =>
    _AccountSettings(
      user: AccountUser.fromJson(json['user'] as Map<String, dynamic>),
      data: json['data'] == null
          ? const AccountData()
          : AccountData.fromJson(json['data'] as Map<String, dynamic>),
      deletion: json['deletion'] == null
          ? const DeletionInfo()
          : DeletionInfo.fromJson(json['deletion'] as Map<String, dynamic>),
      twoFactor: json['two_factor'] == null
          ? const TwoFactorInfo()
          : TwoFactorInfo.fromJson(json['two_factor'] as Map<String, dynamic>),
      google: json['google'] == null
          ? const LinkedLogin()
          : LinkedLogin.fromJson(json['google'] as Map<String, dynamic>),
      apple: json['apple'] == null
          ? const LinkedLogin()
          : LinkedLogin.fromJson(json['apple'] as Map<String, dynamic>),
      telegram: json['telegram'] == null
          ? const TelegramInfo()
          : TelegramInfo.fromJson(json['telegram'] as Map<String, dynamic>),
      alerts: json['alerts'] == null
          ? null
          : AlertsInfo.fromJson(json['alerts'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountSettingsToJson(_AccountSettings instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'data': instance.data.toJson(),
      'deletion': instance.deletion.toJson(),
      'two_factor': instance.twoFactor.toJson(),
      'google': instance.google.toJson(),
      'apple': instance.apple.toJson(),
      'telegram': instance.telegram.toJson(),
      'alerts': instance.alerts?.toJson(),
    };

_TwoFactorSetup _$TwoFactorSetupFromJson(Map<String, dynamic> json) =>
    _TwoFactorSetup(
      secret: json['secret'] as String,
      secretFormatted: json['secret_formatted'] as String?,
      otpauthUri: json['otpauth_uri'] as String,
      setupToken: json['setup_token'] as String,
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
    );

Map<String, dynamic> _$TwoFactorSetupToJson(_TwoFactorSetup instance) =>
    <String, dynamic>{
      'secret': instance.secret,
      'secret_formatted': instance.secretFormatted,
      'otpauth_uri': instance.otpauthUri,
      'setup_token': instance.setupToken,
      'expires_at': instance.expiresAt?.toIso8601String(),
    };

_RoleOption _$RoleOptionFromJson(Map<String, dynamic> json) => _RoleOption(
  key: json['key'] as String,
  label: json['label'] as String? ?? '',
  description: json['description'] as String?,
);

Map<String, dynamic> _$RoleOptionToJson(_RoleOption instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label': instance.label,
      'description': instance.description,
    };

_AdminAccess _$AdminAccessFromJson(Map<String, dynamic> json) => _AdminAccess(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String? ?? '',
  email: json['email'] as String?,
  isSuperuser: json['is_superuser'] as bool? ?? false,
  role: json['role'] as String?,
  roleLabel: json['role_label'] as String?,
  isActive: json['is_active'] as bool? ?? true,
  lastLoginAt: json['last_login_at'] == null
      ? null
      : DateTime.parse(json['last_login_at'] as String),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  isMe: json['is_me'] as bool? ?? false,
  canToggle: json['can_toggle'] as bool? ?? false,
);

Map<String, dynamic> _$AdminAccessToJson(_AdminAccess instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'is_superuser': instance.isSuperuser,
      'role': instance.role,
      'role_label': instance.roleLabel,
      'is_active': instance.isActive,
      'last_login_at': instance.lastLoginAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'is_me': instance.isMe,
      'can_toggle': instance.canToggle,
    };

_AdminsResponse _$AdminsResponseFromJson(Map<String, dynamic> json) =>
    _AdminsResponse(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => AdminAccess.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AdminAccess>[],
      roles:
          (json['roles'] as List<dynamic>?)
              ?.map((e) => RoleOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <RoleOption>[],
      passwordRule: json['password_rule'] as String?,
      usernameRule: json['username_rule'] as String?,
    );

Map<String, dynamic> _$AdminsResponseToJson(_AdminsResponse instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'roles': instance.roles.map((e) => e.toJson()).toList(),
      'password_rule': instance.passwordRule,
      'username_rule': instance.usernameRule,
    };
