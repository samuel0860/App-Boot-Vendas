import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'me.freezed.dart';
part 'me.g.dart';

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required int id,
    required String username,
    String? email,
    @Default(false) bool isSuperuser,
    @Default(false) bool totpEnabled,
    String? googleEmail,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);
}

@freezed
abstract class Account with _$Account {
  const factory Account({
    required int id,
    required String name,
    required String plan,
    String? phone,
    String? document,
    DateTime? deletionRequestedAt,
  }) = _Account;

  factory Account.fromJson(Map<String, dynamic> json) => _$AccountFromJson(json);
}

/// Cadastro e aceite dos termos (LGPD).
@freezed
abstract class SignupInfo with _$SignupInfo {
  const SignupInfo._();

  const factory SignupInfo({
    @Default(<String>[]) List<String> missing,
    String? termsVersion,
    DateTime? termsAcceptedAt,
    String? termsUrl,
    String? privacyUrl,
  }) = _SignupInfo;

  bool get complete => missing.isEmpty;

  factory SignupInfo.fromJson(Map<String, dynamic> json) => _$SignupInfoFromJson(json);
}

/// Plano atual e uso de hoje (`plan` no /me e `current` no /plans).
@freezed
abstract class PlanUsage with _$PlanUsage {
  const PlanUsage._();

  const factory PlanUsage({
    required String key,
    required String name,
    @MoneyConverter() required Decimal price,
    int? maxOfferBots,
    @Default(false) bool whatsapp,
    int? dailyPosts,
    @Default(0) int postsToday,
    int? postsLeft,
    @Default(false) bool limitReached,
    DateTime? paidUntil,
  }) = _PlanUsage;

  /// `daily_posts == null` = sem limite.
  bool get limited => dailyPosts != null;

  double get usage => (dailyPosts == null || dailyPosts == 0) ? 0 : (postsToday / dailyPosts!).clamp(0, 1).toDouble();

  factory PlanUsage.fromJson(Map<String, dynamic> json) => _$PlanUsageFromJson(json);
}

@freezed
abstract class Me with _$Me {
  const factory Me({
    required AppUser user,
    Account? account,
    @Default(SignupInfo()) SignupInfo signup,
    PlanUsage? plan,
    @Default('Achadinho Pro') String appName,
  }) = _Me;

  factory Me.fromJson(Map<String, dynamic> json) => _$MeFromJson(json);
}

/// Resposta do login, do Google, da Apple e da criação de conta.
@freezed
abstract class AuthResponse with _$AuthResponse {
  const AuthResponse._();

  const factory AuthResponse({
    required String token,
    @Default('Bearer') String tokenType,
    DateTime? expiresAt,
    required AppUser user,
    Account? account,
    @Default(SignupInfo()) SignupInfo signup,
    PlanUsage? plan,
    @Default('Achadinho Pro') String appName,
  }) = _AuthResponse;

  Me get me => Me(user: user, account: account, signup: signup, plan: plan, appName: appName);

  factory AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);

  /// O token nunca aparece em log.
  @override
  String toString() => 'AuthResponse(user: ${user.id})';
}
