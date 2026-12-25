import 'dart:io';

import 'package:ems_mock_server/ems_mock_server.dart';

/// dart run bin/server.dart [--port 5080] [--web ../hexabitz-ems/.../build/web]
Future<void> main(List<String> args) async {
  String? arg(String name) {
    final i = args.indexOf(name);
    return i >= 0 && i + 1 < args.length ? args[i + 1] : null;
  }

  final port = int.tryParse(arg('--port') ?? '') ?? 5080;
  final web = arg('--web');
  final server = await serveEms(port: port, webRoot: web);
  stdout
    ..writeln('EMS mock API on http://localhost:${server.port}/api/')
    ..writeln('In the dashboard sign-in page press + and enter http://localhost:${server.port}')
    ..writeln('Sign in: admin / Admin@2026  (also operator / Operator@2026)');
  if (web != null) stdout.writeln('Dashboard: http://localhost:${server.port}/');
}
