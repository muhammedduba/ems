import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'clock.dart';
import 'pdf.dart';

typedef Row = Map<String, dynamic>;

/// A name that a row shows next to one of its ids, filled in on every read
/// so a renamed city shows its new name in its buildings straight away.
class Join {
  const Join(this.idKey, this.nameKey, this.collection);
  final String idKey;
  final String nameKey;
  final String collection;
}

/// All the data the mock API serves, kept in memory.
///
/// The seed is fixed, so every start gives the same buildings, meters and
/// readings. Consumption is worked out from the clock, so charts always end
/// at "now" and the same question gets the same answer.
class EmsStore {
  EmsStore({DateTime Function()? now}) : now = now ?? DateTime.now {
    _seed();
  }

  final DateTime Function() now;
  final Map<String, List<Row>> _rows = {};
  final Map<String, int> _nextId = {};
  final Map<String, Uint8List> files = {};
  final Map<String, Row> sessions = {};

  static const Map<String, List<Join>> joins = {
    'buildings': [Join('cityId', 'cityName', 'cities')],
    'floors': [Join('buildingId', 'buildingName', 'buildings')],
    'sections': [Join('floorId', 'floorName', 'floors')],
    'apartments': [Join('sectionId', 'sectionName', 'sections')],
    'commonLocations': [Join('buildingId', 'buildingName', 'buildings')],
    'mdbs': [Join('buildingId', 'buildingName', 'buildings')],
    'smdbs': [Join('mdbId', 'mdbName', 'mdbs')],
    'dbs': [Join('smdbId', 'smdbName', 'smdbs')],
    'interfaces': [Join('buildingId', 'buildingName', 'buildings')],
    'parameterGroups': [Join('meterTypeId', 'meterTypeName', 'meterTypes')],
    'parameters': [
      Join('parameterGroupId', 'parameterGroupName', 'parameterGroups'),
      Join('parameterUnitId', 'parameterUnitName', 'parameterUnits'),
    ],
    'meters': [
      Join('emsInterfaceId', 'emsInterfaceName', 'interfaces'),
      Join('meterTypeId', 'meterType', 'meterTypes'),
      Join('buildingId', 'buildingName', 'buildings'),
      Join('apartmentId', 'apartmentName', 'apartments'),
      Join('commonLocationId', 'commonLocationName', 'commonLocations'),
      Join('parentMeterId', 'parentMeterName', 'meters'),
      Join('tagId', 'tagName', 'tags'),
      Join('dbId', 'dbName', 'dbs'),
      Join('parameterGroupId', 'parameterGroupName', 'parameterGroups'),
    ],
    'users': [
      Join('buildingId', 'buildingName', 'buildings'),
      Join('apartmentId', 'apartmentName', 'apartments'),
      Join('role', 'roleName', 'roleNames'),
    ],
  };

  static const parameterTypes = {
    0: 'double',
    1: 'integer',
    2: 'float',
    3: 'long',
    4: 'integer16',
    5: 'integer64',
  };

  // ---------------------------------------------------------------- reads

  List<Row> all(String collection) =>
      [for (final r in _rows[collection] ?? const <Row>[]) view(collection, r)];

  Row? byId(String collection, int? id, {String idKey = 'id'}) {
    if (id == null) return null;
    for (final r in _rows[collection] ?? const <Row>[]) {
      if (r[idKey] == id) return r;
    }
    return null;
  }

  String nameOf(String collection, int? id) {
    if (collection == 'roleNames') return roleName(id);
    final r = byId(collection, id);
    return (r?['name'] ?? r?['roleName'] ?? '') as String;
  }

  Row view(String collection, Row r) {
    final out = Map<String, dynamic>.from(r);
    for (final j in joins[collection] ?? const <Join>[]) {
      final id = out[j.idKey];
      out[j.nameKey] = (id == null || id == 0) ? null : nameOf(j.collection, id as int);
    }
    if (collection == 'parameters') {
      out['parameterTypeName'] = parameterTypes[out['parameterType']] ?? '';
    }
    if (collection == 'users') out['password'] = '';
    return out;
  }

  String roleName(int? role) {
    final r = byId('roles', role, idKey: 'roleId');
    return (r?['roleName'] as String?) ?? '';
  }

  // ---------------------------------------------------------------- writes

