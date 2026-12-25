import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/features/account/models/client_model.dart';
import 'package:ems/main.dart';
import 'package:ems/features/dashboard/views/my_info_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ems_mock_server/ems_mock_server.dart';

import 'fixtures.dart';
import 'mock_api_adapter.dart';

final demoClient = {
  'userId': 1,
  'username': 'admin',
  'firstName': 'Mohammad',
  'lastName': 'Admin',
  'userRole': 1,
  'token': 'demo-token',
};

Future<void> loadFonts() async {
  Future<void> family(String name, List<String> files) async {
    final loader = FontLoader(name);
    for (final f in files) {
      loader.addFont(File(f).readAsBytes().then((b) => ByteData.view(b.buffer)));
    }
    await loader.load();
  }

  final cairo = Directory('assets/fonts/cairo/static')
      .listSync()
      .whereType<File>()
      .map((f) => f.path)
      .toList();
  await family('CAIRO', cairo);
  final root = Platform.environment['FLUTTER_ROOT']!;
  await family('MaterialIcons',
      ['$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf']);
  final pub = Platform.environment['PUB_CACHE'] ??
      '${Platform.environment['HOME']}/.pub-cache';
  final fa = Directory('$pub/hosted/pub.dev')
      .listSync()
      .whereType<Directory>()
      .where((d) => d.path.contains('font_awesome_flutter-'))
      .last
      .path;
  await family('packages/font_awesome_flutter/FontAwesomeSolid',
      ['$fa/lib/fonts/Font-Awesome-7-Free-Solid-900.otf']);
  await family('packages/font_awesome_flutter/FontAwesomeRegular',
      ['$fa/lib/fonts/Font-Awesome-7-Free-Regular-400.otf']);
}

/// Sets up a signed-in admin session against demo data.
Future<FixtureAdapter> setUpSession({String lang = 'en'}) async {
  MyInfoCard03.freezeGifs = true;
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => Directory.systemTemp.path);
  SharedPreferences.setMockInitialValues({
    'token': 'demo-token',
    'clientModel': jsonEncode(demoClient),
    'URL': 'http://demo.local/api/',
    'PREFS_KEY_LANG': lang,
    'Admin_Theme': 'theme1',
    'Users_Theme': 'theme1',
    'Form_Theme': 'Horizontal',
  });
  AppSettings.token = 'demo-token';
  AppSettings.clientModel = ClientModel.fromJson(demoClient);
  AppSettings.userType = 1;
  AppSettings.userId = 1;
  final adapter = FixtureAdapter();
  ApiService.debugAdapter = adapter;
  return adapter;
}

Future<void> pumpApp(WidgetTester tester, {Locale locale = const Locale('en', 'US')}) async {
  await tester.pumpWidget(EasyLocalization(
    supportedLocales: const [Locale('ar', 'SA'), Locale('en', 'US')],
    path: 'assets/translations',
    startLocale: locale,
    saveLocale: false,
    child: const MyApp(),
  ));
  // Translations and localizations load through real async work.
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
    await tester.pump(const Duration(milliseconds: 16));
  }
}

Future<void> settle(WidgetTester tester, [Duration d = const Duration(milliseconds: 1800)]) async {
  const step = Duration(milliseconds: 50);
  for (var t = Duration.zero; t < d; t += step) {
    await tester.pump(step);
  }
}

void setSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
}

/// Signs in as admin on a fresh copy of the mock API (ems_mock_server) and
/// routes every request to it.
Future<EmsStore> setUpLiveSession({String lang = 'en'}) async {
  MyInfoCard03.freezeGifs = true;
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => Directory.systemTemp.path);
  final store = EmsStore();
  final api = EmsApi(store);
  final admin = store.all('users').first;
  final token = store.issueToken(admin);
  final client = {
    'userId': admin['userId'],
    'username': admin['username'],
    'firstName': admin['firstName'],
    'lastName': admin['lastName'],
    'userRole': 1,
    'token': token,
  };
  SharedPreferences.setMockInitialValues({
    'token': token,
    'clientModel': jsonEncode(client),
    'URL': 'http://mock.local/api/',
    'PREFS_KEY_LANG': lang,
    'Admin_Theme': 'theme1',
    'Users_Theme': 'theme1',
    'Form_Theme': 'Horizontal',
  });
  AppSettings.token = token;
  AppSettings.clientModel = ClientModel.fromJson(client);
  AppSettings.userType = 1;
  AppSettings.userId = 1;
  ApiService.debugAdapter = MockApiAdapter(api);
  return store;
}
