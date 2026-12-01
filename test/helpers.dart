import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:achadinhopro/core/api/api_client.dart';
import 'package:achadinhopro/core/api/token_storage.dart';
import 'package:achadinhopro/data/api_repository.dart';
import 'package:dio/dio.dart';

Map<String, dynamic> fixture(String name) =>
    jsonDecode(File('test/fixtures/$name.json').readAsStringSync()) as Map<String, dynamic>;

/// Uma chamada que o servidor falso recebeu.
class Call {
  Call(this.method, this.path, this.query, this.headers, this.body);
  final String method;
  final String path;
  final Map<String, dynamic> query;
  final Map<String, dynamic> headers;
  final Object? body;
}

typedef Reply = (int status, Object? body);

/// Servidor falso: responde por "MÉTODO /caminho".
class FakeServer implements HttpClientAdapter {
  FakeServer(this.routes);

  final Map<String, Reply Function(Call call)> routes;
  final calls = <Call>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    Object? body;
    if (requestStream != null) {
      final bytes = await requestStream.expand((b) => b).toList();
      if (bytes.isNotEmpty) body = jsonDecode(utf8.decode(bytes));
    }
    final path = options.uri.path.replaceFirst('/api/v1', '');
    final call = Call(options.method, path, options.uri.queryParameters, options.headers, body);
    calls.add(call);
    final handler = routes['${options.method} $path'];
    final (status, data) = handler == null ? (404, {'detail': 'Not Found'}) : handler(call);
    return ResponseBody.fromString(
      data == null ? '' : jsonEncode(data),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, Object> apiError(String code, String message, [Map<String, Object> extra = const {}]) => {
      'detail': {'code': code, 'message': message, ...extra},
    };

({ApiRepository api, ApiClient client, MemoryTokenStorage storage, FakeServer server}) makeApi(
  Map<String, Reply Function(Call call)> routes, {
  String? token = 'ap_teste_123',
}) {
  final server = FakeServer(routes);
  final storage = MemoryTokenStorage(token);
  final client = ApiClient(baseUrl: 'https://bot.exemplo.com.br/api/v1', storage: storage, adapter: server);
  return (api: ApiRepository(client), client: client, storage: storage, server: server);
}
