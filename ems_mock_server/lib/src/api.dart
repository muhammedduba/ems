import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:mime/mime.dart';
import 'package:shelf/shelf.dart';

import 'clock.dart';
import 'store.dart';

typedef Row = Map<String, dynamic>;

class _Crud {
  const _Crud(this.collection, this.queryKey, {this.idKey = 'id'});
  final String collection;
  final String queryKey;
  final String idKey;
}

/// Answers the same routes as the EMS .NET API (under /api/), in the same
/// shapes the dashboard's models read.
class EmsApi {
  EmsApi(this.store, {this.webRoot});

  final EmsStore store;

  /// Optional folder with the dashboard's web build, served at /.
  final String? webRoot;

  /// Log in names and passwords (demo only).
  final Map<String, String> passwords = {
    'admin': 'Admin@2026',
    'operator': 'Operator@2026',
    'rami.k': 'Owner@2026',
    'sara.n': 'Rental@2026',
    'omar.d': 'Owner@2026',
    'huda.s': 'Rental@2026',
  };

  // GET list, POST save, DELETE by query parameter.
  static const Map<String, String> _lists = {
    'City/GetAllCities': 'cities',
    'Building/GetCurentUserBuildings': 'buildings',
    'Apartment/GetCurrentUserApartments': 'apartments',
    'Floor/GetCurrentUserFloors': 'floors',
    'Section/GetCurrentUserSections': 'sections',
    'DB/GetCurrentUserDBs': 'dbs',
    'SMDB/GetCurrentUserSMDBs': 'smdbs',
    'MDB/GetCurrentUserMDBs': 'mdbs',
    'CommonLocation/GetCurrentUserCommonLocations': 'commonLocations',
    'MeterType/GetMeterTypes': 'meterTypes',
    'Interface/GetInterfaces': 'interfaces',
    'Tag/GetTags': 'tags',
    'Setting/GetSettings': 'settings',
    'Parameter/GetParameters': 'parameters',
    'ParameterGroup/GetParameterGroups': 'parameterGroups',
    'ParameterUnit/GetParameterUnits': 'parameterUnits',
    'Permission/GetRolesContents': 'roles',
    'Account/GetUsers': 'users',
  };

  static const Map<String, (String, String)> _saves = {
    'City/SetCity': ('cities', 'id'),
    'Building/SetBulding': ('buildings', 'id'),
    'Apartment/SetApartment': ('apartments', 'id'),
    'Floor/SetFloor': ('floors', 'id'),
    'Section/SetSection': ('sections', 'id'),
    'DB/SetDB': ('dbs', 'id'),
    'SMDB/SetSMDB': ('smdbs', 'id'),
    'MDB/SetMDB': ('mdbs', 'id'),
    'CommonLocation/SetCommonLocation': ('commonLocations', 'id'),
    'MeterType/GetMeterTypes': ('meterTypes', 'id'),
    'Interface/AddInterface': ('interfaces', 'id'),
    'Tag/SetTag': ('tags', 'id'),
    'Setting/SetSetting': ('settings', 'id'),
    'Parameter/SetParameter': ('parameters', 'id'),
    'ParameterGroup/SetParameterGroup': ('parameterGroups', 'id'),
    'ParameterUnit/SetparameterUnit': ('parameterUnits', 'id'),
    'Permission/ActionPermission': ('roles', 'roleId'),
    'Account/ActionUser': ('users', 'userId'),
    'Meter/SetMeter': ('meters', 'id'),
  };