  int _take(String collection) {
    final n = _nextId[collection] ?? 1;
    _nextId[collection] = n + 1;
    return n;
  }

  /// Adds the row when its id is 0 or unknown, otherwise updates it.
  Row save(String collection, Row incoming, {String idKey = 'id'}) {
    final list = _rows.putIfAbsent(collection, () => []);
    final clean = Map<String, dynamic>.from(incoming)
      ..removeWhere((k, _) => (joins[collection] ?? const <Join>[])
          .any((j) => j.nameKey == k));
    final id = (clean[idKey] is num) ? (clean[idKey] as num).toInt() : 0;
    final existing = id == 0 ? null : byId(collection, id, idKey: idKey);
    if (existing != null) {
      existing.addAll(clean..[idKey] = id);
      return view(collection, existing);
    }
    final row = clean..[idKey] = _take(collection);
    list.add(row);
    return view(collection, row);
  }

  bool delete(String collection, int? id, {String idKey = 'id'}) {
    final list = _rows[collection];
    if (list == null || id == null) return false;
    final before = list.length;
    list.removeWhere((r) => r[idKey] == id);
    return list.length != before;
  }

  void _put(String collection, List<Row> rows, {String idKey = 'id'}) {
    _rows[collection] = rows;
    var maxId = 0;
    for (final r in rows) {
      maxId = math.max(maxId, (r[idKey] as int?) ?? 0);
    }
    _nextId[collection] = maxId + 1;
  }

  // ---------------------------------------------------------------- seed

