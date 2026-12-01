import 'package:freezed_annotation/freezed_annotation.dart';

part 'bots.freezed.dart';
part 'bots.g.dart';

@freezed
abstract class BotSetupStep with _$BotSetupStep {
  const factory BotSetupStep({
    required String label,
    @Default(false) bool done,
    @Default(false) bool optional,
  }) = _BotSetupStep;

  factory BotSetupStep.fromJson(Map<String, dynamic> json) => _$BotSetupStepFromJson(json);
}

@freezed
abstract class BotSetup with _$BotSetup {
  const factory BotSetup({
    @Default(0) int done,
    @Default(0) int required,
    @Default(<BotSetupStep>[]) List<BotSetupStep> steps,
  }) = _BotSetup;

  factory BotSetup.fromJson(Map<String, dynamic> json) => _$BotSetupFromJson(json);
}

/// Situação do bot: `ok`, `warn`, `off` ou `setup`.
enum BotLevel { ok, warn, off, setup, unknown }

BotLevel botLevelFrom(String value) =>
    BotLevel.values.firstWhere((l) => l.name == value, orElse: () => BotLevel.unknown);

@freezed
abstract class Bot with _$Bot {
  const Bot._();

  const factory Bot({
    required int id,
    required String name,
    @Default(false) bool isActive,
    String? telegramUsername,
    @Default('unknown') String level,
    @Default('') String levelLabel,
    @Default(<String>[]) List<String> problems,
    @Default(<String>[]) List<String> stores,
    @Default(0) int telegramTargets,
    @Default(0) int whatsappTargets,
    @JsonKey(name: 'posted_24h') @Default(0) int posted24h,
    @JsonKey(name: 'whatsapp_24h') @Default(0) int whatsapp24h,
    @Default(0) int queued,
    @Default(0) int waiting,
    DateTime? lastPostAt,
    DateTime? nextSearchAt,
    @Default(BotSetup()) BotSetup setup,
  }) = _Bot;

  BotLevel get levelEnum => botLevelFrom(level);

  factory Bot.fromJson(Map<String, dynamic> json) => _$BotFromJson(json);
}

@freezed
abstract class BotsResponse with _$BotsResponse {
  const factory BotsResponse({
    @Default(true) bool offersModuleOnline,
    @Default(<Bot>[]) List<Bot> items,
  }) = _BotsResponse;

  factory BotsResponse.fromJson(Map<String, dynamic> json) => _$BotsResponseFromJson(json);
}
