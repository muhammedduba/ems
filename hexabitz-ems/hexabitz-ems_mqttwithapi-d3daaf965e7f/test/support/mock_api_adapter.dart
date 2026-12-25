import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ems_mock_server/ems_mock_server.dart';
import 'package:shelf/shelf.dart' as shelf;

/// Hands the dashboard's Dio requests straight to the mock API's handler,
/// in the same process, so screenshot runs show the mock server's answers
/// without opening a socket (widget tests block real network calls).
class MockApiAdapter implements HttpClientAdapter {
  MockApiAdapter(this.api);
  final EmsApi api;

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final bytes = <int>[];
    if (requestStream != null) {
      await for (final c in requestStream) {
        bytes.addAll(c);
      }
    }
    final headers = <String, String>{
      for (final e in options.headers.entries) e.key.toLowerCase(): '${e.value}',
    };
    if (options.contentType != null) headers['content-type'] = options.contentType!;
    final request = shelf.Request(options.method, options.uri,
        headers: headers, body: bytes);
    final response = await api.handler(request);
    final body = await response.read().fold<List<int>>([], (a, b) => a..addAll(b));
    return ResponseBody.fromBytes(
      Uint8List.fromList(body),
      response.statusCode,
      headers: {
        for (final e in response.headers.entries) e.key: [e.value],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
