// Runs the dashboard's own request code (ApiService and the feature
// services) over real HTTP against the mock API in ems_mock_server, and
// reads every answer with the dashboard's own models.
import 'dart:io';

import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/features/account/models/client_model.dart';
import 'package:ems/features/account/repositories/account_services.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:ems/features/adminstration/models/user_model/users_model.dart';
import 'package:ems/features/adminstration/user_services/permission_services.dart';
import 'package:ems/features/adminstration/user_services/user_services.dart';
import 'package:ems/features/analysis/models/analysis_model.dart';
import 'package:ems/features/analysis/models/multi_date_consumption_model.dart';
import 'package:ems/features/analysis/models/multiple_meter_report_model.dart';
import 'package:ems/features/analysis/models/parameter_report_model.dart';
import 'package:ems/features/analysis/repositories/analysis_services.dart';
import 'package:ems/features/consumption/models/consumption_data_model.dart';
import 'package:ems/features/consumption/models/consumption_model.dart';
import 'package:ems/features/consumption/repositories/consumption_services.dart';
import 'package:ems/features/dashboard/models/admin_dashboard_model.dart';
import 'package:ems/features/dashboard/repositories/admin_dashboard_services.dart';
import 'package:ems/features/meter/models/interface_model.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/meter/models/reading_model.dart';
import 'package:ems/features/meter/repositories/interface_services.dart';
import 'package:ems/features/meter/repositories/meter_services.dart';
import 'package:ems/features/meter/repositories/meter_type_services.dart';
import 'package:ems/features/meter/repositories/readings_services.dart';
import 'package:ems/features/notifications/models/notification_model.dart';
import 'package:ems/features/notifications/repositories/notification_services.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/parameter/models/parameter_unit_model.dart';
import 'package:ems/features/parameter/models/parameters.dart';
import 'package:ems/features/parameter/repositories/parameter_group_services.dart';
import 'package:ems/features/parameter/repositories/parameter_services.dart';
import 'package:ems/features/parameter/repositories/parameter_unit_services.dart';
import 'package:ems/features/reporting/models/report_model.dart';
import 'package:ems/features/reporting/repositories/report_services.dart';
import 'package:ems/features/settings/models/setting_model.dart';
import 'package:ems/features/settings/repositories/setting_services.dart';
import 'package:ems/features/tag/models/tags_model.dart';
import 'package:ems/features/tag/repositories/tag_services/tag_services.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:ems/features/zoning/repositories/apartment_services/apartment_services.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';
import 'package:ems/features/zoning/repositories/city_services/city_services.dart';
import 'package:ems/features/zoning/repositories/common_location_services/common_location_services.dart';
import 'package:ems/features/zoning/repositories/db_services/db_services.dart';
import 'package:ems/features/zoning/repositories/floor_sevices/floor_sevices.dart';
import 'package:ems/features/zoning/repositories/mdb_services/mdb_services.dart';
import 'package:ems/features/zoning/repositories/section_services/section_services.dart';
import 'package:ems/features/zoning/repositories/smdb_services/smdb_services.dart';
import 'package:ems_mock_server/ems_mock_server.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> ok(FinalResult r) {
  expect(r.error?.msg, isNull, reason: 'request failed');
  expect(r.hasData, isTrue);
  return Map<String, dynamic>.from(r.responseData!.data as Map);
}

