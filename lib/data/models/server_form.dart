import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'server_form.freezed.dart';
part 'server_form.g.dart';

/// Opção de um campo "select" (vem da API).
@freezed
abstract class FieldOption with _$FieldOption {
  const factory FieldOption({
    @JsonKey(fromJson: stringOrNull) String? value,
    @Default('') String label,
    String? description,
  }) = _FieldOption;

  factory FieldOption.fromJson(Map<String, dynamic> json) => _$FieldOptionFromJson(json);
}

/// Campo de formulário descrito pelo servidor. O app não tem formulários fixos:
/// rótulo, tipo, teclado, dica e opções vêm daqui.
@freezed
abstract class ServerField with _$ServerField {
  const ServerField._();

  const factory ServerField({
    required String key,
    @Default('') String label,

    /// text, secret, url, number, select, bool, textarea...
    @Default('text') String type,
    int? maxLength,
    String? keyboard,
    String? placeholder,
    String? hint,
    @JsonKey(fromJson: _anyValue) Object? value,
    @Default(false) bool saved,
    String? mask,
    @Default(false) bool required,
    @Default(<FieldOption>[]) List<FieldOption> options,
  }) = _ServerField;

  bool get isSecret => type == 'secret' || type == 'password';
  bool get isSelect => type == 'select';
  bool get isBool => type == 'bool' || type == 'boolean' || type == 'checkbox';
  bool get isMultiline => type == 'textarea' || type == 'multiline';

  String get textValue => value == null ? '' : value.toString();

  factory ServerField.fromJson(Map<String, dynamic> json) => _$ServerFieldFromJson(json);
}

Object? _anyValue(Object? v) => v;
