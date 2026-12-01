import 'package:decimal/decimal.dart';
import 'package:json_annotation/json_annotation.dart';

/// A API manda dinheiro como texto ("14.30"). Preço de plano pode vir como número (49).
/// Nunca passa por `double`.
Decimal parseMoney(Object value) {
  if (value is String) return Decimal.parse(value.trim().replaceAll(',', '.'));
  if (value is int) return Decimal.fromInt(value);
  if (value is num) return Decimal.parse(value.toString());
  throw FormatException('Valor em dinheiro inválido: $value');
}

class MoneyConverter implements JsonConverter<Decimal, Object> {
  const MoneyConverter();

  @override
  Decimal fromJson(Object json) => parseMoney(json);

  @override
  Object toJson(Decimal value) => value.toStringAsFixed(2);
}

class MoneyOrNullConverter implements JsonConverter<Decimal?, Object?> {
  const MoneyOrNullConverter();

  @override
  Decimal? fromJson(Object? json) => json == null ? null : parseMoney(json);

  @override
  Object? toJson(Decimal? value) => value?.toStringAsFixed(2);
}

/// Aceita número ou texto e devolve texto (ex.: `rating`, `sold`).
String? stringOrNull(Object? v) => v?.toString();
