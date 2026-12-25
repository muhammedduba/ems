import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Answers the dashboard's API calls with demo data, so screens can be
/// rendered in tests without the real EMS server.
class FixtureAdapter implements HttpClientAdapter {
  final List<String> calls = [];

  static final Map<String, Object> _data = {
    'Dashboard/GetDashboardInfo': {
      'gasMetersCount': 7,
      'waterMeterCount': 12,
      'electricityMeterCount': 18,
      'alertMessagesCount': 4,
      'electricityConsumptionSum': 61250.5,
      'waterConsumptionSum': 1680.2,
      'gasConsumptionSum': 1820.0,
      'electricityDailyBenchmark': 160.0,
      'waterDailyBenchmark': 6.0,
      'gasDailyBenchmark': 9.5,
      'buildingsCount': 9,
      'apartmentsCount': 214,
    },
    'City/GetAllCities': {
      'result': [
        {'id': 1, 'name': 'Dubai'},
        {'id': 2, 'name': 'Aleppo'},
        {'id': 3, 'name': 'Damascus'},
        {'id': 4, 'name': 'Abu Dhabi'},
        {'id': 5, 'name': 'Sharjah'},
        {'id': 6, 'name': 'Latakia'},
        {'id': 7, 'name': 'Homs'},
      ]
    },
    'Alert/GetAllAlerts': {
      'result': [
        for (var i = 0; i < 6; i++)
          {
            'id': i + 1,
            'isRead': i > 1,
            'dateOfAlert': DateTime(2026, 12, 24, 18 - i * 2, 15).toIso8601String(),
            'overflowValue': 12.5 + i * 3.25,
            'meterId': 10 + i,
            'meterName': ['Main panel A', 'Water riser 2', 'Boiler gas', 'Chiller 1', 'Lobby lights', 'Pump room'][i],
            'alertType': i % 3,
            'alertTypeName': ['Over benchmark', 'Disconnected', 'Leak suspected'][i % 3],
          }
      ]
    },
    'Setting/GetSettings': {
      'result': [
        {'id': 1, 'name': 'ReadingInterval', 'value': '15', 'description': 'Minutes between two readings'},
        {'id': 2, 'name': 'ElectricityBenchmark', 'value': '160', 'description': 'Daily electricity benchmark (kWh)'},
        {'id': 3, 'name': 'WaterBenchmark', 'value': '6', 'description': 'Daily water benchmark (m³)'},
        {'id': 4, 'name': 'GasBenchmark', 'value': '9.5', 'description': 'Daily gas benchmark (m³)'},
      ]
    },
    'Consumption/GetPageData': {
      'meters': [
        {'id': 1, 'name': 'Main panel A', 'meterTypeId': 1, 'tagId': 1, 'tagName': 'Tower A', 'buildingId': 1, 'buildingName': 'Tower A'},
        {'id': 2, 'name': 'Water riser 2', 'meterTypeId': 2, 'tagId': 2, 'tagName': 'Tower B', 'buildingId': 2, 'buildingName': 'Tower B'},
        {'id': 3, 'name': 'Boiler gas', 'meterTypeId': 3, 'tagId': 2, 'tagName': 'Tower B', 'buildingId': 2, 'buildingName': 'Tower B'},
      ],
      'tags': [
        {'id': 1, 'name': 'Tower A'},
        {'id': 2, 'name': 'Tower B'},
      ],
      'types': [
        {'id': 1, 'name': 'Electricity'},
        {'id': 2, 'name': 'Water'},
        {'id': 3, 'name': 'Gas'},
      ],
      'dateGroups': [1, 2, 3, 4],
    },
    'Permission/GetRolesContents': {
      'result': [
        for (final r in const [[1, 'Admin'], [2, 'Operator'], [3, 'Viewer']])
          {
            'roleId': r[0],
            'roleName': r[1],
            'contents': [
              for (final c in const ['City', 'Building', 'Meter', 'Reports', 'Users'])
                {
                  'content': c.length,
                  'contentName': c,
                  'canView': true,
                  'canAdd': r[0] != 3,
                  'canEdit': r[0] != 3,
                  'canDownload': true,
                  'canDelete': r[0] == 1,
                },
            ],
          },
      ],
    },
    'Analysis/GetPageData': {
      'meters': [
        {'id': 1, 'name': 'Main panel A', 'tagId': 1, 'tagName': 'Tower A', 'meterTypeId': 1, 'buildingId': 1, 'buildingName': 'Tower A'},
        {'id': 2, 'name': 'Water riser 2', 'tagId': 2, 'tagName': 'Tower B', 'meterTypeId': 2, 'buildingId': 2, 'buildingName': 'Tower B'},
      ],
      'meterTypes': [
        {'id': 1, 'name': 'Electricity'},
        {'id': 2, 'name': 'Water'},
      ],
      'tags': [
        {'id': 1, 'name': 'Tower A'},
        {'id': 2, 'name': 'Tower B'},
      ],
      'parameters': [
        {'id': 1, 'name': 'Active energy', 'isEnergy': true, 'parameterGroupId': 1},
        {'id': 2, 'name': 'Voltage L1', 'isEnergy': false, 'parameterGroupId': 1},
      ],
      'parameterGroups': [
        {'id': 1, 'name': 'Power meter', 'meterTypeId': 1},
      ],
    },
  };

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final path = options.path;
    calls.add('${options.method} $path');
    final body = _data[path] ?? {'result': <Object>[]};
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
