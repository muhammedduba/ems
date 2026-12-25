import 'dart:convert';
import 'dart:io';

import 'package:ems_mock_server/ems_mock_server.dart';
import 'package:http/http.dart' as http;
import 'package:test/test.dart';

void main() {
  late HttpServer server;
  late String base;
  late String token;

  Map<String, String> auth([bool json = false]) => {
        'Authorization': 'Bearer $token',
        if (json) 'Content-Type': 'application/json',
      };

  setUpAll(() async {
    server = await serveEms(host: 'localhost', port: 0);
    base = 'http://localhost:${server.port}/api/';
    final r = await http.post(Uri.parse('${base}Account/Login?username=admin&password=Admin@2026'));
    token = (jsonDecode(r.body) as Map)['token'] as String;
  });
  tearDownAll(() => server.close(force: true));

  test('wrong password gets a 400 with a message', () async {
    final r = await http.post(Uri.parse('${base}Account/Login?username=admin&password=nope'));
    expect(r.statusCode, 400);
    expect(jsonDecode(r.body)['message'], isNotEmpty);
  });

  test('routes need a token', () async {
    final r = await http.get(Uri.parse('${base}City/GetAllCities'));
    expect(r.statusCode, 401);
  });

  test('lists come wrapped in result, with names filled in', () async {
    final r = await http.get(Uri.parse('${base}Building/GetCurentUserBuildings'), headers: auth());
    final list = jsonDecode(r.body)['result'] as List;
    expect(list, isNotEmpty);
    expect(list.first['cityName'], 'Aleppo');
  });

  test('save adds then updates, delete removes', () async {
    var r = await http.post(Uri.parse('${base}City/SetCity'),
        headers: auth(true), body: jsonEncode({'id': 0, 'name': 'Homs'}));
    final id = jsonDecode(r.body)['id'] as int;
    r = await http.post(Uri.parse('${base}City/SetCity'),
        headers: auth(true), body: jsonEncode({'id': id, 'name': 'Hama'}));
    expect(jsonDecode(r.body)['name'], 'Hama');
    r = await http.delete(Uri.parse('${base}City/DeleteCity?cityId=$id'), headers: auth());
    expect(r.statusCode, 200);
    r = await http.get(Uri.parse('${base}City/GetAllCities'), headers: auth());
    expect((jsonDecode(r.body)['result'] as List).any((c) => c['id'] == id), isFalse);
  });

  test('consumption groups by day and carries a benchmark', () async {
    final now = DateTime.now();
    final r = await http.post(Uri.parse('${base}Consumption/GetMeterConsumption'),
        headers: auth(true),
        body: jsonEncode({
          'meterIds': [1],
          'tagId': 0,
          'dateGroup': 2,
          'date1': now.subtract(const Duration(days: 6)).toIso8601String(),
          'date2': now.toIso8601String(),
        }));
    final body = jsonDecode(r.body) as Map;
    expect((body['graph']['details'] as List).length, 7);
    expect(body['benchmark'], greaterThan(0));
  });

  test('CORS preflight is answered', () async {
    final c = HttpClient();
    final req = await c.openUrl('OPTIONS', Uri.parse('${base}City/GetAllCities'));
    final res = await req.close();
    expect(res.statusCode, 204);
    expect(res.headers.value('access-control-allow-origin'), '*');
    c.close();
  });
}