  void _seed() {
    final t = now();

    _put('cities', [
      for (final (i, n) in const ['Aleppo', 'Damascus', 'Latakia', 'Dubai', 'Abu Dhabi'].indexed)
        {'id': i + 1, 'name': n},
    ]);

    const b = [
      ('Al Shahba Tower', 1, 'Al Shahba', 'Al Jamiliyah St 12', 'Shahba'),
      ('Citadel Business Park', 1, 'Al Aziziyah', 'Baron St 4', 'Citadel'),
      ('Mezzeh Residence', 2, 'Mezzeh', 'Autostrad Al Mezzeh 88', 'Mezzeh'),
      ('Corniche Plaza', 3, 'Al Mashrou Al Sabea', 'Corniche Rd 21', 'Corniche'),
      ('Marina Heights', 4, 'Dubai Marina', 'Al Marsa St 7', 'Marina'),
      ('Saadiyat Lofts', 5, 'Saadiyat Island', 'Cultural District 3', 'Saadiyat'),
    ];
    _put('buildings', [
      for (final (i, x) in b.indexed)
        {
          'id': i + 1,
          'name': x.$1,
          'cityId': x.$2,
          'address': x.$3,
          'streetAdress': x.$4,
          'validIps': ['10.0.${i + 1}.10', '10.0.${i + 1}.11'],
        },
    ]);

    final floors = <Row>[];
    final sections = <Row>[];
    final apartments = <Row>[];
    for (var bi = 1; bi <= b.length; bi++) {
      for (var f = 1; f <= 3; f++) {
        final fid = floors.length + 1;
        floors.add({'id': fid, 'name': 'Floor $f', 'buildingId': bi});
        for (final s in const ['East', 'West']) {
          final sid = sections.length + 1;
          sections.add({'id': sid, 'name': '$s wing F$f', 'floorId': fid});
          for (var a = 1; a <= 2; a++) {
            final no = f * 100 + (s == 'East' ? 0 : 10) + a;
            apartments.add({
              'id': apartments.length + 1,
              'name': 'Apt $no',
              'sectionId': sid,
              'roomNumber': no,
              'description': a == 1 ? '2 bedrooms' : '3 bedrooms',
            });
          }
        }
      }
    }
    _put('floors', floors);
    _put('sections', sections);
    _put('apartments', apartments);

    final common = <Row>[];
    for (var bi = 1; bi <= b.length; bi++) {
      for (final (n, d) in const [
        ('Lobby', 'Entrance and reception'),
        ('Parking', 'Underground car park'),
        ('Roof plant', 'Chillers and water tanks'),
      ]) {
        common.add({'id': common.length + 1, 'name': n, 'buildingId': bi, 'description': d});
      }
    }
    _put('commonLocations', common);

    final mdbs = <Row>[], smdbs = <Row>[], dbs = <Row>[];
    for (var bi = 1; bi <= b.length; bi++) {
      final m = mdbs.length + 1;
      mdbs.add({'id': m, 'name': 'MDB-$bi', 'buildingId': bi});
      for (var s = 1; s <= 2; s++) {
        final sm = smdbs.length + 1;
        smdbs.add({'id': sm, 'name': 'SMDB-$bi.$s', 'mdbId': m});
        for (var d = 1; d <= 2; d++) {
          dbs.add({'id': dbs.length + 1, 'name': 'DB-$bi.$s.$d', 'smdbId': sm});
        }
      }
    }
    _put('mdbs', mdbs);
    _put('smdbs', smdbs);
    _put('dbs', dbs);

    _put('tags', [
      for (final (i, n) in const ['Residential', 'Common areas', 'HVAC', 'Lighting', 'Retail'].indexed)
        {'id': i + 1, 'name': n},
    ]);
    _put('meterTypes', [
      {'id': 1, 'name': 'Electricity'},
      {'id': 2, 'name': 'Water'},
      {'id': 3, 'name': 'Gas'},
    ]);
    _put('parameterUnits', [
      for (final (i, n) in const ['kWh', 'kW', 'V', 'A', 'Hz', 'm³', 'm³/h', '°C'].indexed)
        {'id': i + 1, 'name': n},
    ]);
    _put('parameterGroups', [
      {'id': 1, 'name': 'Three-phase power meter', 'meterTypeId': 1, 'startRegister': 0, 'endRegister': 120},
      {'id': 2, 'name': 'Ultrasonic water meter', 'meterTypeId': 2, 'startRegister': 0, 'endRegister': 40},
      {'id': 3, 'name': 'Diaphragm gas meter', 'meterTypeId': 3, 'startRegister': 0, 'endRegister': 30},
    ]);
    _put('parameters', [
      _param(1, 'Active energy', 1, 1, true, 0, '0x0000'),
      _param(2, 'Active power', 1, 2, false, 2, '0x000C'),
      _param(3, 'Voltage L1', 1, 3, false, 2, '0x0014'),
      _param(4, 'Current L1', 1, 4, false, 2, '0x001A'),
      _param(5, 'Frequency', 1, 5, false, 2, '0x0046'),
      _param(6, 'Volume', 2, 6, true, 0, '0x0000'),
      _param(7, 'Flow rate', 2, 7, false, 2, '0x0004'),
      _param(8, 'Water temperature', 2, 8, false, 2, '0x0008'),
      _param(9, 'Gas volume', 3, 6, true, 0, '0x0000'),
      _param(10, 'Gas flow', 3, 7, false, 2, '0x0006'),
    ]);

    _put('interfaces', [
      for (var bi = 1; bi <= b.length; bi++)
        {
          'id': bi,
          'sn': 41020000 + bi * 7,
          'interfacePassword': '',
          'isInitialized': bi != 6,
          'name': 'Gateway ${b[bi - 1].$5}',
          'port': 502,
          'mac': '00:1B:44:11:3A:${(0xB0 + bi).toRadixString(16).toUpperCase()}',
          'iPv4': '10.0.$bi.20',
          'iPv6': 'fe80::21b:44ff:fe11:3a${bi}0',
          'buildingId': bi,
          'readingsInterval': 15,
          'communicationOptions': 'Modbus TCP',
          'connectionType': bi.isEven ? 1 : 0,
          'iP4Server': '10.0.0.2',
          'WithInitialization': false,
        },
    ]);

    // Meters: per building one main electricity meter, two flats, a chiller
    // feed, water and (not everywhere) gas.
    final meters = <Row>[];
    var serial = 22051000;
    for (var bi = 1; bi <= b.length; bi++) {
      final lobby = (bi - 1) * 3 + 1, roof = (bi - 1) * 3 + 3;
      final firstApt = (bi - 1) * 12 + 1;
      final db = (bi - 1) * 4 + 1;
      final reg = DateTime(2025, 1 + bi, 3 + bi, 9, 30);
      Row m(String name, int type, {int? apt, int? cl, int? parent, required int tag, int dbOff = 0}) {
        final row = {
          'id': meters.length + 1,
          'name': name,
          'serialNumber': serial++,
          'registrationDate': isoDate(reg.add(Duration(days: meters.length % 9))),
          'outOfServiceDate': noDate,
          'modBusAddress': meters.length % 30 + 1,
          'emsInterfaceId': bi,
          'meterTypeId': type,
          'buildingId': bi,
          'apartmentId': apt,
          'commonLocationId': cl,
          'parentMeterId': parent,
          'tagId': tag,
          'dbId': db + dbOff,
          'parameterGroupId': type,
        };
        meters.add(row);
        return row;
      }

      final short = b[bi - 1].$5;
      final main = m('$short main incomer', 1, cl: lobby, tag: 2);
      m('$short Apt ${apartments[firstApt - 1]['roomNumber']}', 1,
          apt: firstApt, parent: main['id'] as int, tag: 1, dbOff: 1);
      m('$short Apt ${apartments[firstApt + 4]['roomNumber']}', 1,
          apt: firstApt + 5, parent: main['id'] as int, tag: 1, dbOff: 2);
      m('$short chiller feed', 1, cl: roof, parent: main['id'] as int, tag: 3, dbOff: 3);
      m('$short water main', 2, cl: roof, tag: 2);
      if (bi != 5) m('$short gas line', 3, cl: lobby + 1, tag: 2);
    }
    _put('meters', meters);

    _put('settings', [
      {'id': 1, 'name': 'Daily Electricity Benchmark', 'value': '160', 'description': 'kWh per meter per day'},
      {'id': 2, 'name': 'Daily Water Benchmark', 'value': '6', 'description': 'm³ per meter per day'},
      {'id': 3, 'name': 'Daily Gas Benchmark', 'value': '9.5', 'description': 'm³ per meter per day'},
    ]);

    _put('roles', [
      for (final (i, n) in const ['Admin', 'Operator', 'Owner', 'Rental'].indexed)
        {
          'roleId': i + 1,
          'roleName': n,
          'contents': [
            for (final (ci, c) in const [
              'City', 'Building', 'Floor', 'Section', 'Apartment', 'Common Location',
              'MDB', 'SMDB', 'DB', 'Meter', 'Interface', 'Tag', 'Parameter',
              'Parameter Group', 'Reporting', 'User', 'Profile',
            ].indexed)
              {
                'content': ci + 1,
                'contentName': c,
                'canView': true,
                'canAdd': i < 2 || (i == 2 && c == 'Profile'),
                'canEdit': i < 2 || c == 'Profile',
                'canDownload': i < 3,
                'canDelete': i == 0,
              },
          ],
        },
    ], idKey: 'roleId');

    _put('users', [
      _user(1, 'admin', 1, 'Mohammad', 'Admin'),
      _user(2, 'operator', 2, 'Lina', 'Haddad'),
      _user(3, 'rami.k', 3, 'Rami', 'Khoury', b: 1, a: 1),
      _user(4, 'sara.n', 4, 'Sara', 'Nasser', b: 1, a: 6),
      _user(5, 'omar.d', 3, 'Omar', 'Darwish', b: 3, a: 25),
      _user(6, 'huda.s', 4, 'Huda', 'Saleh', b: 5, a: 49),
    ], idKey: 'userId');

    // Alerts over the last day, newest first.
    final alerts = <Row>[];
    final picks = [2, 4, 9, 13, 5, 20, 26, 31, 3, 15];
    for (var i = 0; i < picks.length; i++) {
      final meter = meters[picks[i] - 1];
      final overflow = i % 3 != 1;
      final type = meter['meterTypeId'] as int;
      alerts.add({
        'id': i + 1,
        'isRead': i >= 3,
        'dateOfAlert': isoDate(t.subtract(Duration(hours: 2 * i + 1, minutes: 7 * i))),
        'overflowValue': overflow
            ? double.parse(((type == 1 ? 12.4 : 1.8) + i * 1.35).toStringAsFixed(2))
            : 0,
        'meterId': meter['id'],
        'meterName': meter['name'],
        'alertType': overflow ? 0 : 1,
        'alertTypeName': overflow ? 'Over benchmark' : 'Disconnected',
      });
    }
    _put('alerts', alerts);

    final reports = <Row>[];
    for (var i = 0; i < 4; i++) {
      final d = t.subtract(Duration(days: 7 * i + 1));
      final name = 'Monthly energy report ${two(d.month)}-${d.year}${i == 0 ? '' : ' v$i'}';
      final path = 'Reports\\report_${i + 1}.pdf';
      files[path.replaceAll('\\', '/')] = simplePdf(name, [
        'EcoBuild Energy Management System',
        'Generated ${displayDate(d)}',
        'Electricity ${(48000 + i * 1300)} kWh, Water ${(1450 + i * 40)} m3, Gas ${(1700 + i * 55)} m3',
      ]);
      reports.add({'id': i + 1, 'name': name, 'url': path, 'date': isoDate(d), 'userId': 1});
    }
    _put('reports', reports);
  }

