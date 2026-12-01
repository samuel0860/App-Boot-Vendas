import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_settings.freezed.dart';
part 'account_settings.g.dart';

@freezed
abstract class AccountUser with _$AccountUser {
  const factory AccountUser({
    required int id,
    @Default('') String username,
    String? email,
    @Default(false) bool isSuperuser,
    String? role,
    DateTime? lastLoginAt,
  }) = _AccountUser;

  factory AccountUser.fromJson(Map<String, dynamic> json) => _$AccountUserFromJson(json);
}

@freezed
abstract class AccountData with _$AccountData {
  const factory AccountData({
    String? name,
    String? email,
    String? phone,
    String? documentKind,
    String? document,
    String? termsVersion,
    DateTime? termsAcceptedAt,
    @Default(false) bool canEdit,
    String? termsUrl,
    String? privacyUrl,
  }) = _AccountData;

  factory AccountData.fromJson(Map<String, dynamic> json) => _$AccountDataFromJson(json);
}

@freezed
abstract class DeletionInfo with _$DeletionInfo {
  const factory DeletionInfo({DateTime? requestedAt, @Default(false) bool canRequest}) = _DeletionInfo;

  factory DeletionInfo.fromJson(Map<String, dynamic> json) => _$DeletionInfoFromJson(json);
}

@freezed
abstract class TwoFactorInfo with _$TwoFactorInfo {
  const factory TwoFactorInfo({@Default(false) bool enabled, @Default(false) bool recommended}) = _TwoFactorInfo;

  factory TwoFactorInfo.fromJson(Map<String, dynamic> json) => _$TwoFactorInfoFromJson(json);
}

@freezed
abstract class LinkedLogin with _$LinkedLogin {
  const factory LinkedLogin({@Default(false) bool available, @Default(false) bool linked, String? email}) = _LinkedLogin;

  factory LinkedLogin.fromJson(Map<String, dynamic> json) => _$LinkedLoginFromJson(json);
}

@freezed
abstract class TelegramLinkCode with _$TelegramLinkCode {
  const factory TelegramLinkCode({required String code, DateTime? expiresAt, @Default('') String command}) = _TelegramLinkCode;

  factory TelegramLinkCode.fromJson(Map<String, dynamic> json) => _$TelegramLinkCodeFromJson(json);
}

@freezed
abstract class TelegramInfo with _$TelegramInfo {
  const factory TelegramInfo({
    @Default(<int>[]) List<int> linkedIds,
    @Default(<int>[]) List<int> envIds,
    @Default(false) bool canUnlink,
    String? botUsername,
    TelegramLinkCode? linkCode,
  }) = _TelegramInfo;

  factory TelegramInfo.fromJson(Map<String, dynamic> json) => _$TelegramInfoFromJson(json);
}

@freezed
abstract class AlertsInfo with _$AlertsInfo {
  const factory AlertsInfo({@Default(false) bool enabled, int? dailySummaryHour}) = _AlertsInfo;

  factory AlertsInfo.fromJson(Map<String, dynamic> json) => _$AlertsInfoFromJson(json);
}

/// GET /account — tudo o que a página "Minha conta" do site mostra.
@freezed
abstract class AccountSettings with _$AccountSettings {
  const factory AccountSettings({
    required AccountUser user,
    @Default(AccountData()) AccountData data,
    @Default(DeletionInfo()) DeletionInfo deletion,
    @Default(TwoFactorInfo()) TwoFactorInfo twoFactor,
    @Default(LinkedLogin()) LinkedLogin google,
    @Default(LinkedLogin()) LinkedLogin apple,
    @Default(TelegramInfo()) TelegramInfo telegram,
    AlertsInfo? alerts,
  }) = _AccountSettings;

  factory AccountSettings.fromJson(Map<String, dynamic> json) => _$AccountSettingsFromJson(json);
}

/// Passo 1 da verificação em duas etapas.
@freezed
abstract class TwoFactorSetup with _$TwoFactorSetup {
  const factory TwoFactorSetup({
    required String secret,
    String? secretFormatted,
    required String otpauthUri,
    required String setupToken,
    DateTime? expiresAt,
  }) = _TwoFactorSetup;

  factory TwoFactorSetup.fromJson(Map<String, dynamic> json) => _$TwoFactorSetupFromJson(json);

  @override
  String toString() => 'TwoFactorSetup()'; // segredo nunca em log
}

@freezed
abstract class RoleOption with _$RoleOption {
  const factory RoleOption({required String key, @Default('') String label, String? description}) = _RoleOption;

  factory RoleOption.fromJson(Map<String, dynamic> json) => _$RoleOptionFromJson(json);
}

/// Acesso (administrador) da conta.
@freezed
abstract class AdminAccess with _$AdminAccess {
  const factory AdminAccess({
    required int id,
    @Default('') String username,
    String? email,
    @Default(false) bool isSuperuser,
    String? role,
    String? roleLabel,
    @Default(true) bool isActive,
    DateTime? lastLoginAt,
    DateTime? createdAt,
    @Default(false) bool isMe,
    @Default(false) bool canToggle,
  }) = _AdminAccess;

  factory AdminAccess.fromJson(Map<String, dynamic> json) => _$AdminAccessFromJson(json);
}

@freezed
abstract class AdminsResponse with _$AdminsResponse {
  const factory AdminsResponse({
    @Default(<AdminAccess>[]) List<AdminAccess> items,
    @Default(<RoleOption>[]) List<RoleOption> roles,
    String? passwordRule,
    String? usernameRule,
  }) = _AdminsResponse;

  factory AdminsResponse.fromJson(Map<String, dynamic> json) => _$AdminsResponseFromJson(json);
}