  static const Map<String, _Crud> _deletes = {
    'City/DeleteCity': _Crud('cities', 'cityId'),
    'Building/DeleteBuilding': _Crud('buildings', 'buildingId'),
    'Apartment/DeleteApartment': _Crud('apartments', 'apartmentId'),
    'Floor/DeleteFloor': _Crud('floors', 'floorId'),
    'Section/DeleteSection': _Crud('sections', 'sectionId'),
    'DB/DeleteDB': _Crud('dbs', 'Id'),
    'SMDB/DeleteSMDB': _Crud('smdbs', 'id'),
    'MDB/DeleteMDB': _Crud('mdbs', 'id'),
    'CommonLocation/DeleteCommonLocation': _Crud('commonLocations', 'commonLocationId'),
    'Interface/DeleteInterface': _Crud('interfaces', 'id'),
    'Tag/DeleteTag': _Crud('tags', 'tagId'),
    'Parameter/DeleteParameter': _Crud('parameters', 'paramterId'),
    'ParameterGroup/DeleteParameterGroup': _Crud('parameterGroups', 'paramterGroupId'),
    'Meter/DeleteMeter': _Crud('meters', 'meterId'),
    'Alert/DeleteAlert': _Crud('alerts', 'alertId'),
    'Reporting/DeleteReport': _Crud('reports', 'reportId'),
    'Account/DeleteUser': _Crud('users', 'userId', idKey: 'userId'),
  };

  Handler get handler => const Pipeline().addMiddleware(_cors).addHandler(_route);

  Middleware get _cors => (inner) => (request) async {
        if (request.method == 'OPTIONS') {
          return Response(204, headers: _corsHeaders);
        }
        final r = await inner(request);
        return r.change(headers: _corsHeaders);
      };

  static const _corsHeaders = {
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
    'Access-Control-Allow-Headers': 'Authorization, Content-Type',
  };

  Response _json(Object? body, [int status = 200]) => Response(status,
      body: jsonEncode(body),
      headers: {'content-type': 'application/json; charset=utf-8'});

  Response _error(String message, [int status = 400]) =>
      _json({'message': message}, status);