  Row _param(int id, String name, int group, int unit, bool energy, int type, String order) => {
        'id': id,
        'name': name,
        'parameterGroupId': group,
        'parameterUnitId': unit,
        'isEnergy': energy,
        'multiplyValue': energy ? 1 : 10,
        'displayAs': 0,
        'displayAsName': 'Value',
        'byteOrder': order,
        'parameterType': type,
      };

  Row _user(int id, String user, int role, String first, String last, {int? b, int? a}) => {
        'userId': id,
        'username': user,
        'role': role,
        'firstName': first,
        'lastName': last,
        'buildingId': b,
        'apartmentId': a,
      };

  // ------------------------------------------------------------- numbers

  double setting(String contains) {
    for (final r in _rows['settings']!) {
      if ((r['name'] as String).contains(contains)) {
        return double.tryParse('${r['value']}') ?? 0;
      }
    }
    return 0;
  }

  double dailyBenchmark(int meterType) => switch (meterType) {
        1 => setting('Electricity'),
        2 => setting('Water'),
        _ => setting('Gas'),
      };

  static String unitOf(int meterType) => meterType == 1 ? 'kWh' : 'm³';

  /// Consumption of one meter in the hour that starts at [h].
  double hourly(Row meter, DateTime h) {
    final id = meter['id'] as int;
    final type = meter['meterTypeId'] as int;
    final name = (meter['name'] as String).toLowerCase();
    final base = switch (type) {
      1 when name.contains('main') => 17.0,
      1 when name.contains('chiller') => 7.5,
      1 => 1.05,
      2 => 0.21,
      _ => 0.33,
    };
    final hr = h.hour + h.minute / 60;
    // Day curve: low at night, morning bump, evening peak.
    final curve = 0.35 +
        0.35 * math.exp(-math.pow(hr - 8, 2) / 6) +
        0.6 * math.exp(-math.pow(hr - 19.5, 2) / 8) +
        (name.contains('chiller') ? 0.5 * math.exp(-math.pow(hr - 15, 2) / 10) : 0);
    final weekend = (h.weekday == DateTime.friday || h.weekday == DateTime.saturday) ? 1.12 : 1.0;
    // Summer lifts electricity (cooling), winter lifts gas (heating).
    final season = math.cos((h.month - 7) / 12 * 2 * math.pi);
    final seasonal = type == 1 ? 1 + 0.18 * season : (type == 3 ? 1 - 0.3 * season : 1.0);
    final hrIndex = h.millisecondsSinceEpoch ~/ 3600000;
    final noise = 1 + 0.09 * math.sin(hrIndex * 12.9898 + id * 78.233) * math.cos(hrIndex * 0.37 + id);
    return base * curve * weekend * seasonal * noise;
  }

