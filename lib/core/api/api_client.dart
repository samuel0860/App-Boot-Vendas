import 'package:dio/dio.dart';

import 'api_exception.dart';
import 'token_storage.dart';

typedef SignupRequiredCallback = void Function(List<String> missing);

/// Cliente HTTP da API v1.
///
/// O interceptador faz três coisas:
/// - coloca `Authorization: Bearer ap_...` em toda chamada;
/// - `401`: apaga o token e avisa a sessão (o app volta para o login);
/// - `403 signup_required`: avisa a sessão (o app abre "Complete seu cadastro").
class ApiClient {
  ApiClient({
    required String baseUrl,
    required this.storage,
    this.onUnauthorized,
    this.onSignupRequired,
    HttpClientAdapter? adapter,
  }) : dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 40),
          sendTimeout: const Duration(seconds: 20),
          contentType: Headers.jsonContentType,
          responseType: ResponseType.json,
          headers: {'Accept': 'application/json'},
        )) {
    if (adapter != null) dio.httpClientAdapter = adapter;
    dio.interceptors.add(InterceptorsWrapper(onRequest: _onRequest, onError: _onError));
  }

  final Dio dio;
  final TokenStorage storage;
  void Function()? onUnauthorized;
  SignupRequiredCallback? onSignupRequired;

  /// Chamadas de login: aqui o 401 significa senha errada / 2FA, não sessão expirada.
  static bool _isLoginCall(String path) =>
      path.startsWith('/auth/') && !path.startsWith('/auth/logout');

  Future<void> _onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await storage.read();
    if (token != null && token.isNotEmpty && options.extra['public'] != true) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  Future<void> _onError(DioException e, ErrorInterceptorHandler handler) async {
    final status = e.response?.statusCode;
    final path = e.requestOptions.path;
    if (status == 401 && !_isLoginCall(path) && e.requestOptions.extra['public'] != true) {
      await storage.clear();
      onUnauthorized?.call();
    } else if (status == 403) {
      final api = ApiException.fromResponse(status, e.response?.data);
      if (api.code == 'signup_required') onSignupRequired?.call(api.missing);
    }
    handler.next(e);
  }

  Future<T> _wrap<T>(Future<Response<Object?>> Function() call, T Function(Object? data) parse) async {
    try {
      final response = await call();
      return parse(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<T> get<T>(String path, T Function(Object? data) parse,
          {Map<String, dynamic>? query, bool public = false}) =>
      _wrap(() => dio.get<Object?>(path, queryParameters: query, options: Options(extra: {'public': public})), parse);

  Future<T> post<T>(String path, T Function(Object? data) parse, {Object? body}) =>
      _wrap(() => dio.post<Object?>(path, data: body ?? const <String, dynamic>{}), parse);

  Future<T> put<T>(String path, T Function(Object? data) parse, {Object? body}) =>
      _wrap(() => dio.put<Object?>(path, data: body ?? const <String, dynamic>{}), parse);

  Future<T> patch<T>(String path, T Function(Object? data) parse, {Object? body}) =>
      _wrap(() => dio.patch<Object?>(path, data: body ?? const <String, dynamic>{}), parse);

  Future<void> delete(String path) => _wrap(() => dio.delete<Object?>(path), (_) {});

  Future<T> deleteWith<T>(String path, T Function(Object? data) parse, {Object? body}) =>
      _wrap(() => dio.delete<Object?>(path, data: body), parse);

  /// Envio de arquivo (multipart), ex.: imagem de produto.
  Future<T> upload<T>(String path, T Function(Object? data) parse,
          {required String field, required List<int> bytes, required String filename, Map<String, dynamic> fields = const {}}) =>
      _wrap(
        () => dio.post<Object?>(path,
            data: FormData.fromMap({...fields, field: MultipartFile.fromBytes(bytes, filename: filename)})),
        parse,
      );
}

Map<String, dynamic> asMap(Object? data) => Map<String, dynamic>.from(data as Map);