  Future<Response> _route(Request request) async {
    final path = request.url.path;
    if (!path.startsWith('api/')) return _files(request);
    final route = path.substring(4);
    final q = request.url.queryParameters;

    if (route == 'Account/Login') return _login(q);

    final user = _auth(request);
    if (user == null) return _error('Your session has ended, please sign in again', 401);

    final method = request.method;
    Object? body;
    if ((method == 'POST' || method == 'PUT') &&
        (request.headers['content-type'] ?? '').contains('json')) {
      final text = await request.readAsString();
      body = text.isEmpty ? null : jsonDecode(text);
    }

    if (method == 'GET' && _lists.containsKey(route)) {
      return _json({'result': store.all(_lists[route]!)});
    }
    if (method == 'POST' && _saves.containsKey(route)) {
      final (collection, idKey) = _saves[route]!;
      if (body is! Map) return _error('The request body is missing');
      final row = Map<String, dynamic>.from(body);
      final saved = store.save(collection, _cleanFor(collection, row), idKey: idKey);
      return _json(saved);
    }
    if (method == 'DELETE' && _deletes.containsKey(route)) {
      final d = _deletes[route]!;
      final id = int.tryParse(q[d.queryKey] ?? q['id'] ?? '');
      if (!store.delete(d.collection, id, idKey: d.idKey)) {
        return _error('Nothing to delete with that id', 404);
      }
      return _json({'result': true});
    }

    switch (route) {
      case 'Dashboard/GetDashboardInfo':
        return _json(store.dashboard());
      case 'Account/ChangePassword':
        final name = user['username'] as String;
        if (passwords[name] != q['oldPassword']) {
          return _error('The current password is not correct');
        }
        passwords[name] = q['newPassword'] ?? '';
        return _json({'result': true});
      case 'Account/ChangeUserCredentials':
        final row = store.byId('users', user['userId'] as int, idKey: 'userId')!;
        final oldName = row['username'] as String;
        final newName = q['newUserName'];
        if (newName != null && newName.isNotEmpty && newName != oldName) {
          passwords[newName] = passwords.remove(oldName) ?? '';
          row['username'] = newName;
        }
        if ((q['newFirstName'] ?? '').isNotEmpty) row['firstName'] = q['newFirstName'];
        if ((q['newLastName'] ?? '').isNotEmpty) row['lastName'] = q['newLastName'];
        return _json(_client(row, request.headers['authorization']!.substring(7)));
      case 'Account/EndConsumerProperty':
        final row = store.byId('users', int.tryParse(q['consumerId'] ?? ''), idKey: 'userId');
        if (row == null) return _error('No such user', 404);
        row['apartmentId'] = null;
        return _json({'result': true});
      case 'Meter/GetMeters':
        return _json({'result': store.all('meters')});
      case 'Meter/GetNotParentMeters':
        return _json({
          'result': store.all('meters').where((m) => m['parentMeterId'] == null).toList()
        });
      case 'Meter/GetReads':
        final meter = store.byId('meters', int.tryParse(q['meterId'] ?? ''));
        if (meter == null) {
          return _json({
            'result': [
              for (final m in store.all('meters').take(6)) ...store.readings(m, count: 8),
            ]
          });
        }
        return _json({'result': store.readings(store.view('meters', meter))});
      case 'Interface/Reset':
        final i = store.byId('interfaces', int.tryParse(q['interfaceId'] ?? ''));
        if (i == null) return _error('No such interface', 404);
        i['isInitialized'] = false;
        return _json({'result': true});
      case 'Alert/GetAllAlerts':
        return _json({'result': store.all('alerts')});
      case 'Alert/MarkAsRead':
        final a = store.byId('alerts', int.tryParse(q['alertId'] ?? ''));
        if (a == null) return _error('No such alert', 404);
        a['isRead'] = true;
        return _json({'result': true});
      case 'Consumption/GetPageData':
        return _json({
          'meters': store.all('meters'),
          'tags': store.all('tags'),
          'types': store.all('meterTypes'),
          'dateGroups': [1, 2, 3, 4, 5],
        });
      case 'Consumption/GetMeterConsumption':
      case 'Analysis/MultiDateConsumption':
        return _consumption(body);
      case 'Analysis/GetPageData':
        return _json({
          'meters': store.all('meters'),
          'parameters': store.all('parameters'),
          'meterTypes': store.all('meterTypes'),
          'parameterGroups': store.all('parameterGroups'),
          'tags': store.all('tags'),
        });
      case 'Analysis/MultipleMeterReport':
        return _multipleMeters(body);
      case 'Analysis/ParameterReport':
        return _parameterReport(body);
      case 'Parameter/ImportFromJson':
        return _importParameters(body);
      case 'Reporting/GetReports':
        return _json({'result': store.all('reports')});
      case 'Reporting/GetReport':
        final reports = store.all('reports');
        return _json(reports.isEmpty ? {} : reports.last);
      case 'Reporting/SetReport':
        return _saveReport(request, q['name'] ?? 'Report', user);
    }
    return _error('No such route: ${request.method} /api/$route', 404);
  }

  Row? _auth(Request r) {
    final h = r.headers['authorization'] ?? '';
    if (!h.startsWith('Bearer ')) return null;
    final s = store.sessions[h.substring(7)];
    if (s == null) return null;
    return store.byId('users', s['userId'] as int, idKey: 'userId');
  }

  Row _client(Row user, String token) => {
        'userId': user['userId'],
        'username': user['username'],
        'firstName': user['firstName'],
        'lastName': user['lastName'],
        // The dashboard treats 1 as admin and everything else as a user.
        'userRole': user['role'] == 1 ? 1 : 2,
        'token': token,
      };

  Response _login(Map<String, String> q) {
    final name = q['username'] ?? '';
    final pass = q['password'] ?? '';
    if (passwords[name] == null || passwords[name] != pass) {
      return _error('The username or password is not correct');
    }
    final user = store.all('users').firstWhere((u) => u['username'] == name);
    final token = store.issueToken(user);
    return _json(_client(user, token));
  }