  /// Sums [meters] over [from]..[to] in buckets of [group]
  /// (1 hourly, 2 daily, 3 weekly, 4 monthly, 5 yearly).
  List<Row> series(List<Row> meters, DateTime from, DateTime to, int group,
      {double Function(Row meter, DateTime hour)? value, bool average = false}) {
    final v = value ?? hourly;
    if (to.isBefore(from)) {
      final x = from;
      from = to;
      to = x;
    }
    final limit = now();
    if (to.isAfter(limit)) to = limit;
    final keys = <String>[];
    final sums = <String, double>{};
    final counts = <String, int>{};
    var h = DateTime(from.year, from.month, from.day, from.hour);
    var guard = 0;
    while (!h.isAfter(to) && guard++ < 24 * 366 * 6) {
      final k = _bucket(h, group);
      if (!sums.containsKey(k)) {
        keys.add(k);
        sums[k] = 0;
        counts[k] = 0;
      }
      for (final m in meters) {
        sums[k] = sums[k]! + v(m, h);
      }
      counts[k] = counts[k]! + 1;
      h = h.add(const Duration(hours: 1));
    }
    return [
      for (final k in keys)
        {
          'date': k,
          'value': double.parse(
              (average ? sums[k]! / math.max(1, counts[k]! * meters.length) : sums[k]!)
                  .toStringAsFixed(2)),
        },
    ];
  }

  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

