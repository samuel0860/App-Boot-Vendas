import 'package:dio/dio.dart';

/// Erro da API no formato `{"detail": {"message", "code"}}`.
/// O app decide o que fazer pelo [code] e mostra o [message] ao usuário.
class ApiException implements Exception {
  const ApiException(
      {required this.code, required this.message, this.status, this.errors = const [], this.missing = const [], this.fieldErrors = const {}});

  final int? status;
  final String code;
  final String message;

  /// Lista de problemas (`signup_invalid`).
  final List<String> errors;

  /// Campos que faltam no cadastro (`signup_required`).
  final List<String> missing;

  /// Erro por campo (`errors: [{field, message}]`).
  final Map<String, String> fieldErrors;

  static const offline = 'offline';
  static const timeout = 'timeout';
  static const server = 'server';
  static const unknown = 'unknown';
  static const validation = 'validation';

  bool get isOffline => code == offline || code == timeout;

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
        return const ApiException(code: offline, message: 'Sem internet. Confira sua conexão e tente de novo.');
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(code: timeout, message: 'O servidor demorou para responder. Tente de novo.');
      case DioExceptionType.badCertificate:
        return const ApiException(code: unknown, message: 'Conexão não segura. Tente de novo mais tarde.');
      case DioExceptionType.cancel:
        return const ApiException(code: 'cancelled', message: 'Cancelado.');
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        break;
    }
    final response = e.response;
    if (response == null) {
      return const ApiException(code: offline, message: 'Sem internet. Confira sua conexão e tente de novo.');
    }
    return ApiException.fromResponse(response.statusCode, response.data);
  }

  factory ApiException.fromResponse(int? status, Object? data) {
    final detail = data is Map ? data['detail'] : null;
    if (detail is Map) {
      return ApiException(
        status: status,
        code: (detail['code'] ?? unknown).toString(),
        message: (detail['message'] ?? _generic(status)).toString(),
        errors: _strings(detail['errors']),
        missing: _strings(detail['missing']),
        fieldErrors: _fields(detail['errors']),
      );
    }
    if (detail is String) {
      return ApiException(status: status, code: _codeFor(status), message: detail);
    }
    if (detail is List && status == 422) {
      // validação padrão do FastAPI
      return ApiException(status: status, code: validation, message: 'Confira os dados digitados e tente de novo.');
    }
    return ApiException(status: status, code: _codeFor(status), message: _generic(status));
  }

  static String _codeFor(int? status) => switch (status) {
        401 => 'unauthorized',
        403 => 'forbidden',
        404 => 'not_found',
        429 => 'too_many_attempts',
        _ when (status ?? 0) >= 500 => server,
        _ => unknown,
      };

  static String _generic(int? status) => switch (status) {
        401 => 'Sua sessão expirou. Entre de novo.',
        403 => 'Você não tem permissão para isso.',
        404 => 'Não encontrado.',
        429 => 'Muitas tentativas. Aguarde alguns minutos.',
        _ when (status ?? 0) >= 500 => 'O servidor está com problema. Tente de novo em instantes.',
        _ => 'Algo deu errado. Tente de novo.',
      };

  static List<String> _strings(Object? v) => v is List
      ? v.map((e) => e is Map ? '${e['message'] ?? e}' : e.toString()).toList()
      : v is Map
          ? v.values.map((e) => '$e').toList()
          : const [];

  /// `errors` como lista `[{field, message}]` ou como objeto `{campo: texto}`.
  static Map<String, String> _fields(Object? v) {
    if (v is Map) return v.map((k, e) => MapEntry('$k', '$e'));
    if (v is List) {
      return {
        for (final e in v)
          if (e is Map && e['field'] != null) '${e['field']}': '${e['message'] ?? ''}',
      };
    }
    return const {};
  }

  @override
  String toString() => 'ApiException($status, $code)';
}