  /// The dashboard sends names the store fills in itself; keep only ids.
  Row _cleanFor(String collection, Row row) {
    if (collection == 'meters') {
      for (final k in ['registrationDate', 'outOfServiceDate']) {
        final v = row[k];
        if (v is! String || DateTime.tryParse(v) == null) {
          row[k] = k == 'registrationDate' ? isoDate(store.now()) : noDate;
        }
      }
      row['parameterGroupId'] ??= row['meterTypeId'];
    }
    if (collection == 'users') {
      final name = row['username'] as String?;
      final pass = row['password'] as String?;
      if (name != null && pass != null && pass.isNotEmpty) passwords[name] = pass;
      row.remove('password');
    }
    return row;
  }

  List<int> _ints(Object? v) => [
        if (v is List)
          for (final x in v)
            if (x is num) x.toInt(),
      ];

  DateTime _date(Object? v, DateTime fallback) =>
      (v is String ? DateTime.tryParse(v) : null) ?? fallback;

  List<Row> _pickMeters(List<int> ids, List<int> tagIds) {
    final meters = store.all('meters');
    final wanted = ids.where((i) => i != 0).toSet();
    final tags = tagIds.where((i) => i != 0).toSet();
    if (tags.isNotEmpty) {
      return meters.where((m) => tags.contains(m['tagId'])).toList();
    }
    return meters.where((m) => wanted.contains(m['id'])).toList();
  }

  int _mainType(List<Row> meters) =>
      meters.isEmpty ? 1 : meters.first['meterTypeId'] as int;

  String _title(List<Row> meters) {
    if (meters.isEmpty) return 'Consumption';
    if (meters.length == 1) return '${meters.first['name']}';
    return '${meters.first['meterType']} consumption, ${meters.length} meters';
  }

  Response _consumption(Object? body) {
    if (body is! Map) return _error('The request body is missing');
    final tagId = (body['tagId'] as num?)?.toInt() ?? 0;
    final meters = _pickMeters(_ints(body['meterIds']), [tagId]);
    final t = store.now();
    final from = _date(body['date1'], t.subtract(const Duration(days: 7)));
    final to = _date(body['date2'], t);
    final group = (body['dateGroup'] as num?)?.toInt() ?? 2;
    final type = _mainType(meters);
    return _json({
      'meterIds': [for (final m in meters) m['id']],
      'date1': body['date1'],
      'date2': body['date2'],
      'tagId': tagId,
      'dateGroup': group,
      'benchmark': store.dailyBenchmark(type) * meters.length,
      'graph': {
        'graphName': _title(meters),
        'unit': EmsStore.unitOf(type),
        'details': store.series(meters, from, to, group),
      },
    });
  }

  Response _multipleMeters(Object? body) {
    if (body is! Map) return _error('The request body is missing');
    final t = store.now();
    final from = _date(body['date1'], t.subtract(const Duration(days: 7)));
    final to = _date(body['date2'], t);
    final group = (body['dateGrouping'] as num?)?.toInt() ?? 2;
    final tagIds = _ints(body['tagIds']).where((i) => i != 0).toList();
    final out = <Row>[];
    if (tagIds.isNotEmpty) {
      for (final tag in tagIds) {
        final ms = _pickMeters(const [], [tag]);
        out.add(_report(ms, from, to, group, tagId: tag));
      }
    } else {
      for (final m in _pickMeters(_ints(body['meterIds']), const [])) {
        out.add(_report([m], from, to, group));
      }
    }
    return _json({'result': out});
  }

  Row _report(List<Row> ms, DateTime from, DateTime to, int group, {int tagId = 0}) {
    final type = _mainType(ms);
    return {
      'meterIds': [for (final m in ms) m['id']],
      'tagId': tagId,
      'dateGroup': group,
      'benchmark': store.dailyBenchmark(type) * ms.length,
      'graph': {
        'graphName': 'Consumption comparison',
        'unit': EmsStore.unitOf(type),
        'details': store.series(ms, from, to, group),
      },
    };
  }

