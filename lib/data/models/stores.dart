import 'package:freezed_annotation/freezed_annotation.dart';

import 'server_form.dart';

part 'stores.freezed.dart';
part 'stores.g.dart';

@freezed
abstract class StoreActions with _$StoreActions {
  const factory StoreActions({
    @Default(false) bool save,
    @Default(false) bool test,
    @Default(false) bool connect,
    @Default(false) bool disconnect,
  }) = _StoreActions;

  factory StoreActions.fromJson(Map<String, dynamic> json) => _$StoreActionsFromJson(json);
}

@freezed
abstract class StoreOAuth with _$StoreOAuth {
  const factory StoreOAuth({
    @Default(false) bool connected,
    String? accountName,
    @Default(false) bool ready,
    String? redirectUri,
    @Default(<String>[]) List<String> steps,
  }) = _StoreOAuth;

  factory StoreOAuth.fromJson(Map<String, dynamic> json) => _$StoreOAuthFromJson(json);
}

/// Uma loja em "Lojas e APIs" (Shopee, Mercado Livre, Amazon, TikTok...). A lista vem da API.
@freezed
abstract class StoreItem with _$StoreItem {
  const factory StoreItem({
    required String key,
    required String name,
    @Default('key') String icon,

    /// configured, not_configured, app_saved, connected
    @Default('not_configured') String status,
    @Default('') String statusLabel,
    @Default(false) bool configured,
    String? description,
    String? helpUrl,
    @Default(<String>[]) List<String> notes,
    @Default(<ServerField>[]) List<ServerField> fields,
    @Default(StoreActions()) StoreActions actions,
    StoreOAuth? oauth,
  }) = _StoreItem;

  factory StoreItem.fromJson(Map<String, dynamic> json) => _$StoreItemFromJson(json);
}

@freezed
abstract class StoresResponse with _$StoresResponse {
  const factory StoresResponse({
    @Default(false) bool canEdit,
    @Default(true) bool offersModuleOnline,
    String? secretsNote,
    @Default(<StoreItem>[]) List<StoreItem> items,
  }) = _StoresResponse;

  factory StoresResponse.fromJson(Map<String, dynamic> json) => _$StoresResponseFromJson(json);
}

@freezed
abstract class TestStep with _$TestStep {
  const factory TestStep({
    @Default('') String step,
    @Default(false) bool ok,
    String? detail,
  }) = _TestStep;

  factory TestStep.fromJson(Map<String, dynamic> json) => _$TestStepFromJson(json);
}

@freezed
abstract class StoreTestResult with _$StoreTestResult {
  const factory StoreTestResult({
    @Default(false) bool ok,
    @Default(<TestStep>[]) List<TestStep> results,
  }) = _StoreTestResult;

  factory StoreTestResult.fromJson(Map<String, dynamic> json) => _$StoreTestResultFromJson(json);
}