void main() {
  late HttpServer server;

  setUpAll(() async {
    server = await serveEms(host: 'localhost', port: 0);
    // The same value the sign-in page's server field sets.
    ApiUrls.BASE_URL = 'http://localhost:${server.port}/api/';
  });
  tearDownAll(() => server.close(force: true));

  test('wrong password is refused with a message', () async {
    final r = await AccountServices.logIn(userName: 'admin', password: 'x');
    expect(r.hasError, isTrue);
    expect(r.error!.msg, contains('not correct'));
  });

  test('every page the dashboard opens reads cleanly', () async {
    final client = ClientModel.fromJson(
        ok(await AccountServices.logIn(userName: 'admin', password: 'Admin@2026')));
    expect(client.userRole, 1);
    AppSettings.token = client.token!;

    final dash = AdminDashboard.fromJson(ok(await DashboardServices.getAdminDashboard()));
    expect(dash.buildingsCount, 6);

    expect(CitiesModel.fromJson(ok(await CityServices.getAllCitiesData())).result, isNotEmpty);
    expect(BuildingsModel.fromJson(ok(await BuildingServices.getCurrentUserBuildingsData())).result, isNotEmpty);
    expect(FloorsModel.fromJson(ok(await FloorServices.getCurrentUserFloorsData())).result, isNotEmpty);
    expect(SectionsModel.fromJson(ok(await SectionServices.getCurrentUserSectionData())).result, isNotEmpty);
    expect(ApartmentsModel.fromJson(ok(await ApartmentServices.getCurrentUserApartmentData())).result, isNotEmpty);
    expect(CommonLocationsModel.fromJson(ok(await CommonLocationServices.getCurrentUserCommonLocationsData())).result, isNotEmpty);
    expect(MDBsModel.fromJson(ok(await MDBServices.getCurrentUserMDBsData())).result, isNotEmpty);
    expect(SMDBsModel.fromJson(ok(await SMDBServices.getCurrentUserSMDBsData())).result, isNotEmpty);
    expect(DBsModel.fromJson(ok(await DBServices.getCurrentUserDBsData())).result, isNotEmpty);
    expect(TagsModel.fromJson(ok(await TagServices.getAllTagsData())).result, isNotEmpty);

    final meters = MetersModel.fromJson(ok(await MeterServices.getMeterData())).result!;
    expect(meters.length, greaterThan(20));
    expect(meters.first.buildingName, isNotEmpty);
    MetersModel.fromJson(ok(await MeterServices.getNotParentMeterData()));
    expect(MeterTypesModel.fromJson(ok(await MeterTypeServices.getMeterTypeData())).result, hasLength(3));
    expect(InterfacesModel.fromJson(ok(await InterfaceServices.getInterfacesData())).result, isNotEmpty);
    expect(ReadingsModel.fromJson(ok(await ReadingsServices.getReadingsData(meters.first.id))).result, isNotEmpty);

    expect(Parameters.fromJson(ok(await ParameterServices.getParameterData())).result, isNotEmpty);
    expect(ParameterGroupsModel.fromJson(ok(await ParameterGroupServices.getParameterGroupsData())).result, isNotEmpty);
    expect(ParameterUnitsModel.fromJson(ok(await ParameterUnitServices.getParameterUnitsData())).result, isNotEmpty);
    expect(SettingsModel.fromJson(ok(await SettingServices.getSettingsData())).result, hasLength(3));
    expect(RolesModel.fromJson(ok(await PermissionServices.getPermissionData())).result, isNotEmpty);
    expect(UsersModel.fromJson(ok(await UserServices.getCurrentUserData())).result, isNotEmpty);

    final alerts = NotificationsModel.fromJson(
        ok(await NotificationServices.getCurrentUserNotificationsData(getAll: true)));
    expect(alerts.result, isNotEmpty);
    ok(await NotificationServices.setNotificationASReadData(notificationId: alerts.result!.first.id));

    expect(ReportsModel.fromJson(ok(await ReportServices.getAllCurrentUserReportData())).result, isNotEmpty);
  });

  test('charts get series and benchmarks', () async {
    final now = DateTime.now();
    final from = now.subtract(const Duration(days: 6)).toIso8601String();
    final to = now.toIso8601String();

    final page = ConsumptionDataModel.fromJson(ok(await ConsumptionServices.getConsumptionData()));
    expect(page.dateGroups, isNotEmpty);

    final c = ConsumptionModel.fromJson(ok(await ConsumptionServices.getMeterConsumptionData(
        meterConsumptionModel: ConsumptionModel(
            meterIds: [1, 2], tagId: 0, dateGroup: 2, date1: from, date2: to))));
    expect(c.graph!.details, hasLength(7));
    expect(c.benchmark, greaterThan(0));

    AnalysisModel.fromJson(ok(await AnalysisServices.getAnalysisData()));
    final m = MultiDateConsumptionModel.fromJson(ok(await AnalysisServices.getMultiDateConsumptionData(
        multiDateConsumptionModel: MultiDateConsumptionModel(
            meterIds: [5], tagId: 0, dateGroup: 1, date1: from, date2: to))));
    expect(m.graph!.details, isNotEmpty);
    final mm = MultipleMeterReport.fromJson(ok(await AnalysisServices.getMultipleMeterReportData(
        multipleMeterReport: MultiDateRequestModel(
            meterIds: [1, 7, 13], tagIds: [], dateGrouping: 2, date1: from, date2: to))));
    expect(mm.result, hasLength(3));
    final p = ParameterReportModel.fromJson(ok(await AnalysisServices.getParameterReportData(
        parameterReportModel: ParameterReportModel(
            meterIds: [1], tagIds: [], parameterId: 3, dateGrouping: 2, date1: from, date2: to))));
    expect(p.graph!.details, isNotEmpty);
  });

  test('a city can be added and deleted', () async {
    final saved = ok(await CityServices.setCityData(cityModel: const CityModel(0, 'Homs')));
    final id = saved['id'] as int;
    final list = CitiesModel.fromJson(ok(await CityServices.getAllCitiesData())).result!;
    expect(list.any((c) => c.name == 'Homs'), isTrue);
    ok(await CityServices.deleteCityData(cityId: id));
    ok(await SettingServices.setSettingsData(
        settingModel: SettingModel(id: 1, name: '', description: '', value: '170')));
  });
}