  String _bucket(DateTime h, int group) => switch (group) {
        1 => '${two(h.day)}/${two(h.month)} ${two(h.hour)}:00',
        2 => '${two(h.day)}/${two(h.month)}',
        3 => () {
            final start = h.subtract(Duration(days: h.weekday - 1));
            return 'Week of ${two(start.day)}/${two(start.month)}';
          }(),
        4 => '${_months[h.month - 1]} ${h.year}',
        _ => '${h.year}',
      };

  /// A parameter's value for a meter in the hour starting at [h].
  double parameterValue(Row parameter, Row meter, DateTime h) {
    final id = meter['id'] as int;
    final hrIndex = h.millisecondsSinceEpoch ~/ 3600000;
    final wobble = math.sin(hrIndex * 0.71 + id * 1.3);
    return switch (parameter['name']) {
      'Active energy' || 'Volume' || 'Gas volume' => hourly(meter, h),
      'Active power' => hourly(meter, h) * (0.95 + 0.05 * wobble),
      'Voltage L1' => 229.5 + 2.6 * wobble,
      'Current L1' => hourly(meter, h) * 1000 / 230 / 3,
      'Frequency' => 50 + 0.04 * wobble,
      'Flow rate' => hourly(meter, h) * (0.9 + 0.1 * wobble),
      'Water temperature' => 21 + 3 * math.sin((h.hour - 6) / 24 * 2 * math.pi) + wobble * 0.4,
      'Gas flow' => hourly(meter, h) * (0.92 + 0.08 * wobble),
      _ => 0,
    };
  }

  /// Latest readings of every parameter of [meter], one per 15 minutes.
  List<Row> readings(Row meter, {int count = 48}) {
    final params = all('parameters')
        .where((p) => p['parameterGroupId'] == meter['parameterGroupId'])
        .toList();
    if (params.isEmpty) return [];
    final t = now();
    final end = DateTime(t.year, t.month, t.day, t.hour, t.minute - t.minute % 15);
    final out = <Row>[];
    var total = 0.0;
    for (var i = 0; i < count; i++) {
      final at = end.subtract(Duration(minutes: 15 * (i ~/ params.length)));
      final p = params[i % params.length];
      var value = parameterValue(p, meter, at);
      if (p['isEnergy'] == true) {
        total = 18000 + (meter['id'] as int) * 731 + at.millisecondsSinceEpoch / 3600000 % 5000 * 1.7;
        value = total;
      }
      out.add({
        'id': i + 1,
        'meterName': meter['name'],
        'parameterName': p['name'],
        'value': double.parse(value.toStringAsFixed(2)),
        'scheduling': displayDate(at),
      });
    }
    return out;
  }

  Row dashboard() {
    final meters = all('meters');
    final t = now();
    final monthStart = DateTime(t.year, t.month);
    double sum(int type) {
      final ms = meters.where((m) => m['meterTypeId'] == type).toList();
      final points = series(ms, monthStart, t, 5);
      return points.isEmpty ? 0 : (points.first['value'] as num).toDouble();
    }

    int count(int type) => meters.where((m) => m['meterTypeId'] == type).length;
    return {
      'gasMetersCount': count(3),
      'waterMeterCount': count(2),
      'electricityMeterCount': count(1),
      'alertMessagesCount': all('alerts').where((a) => a['isRead'] != true).length,
      'electricityConsumptionSum': sum(1),
      'waterConsumptionSum': sum(2),
      'gasConsumptionSum': sum(3),
      'electricityDailyBenchmark': dailyBenchmark(1),
      'waterDailyBenchmark': dailyBenchmark(2),
      'gasDailyBenchmark': dailyBenchmark(3),
      'buildingsCount': all('buildings').length,
      'apartmentsCount': all('apartments').length,
    };
  }

  String issueToken(Row user) {
    final token = base64Url.encode(utf8.encode('ems-mock:${user['userId']}:${now().microsecondsSinceEpoch}'));
    sessions[token] = user;
    return token;
  }
}
