// Renders the dashboard against the mock API (ems_mock_server):
//   flutter test test/live --update-goldens
// Pictures land in test/live/goldens/.
import 'package:ems/core/design/ems_nav.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/shared_widgets/simple_drop_down.dart';
import 'package:ems/features/analysis/blocs/analysis_bloc/analysis_bloc.dart';
import 'package:ems/features/analysis/models/multi_date_consumption_model.dart';
import 'package:ems/features/analysis/models/multiple_meter_report_model.dart';
import 'package:ems/features/consumption/blocs/consumption_bloc/consumption_bloc.dart';
import 'package:ems/features/consumption/models/consumption_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/harness.dart';

Future<void> shoot(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate().toList()) {
      await precacheImage((e.widget as Image).image, e);
    }
  });
  await settle(tester, const Duration(milliseconds: 900));
  await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name.png'));
}

Future<void> open(WidgetTester tester,
    {Size size = const Size(1440, 900), Locale locale = const Locale('en', 'US')}) async {
  setSize(tester, size);
  await setUpLiveSession(lang: locale.languageCode);
  await pumpApp(tester, locale: locale);
  await settle(tester, const Duration(milliseconds: 6200));
  await settle(tester, const Duration(milliseconds: 2600));
}

Future<void> go(WidgetTester tester, String route) async {
  EmsNav.key.currentState!.pushReplacementNamed(route);
  await settle(tester, const Duration(milliseconds: 2600));
}

String iso(DateTime d) => d.toIso8601String();

void main() {
  setUpAll(loadFonts);

  final pages = <String, String>{
    'cities': AppRoutes.ZONING_CITY_ROUTE,
    'buildings': AppRoutes.ZONING_BUILDING_ROUTE,
    'floors': AppRoutes.ZONING_FLOOR_ROUTE,
    'sections': AppRoutes.ZONING_SECTION_ROUTE,
    'apartments': AppRoutes.ZONING_APARTMENT_ROUTE,
    'common_locations': AppRoutes.ZONING_COMMON_LOCATION_ROUTE,
    'mdb': AppRoutes.ZONING_MDB_ROUTE,
    'smdb': AppRoutes.ZONING_SMDB_ROUTE,
    'db': AppRoutes.ZONING_DB_ROUTE,
    'meters': AppRoutes.METER_ROUTE,
    'meter_types': AppRoutes.METER_TYPE_ROUTE,
    'interfaces': AppRoutes.INTERFACE_ROUTE,
    'readings': AppRoutes.REAGINGS_ROUTE,
    'tags': AppRoutes.TAG_ROUTE,
    'parameters': AppRoutes.PARAMETER_ROUTE,
    'parameter_groups': AppRoutes.PARAMETER_GROUP_ROUTE,
    'parameter_units': AppRoutes.PARAMETER_UNIT_ROUTE,
    'notifications': AppRoutes.Notifications_PAGE,
    'users': AppRoutes.USERS_PAGE,
    'permissions': AppRoutes.PERMISSIONS_PAGE,
    'zoning_diagram': AppRoutes.ZONING_DIAGRAM_ROUTE,
    'settings': AppRoutes.SETTINGS_PAGE,
    'history': AppRoutes.Reporting_HISTORY_PAGE,
    'themes': AppRoutes.THEME_PAGE,
  };

  testWidgets('live dashboard', (tester) async {
    await open(tester);
    await shoot(tester, '01_dashboard');
  });

  testWidgets('live dashboard arabic', (tester) async {
    await open(tester, locale: const Locale('ar', 'SA'));
    await shoot(tester, '02_dashboard_ar');
  });

  testWidgets('live mobile dashboard', (tester) async {
    await open(tester, size: const Size(390, 844));
    await shoot(tester, '03_mobile_dashboard');
  });

  testWidgets('live consumption chart', (tester) async {
    await open(tester);
    await go(tester, AppRoutes.CONSUMPTIONS_PAGE);
    final now = DateTime.now();
    tester
        .element(find.byType(SimpleDropDown).first)
        .read<ConsumptionBloc>()
        .add(FetchMeterConsumptionData(
            meterConsumptionModel: ConsumptionModel(
                meterIds: [1],
                tagId: 0,
                dateGroup: 2,
                date1: iso(DateTime(now.year, now.month, now.day - 13)),
                date2: iso(now))));
    await settle(tester, const Duration(milliseconds: 2600));
    await shoot(tester, '04_consumption');
  });

  testWidgets('live analysis two dates', (tester) async {
    await open(tester);
    await go(tester, AppRoutes.ANALYSIS_PAGE);
    await tester.tap(find.text('Two Dates consumption compare'));
    await settle(tester, const Duration(milliseconds: 1200));
    final now = DateTime.now();
    tester
        .element(find.byType(SimpleDropDown).first)
        .read<AnalysisBloc>()
        .add(FetchMultiDateConsumptionData(
            multiDateConsumptionModel: MultiDateConsumptionModel(
                meterIds: [7],
                tagId: 0,
                dateGroup: 2,
                date1: iso(DateTime(now.year, now.month, now.day - 9)),
                date2: iso(now))));
    await settle(tester, const Duration(milliseconds: 2600));
    await shoot(tester, '05_analysis_two_dates');
  });

  testWidgets('live analysis compare meters', (tester) async {
    await open(tester);
    await go(tester, AppRoutes.ANALYSIS_PAGE);
    await tester.tap(find.text('Analysis graph for comparing consumption'));
    await settle(tester, const Duration(milliseconds: 1200));
    final now = DateTime.now();
    tester
        .element(find.byType(SimpleDropDown).first)
        .read<AnalysisBloc>()
        .add(FetchMultipleMeterReportData(
            multipleMeterReport: MultiDateRequestModel(
                meterIds: [1, 7, 13, 19],
                tagIds: [],
                dateGrouping: 2,
                date1: iso(DateTime(now.year, now.month, now.day - 6)),
                date2: iso(now))));
    await settle(tester, const Duration(milliseconds: 2600));
    await shoot(tester, '06_analysis_compare');
  });

  var n = 7;
  for (final e in pages.entries) {
    final name = '${(n++).toString().padLeft(2, '0')}_${e.key}';
    testWidgets('live ${e.key}', (tester) async {
      await open(tester);
      await go(tester, e.value);
      await shoot(tester, name);
    });
  }
}