  Response _parameterReport(Object? body) {
    if (body is! Map) return _error('The request body is missing');
    final t = store.now();
    final from = _date(body['date1'], t.subtract(const Duration(days: 7)));
    final to = _date(body['date2'], t);
    final group = (body['dateGrouping'] as num?)?.toInt() ?? 2;
    final p = store.byId('parameters', (body['parameterId'] as num?)?.toInt());
    if (p == null) return _error('Pick a parameter first');
    final param = store.view('parameters', p);
    final meters = _pickMeters(_ints(body['meterIds']), _ints(body['tagIds']));
    final energy = param['isEnergy'] == true;
    return _json({
      'meterIds': [for (final m in meters) m['id']],
      'tagIds': _ints(body['tagIds']),
      'parameterId': param['id'],
      'date1': body['date1'],
      'date2': body['date2'],
      'dateGrouping': group,
      'benchmark': energy ? store.dailyBenchmark(_mainType(meters)) * meters.length : 0.0,
      'chartData': {
        'graphName': '${param['name']}',
        'unit': param['parameterUnitName'],
        'details': store.series(meters, from, to, group,
            value: (m, h) => store.parameterValue(p, m, h), average: !energy),
      },
    });
  }

  Response _importParameters(Object? body) {
    if (body is! Map) return _error('The request body is missing');
    final group = store.save('parameterGroups', {
      'id': (body['parameterGroupId'] as num?)?.toInt() ?? 0,
      'name': body['parameterGroupName'] ?? 'Imported group',
      'meterTypeId': (body['meterTypeId'] as num?)?.toInt() ?? 1,
      'startRegister': (body['startRegister'] as num?)?.toInt() ?? 0,
      'endRegister': (body['endRegister'] as num?)?.toInt() ?? 0,
    });
    Row? last;
    for (final p in (body['parameters'] as List? ?? const [])) {
      if (p is! Map) continue;
      last = store.save('parameters', {
        ...Map<String, dynamic>.from(p),
        'id': 0,
        'parameterGroupId': group['id'],
      });
    }
    return _json(last ?? group);
  }

  Future<Response> _saveReport(Request request, String name, Row user) async {
    final type = request.headers['content-type'] ?? '';
    final boundary = RegExp(r'boundary=(.+)$').firstMatch(type)?.group(1);
    var bytes = Uint8List(0);
    if (boundary != null) {
      final parts = MimeMultipartTransformer(boundary.replaceAll('"', ''))
          .bind(request.read());
      await for (final part in parts) {
        final chunks = <int>[];
        await for (final c in part) {
          chunks.addAll(c);
        }
        if ((part.headers['content-disposition'] ?? '').contains('reportFile')) {
          bytes = Uint8List.fromList(chunks);
        }
      }
    }
    final row = store.save('reports', {
      'id': 0,
      'name': name,
      'url': '',
      'date': isoDate(store.now()),
      'userId': user['userId'],
    });
    final path = 'Reports\\report_${row['id']}.pdf';
    store.byId('reports', row['id'] as int)!['url'] = path;
    store.files[path.replaceAll('\\', '/')] = bytes;
    return _json({...row, 'url': path});
  }

  Future<Response> _files(Request request) async {
    final path = request.url.path.replaceAll('//', '/');
    final f = store.files[path];
    if (f != null) {
      return Response.ok(f, headers: {'content-type': 'application/pdf'});
    }
    final root = webRoot;
    if (root != null) {
      var rel = path.isEmpty ? 'index.html' : path;
      if (rel.contains('..')) return Response.forbidden('');
      var file = File('$root/$rel');
      if (!file.existsSync()) file = File('$root/index.html');
      if (file.existsSync()) {
        return Response.ok(file.openRead(), headers: {
          'content-type': _mime(file.path),
          'cache-control': 'no-cache',
        });
      }
    }
    return _json({
      'name': 'EMS mock API',
      'routes': 'see /api/... ; sign in with POST /api/Account/Login?username=admin&password=Admin@2026',
    });
  }

  String _mime(String p) =>
      lookupMimeType(p) ??
      (p.endsWith('.wasm') ? 'application/wasm' : 'application/octet-stream');
}
