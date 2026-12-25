/// A stand-in for the EMS API, for running and trying the dashboard
/// without the real server.
library;

import 'dart:io';

import 'package:shelf/shelf_io.dart' as io;

import 'src/api.dart';
import 'src/store.dart';

export 'src/api.dart' show EmsApi;
export 'src/store.dart' show EmsStore;

/// Starts the mock API on [port] (0 picks a free one).
Future<HttpServer> serveEms({
  String host = '0.0.0.0',
  int port = 5080,
  EmsStore? store,
  String? webRoot,
}) {
  final api = EmsApi(store ?? EmsStore(), webRoot: webRoot);
  return io.serve(api.handler, host, port);
}
