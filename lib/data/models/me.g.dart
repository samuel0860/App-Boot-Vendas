// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String,
  email: json['email'] as String?,
  isSuperuser: json['is_superuser'] as bool? ?? false,
  totpEnabled: json['totp_enabled'] as bool? ?? false,
  googleEmail: json['google_email'] as String?,
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'is_superuser': instance.isSuperuser,
  'totp_enabled': instance.totpEnabled,
  'google_email': instance.googleEmail,
};

_Account _$AccountFromJson(Map<String, dynamic> json) => _Account(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  plan: json['plan'] as String,
  phone: json['phone'] as String?,
  document: json['document'] as String?,
  deletionRequestedAt: json['deletion_requested_at'] == null
      ? null
      : DateTime.parse(json['deletion_requested_at'] as String),
);

Map<String, dynamic> _$AccountToJson(_Account instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'plan': instance.plan,
  'phone': instance.phone,
  'document': instance.document,
  'deletion_requested_at': instance.deletionRequestedAt?.toIso8601String(),
};

_SignupInfo _$SignupInfoFromJson(Map<String, dynamic> json) => _SignupInfo(
  missing:
      (json['missing'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  termsVersion: json['terms_version'] as String?,
  termsAcceptedAt: json['terms_accepted_at'] == null
      ? null
      : DateTime.parse(json['terms_accepted_at'] as String),
  termsUrl: json['terms_url'] as String?,
  privacyUrl: json['privacy_url'] as String?,
);

Map<String, dynamic> _$SignupInfoToJson(_SignupInfo instance) =>
    <String, dynamic>{
      'missing': instance.missing,
      'terms_version': instance.termsVersion,
      'terms_accepted_at': instance.termsAcceptedAt?.toIso8601String(),
      'terms_url': instance.termsUrl,
      'privacy_url': instance.privacyUrl,
    };

_PlanUsage _$PlanUsageFromJson(Map<String, dynamic> json) => _PlanUsage(
  key: json['key'] as String,
  name: json['name'] as String,
  price: const MoneyConverter().fromJson(json['price'] as Object),
  maxOfferBots: (json['max_offer_bots'] as num?)?.toInt(),
  whatsapp: json['whatsapp'] as bool? ?? false,
  dailyPosts: (json['daily_posts'] as num?)?.toInt(),
  postsToday: (json['posts_today'] as num?)?.toInt() ?? 0,
  postsLeft: (json['posts_left'] as num?)?.toInt(),
  limitReached: json['limit_reached'] as bool? ?? false,
  paidUntil: json['paid_until'] == null
      ? null
      : DateTime.parse(json['paid_until'] as String),
);

Map<String, dynamic> _$PlanUsageToJson(_PlanUsage instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name': instance.name,
      'price': const MoneyConverter().toJson(instance.price),
      'max_offer_bots': instance.maxOfferBots,
      'whatsapp': instance.whatsapp,
      'daily_posts': instance.dailyPosts,
      'posts_today': instance.postsToday,
      'posts_left': instance.postsLeft,
      'limit_reached': instance.limitReached,
      'paid_until': instance.paidUntil?.toIso8601String(),
    };

_Me _$MeFromJson(Map<String, dynamic> json) => _Me(
  user: AppUser.fromJson(json['user'] as Map<String, dynamic>),
  account: json['account'] == null
      ? null
      : Account.fromJson(json['account'] as Map<String, dynamic>),
  signup: json['signup'] == null
      ? const SignupInfo()
      : SignupInfo.fromJson(json['signup'] as Map<String, dynamic>),
  plan: json['plan'] == null
      ? null
      : PlanUsage.fromJson(json['plan'] as Map<String, dynamic>),
  appName: json['app_name'] as String? ?? 'Achadinho Pro',
);

Map<String, dynamic> _$MeToJson(_Me instance) => <String, dynamic>{
  'user': instance.user.toJson(),
  'account': instance.account?.toJson(),
  'signup': instance.signup.toJson(),
  'plan': instance.plan?.toJson(),
  'app_name': instance.appName,
};

_AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) =>
    _AuthResponse(
      token: json['token'] as String,
      tokenType: json['token_type'] as String? ?? 'Bearer',
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      user: AppUser.fromJson(json['user'] as Map<String, dynamic>),
      account: json['account'] == null
          ? null
          : Account.fromJson(json['account'] as Map<String, dynamic>),
      signup: json['signup'] == null
          ? const SignupInfo()
          : SignupInfo.fromJson(json['signup'] as Map<String, dynamic>),
      plan: json['plan'] == null
          ? null
          : PlanUsage.fromJson(json['plan'] as Map<String, dynamic>),
      appName: json['app_name'] as String? ?? 'Achadinho Pro',
    );

Map<String, dynamic> _$AuthResponseToJson(_AuthResponse instance) =>
    <String, dynamic>{
      'token': instance.token,
      'token_type': instance.tokenType,
      'expires_at': instance.expiresAt?.toIso8601String(),
      'user': instance.user.toJson(),
      'account': instance.account?.toJson(),
      'signup': instance.signup.toJson(),
      'plan': instance.plan?.toJson(),
      'app_name': instance.appName,
    };
