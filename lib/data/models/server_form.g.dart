// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_form.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FieldOption _$FieldOptionFromJson(Map<String, dynamic> json) => _FieldOption(
  value: stringOrNull(json['value']),
  label: json['label'] as String? ?? '',
  description: json['description'] as String?,
);

Map<String, dynamic> _$FieldOptionToJson(_FieldOption instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
      'description': instance.description,
    };

_ServerField _$ServerFieldFromJson(Map<String, dynamic> json) => _ServerField(
  key: json['key'] as String,
  label: json['label'] as String? ?? '',
  type: json['type'] as String? ?? 'text',
  maxLength: (json['max_length'] as num?)?.toInt(),
  keyboard: json['keyboard'] as String?,
  placeholder: json['placeholder'] as String?,
  hint: json['hint'] as String?,
  value: _anyValue(json['value']),
  saved: json['saved'] as bool? ?? false,
  mask: json['mask'] as String?,
  required: json['required'] as bool? ?? false,
  options:
      (json['options'] as List<dynamic>?)
          ?.map((e) => FieldOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FieldOption>[],
);

Map<String, dynamic> _$ServerFieldToJson(_ServerField instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label': instance.label,
      'type': instance.type,
      'max_length': instance.maxLength,
      'keyboard': instance.keyboard,
      'placeholder': instance.placeholder,
      'hint': instance.hint,
      'value': instance.value,
      'saved': instance.saved,
      'mask': instance.mask,
      'required': instance.required,
      'options': instance.options.map((e) => e.toJson()).toList(),
    };
