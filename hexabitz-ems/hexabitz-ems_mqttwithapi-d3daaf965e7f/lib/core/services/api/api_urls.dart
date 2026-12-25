class ApiUrls {
//  static String BASE_URL = 'https://localhost:5001/api/';
  static String BASE_URL = 'http://hexabitzz-001-site1.itempurl.com/api/';

  //Account
  static const String LOGIN = 'Account/Login';
  static const String CHANGE_PASSWORD = 'Account/ChangePassword';
  static const String CHANGE_CREDENTIALS = 'Account/ChangeUserCredentials';
  static const String GET_CURENT_USERS_DATA = 'Account/GetUsers';
  static const String SET_USER_DATA = 'Account/ActionUser';
  static const String DELETE_USER_DATA = 'Account/DeleteUser';
  static const String END_CONSUMER_PROPERTY_DATA =
      'Account/EndConsumerProperty';

  //Dashboard
  static const String GET_ADMIN_DASHBOARD = 'Dashboard/GetDashboardInfo';

  //Zoning
  //City
  static const String GET_ALL_CITIES_DATA = 'City/GetAllCities';
  static const String SET_CITY_DATA = 'City/SetCity';
  static const String DELETE_CITY_DATA = 'City/DeleteCity';

  //Building
  static const String GET_CURENT_USER_BUILDINGS_DATA =
      'Building/GetCurentUserBuildings';
  static const String SET_BUILDING_DATA = 'Building/SetBulding';
  static const String DELETE_BUILDING_DATA = 'Building/DeleteBuilding';

  //Apartment
  static const String GET_CURENT_USER_APARTMENTS_DATA =
      'Apartment/GetCurrentUserApartments';
  static const String SET_APARTMENTS_DATA = 'Apartment/SetApartment';
  static const String DELETE_APARTMENTS_DATA = 'Apartment/DeleteApartment';

  //Floor
  static const String GET_CURENT_USER_FLOOR_DATA = 'Floor/GetCurrentUserFloors';
  static const String SET_FLOOR_DATA = 'Floor/SetFloor';
  static const String DELETE_FLOOR_DATA = 'Floor/DeleteFloor';

  //Section
  static const String GET_CURENT_USER_SECTION_DATA =
      'Section/GetCurrentUserSections';
  static const String SET_SECTION_DATA = 'Section/SetSection';
  static const String DELETE_SECTION_DATA = 'Section/DeleteSection';

  //DB
  static const String GET_CURENT_USER_DB_DATA = 'DB/GetCurrentUserDBs';
  static const String SET_DB_DATA = 'DB/SetDB';
  static const String DELETE_DB_DATA = 'DB/DeleteDB';

  //SMDB
  static const String GET_CURENT_USER_SMDB_DATA = 'SMDB/GetCurrentUserSMDBs';
  static const String SET_SMDB_DATA = 'SMDB/SetSMDB';
  static const String DELETE_SMDB_DATA = 'SMDB/DeleteSMDB';

  //MDB
  static const String GET_CURENT_USER_MDB_DATA = 'MDB/GetCurrentUserMDBs';
  static const String SET_MDB_DATA = 'MDB/SetMDB';
  static const String DELETE_MDB_DATA = 'MDB/DeleteMDB';

  //Common Location
  static const String GET_CURENT_USER_COMMON_LOCATION_DATA =
      'CommonLocation/GetCurrentUserCommonLocations';
  static const String SET_CommonLocation_DATA =
      'CommonLocation/SetCommonLocation';
  static const String DELETE_CommonLocation_DATA =
      'CommonLocation/DeleteCommonLocation';

  //Meter
  static const String GET_METERS_DATA = 'Meter/GetMeters';
  static const String GET_NOT_PARENT_METERS_DATA = 'Meter/GetNotParentMeters';
  static const String SET_METERS_DATA = 'Meter/SetMeter';

  static const String GET_METER_TYPE_DATA = 'MeterType/GetMeterTypes';
  static const String SET_METERTYPES_DATA = 'MeterType/GetMeterTypes';

  static const String GET_INTERFACES_DATA = 'Interface/GetInterfaces';
  static const String SET_INTERFACES_DATA = 'Interface/AddInterface';
  static const String RESET_INTERFACES_DATA = 'Interface/Reset';

  static const String DELETE_METERS_DATA = 'Meter/DeleteMeter';
  static const String DELETE_INTERFACES_DATA = 'Interface/DeleteInterface';

  //Tag
  static const String GET_TAGS_DATA = 'Tag/GetTags';
  static const String SET_TAG_DATA = 'Tag/SetTag';
  static const String DELETE_TAG_DATA = 'Tag/DeleteTag';

  //Setting
  static const String GET_SETTINGS_DATA = "Setting/GetSettings";
  static const String SET_SETTINGS_DATA = "Setting/SetSetting";

  //Consumption
  static const String GET_CONSUMPTION_DATA = "Consumption/GetPageData";
  static const String GET_METER_CONSUMPTION = "Consumption/GetMeterConsumption";

  //Analysis
  static const String GET_ANALYSIS_DATA = "Analysis/GetPageData";
  static const String GET_PARAMETER_REPORT = "Analysis/ParameterReport";
  static const String GET_MULTIPLE_METER_REPORT =
      "Analysis/MultipleMeterReport";
  static const String GET_MULTI_DATE_CONSUMPTION_REPORT =
      "Analysis/MultiDateConsumption";

  //Parameters
  static const String GET_PARAMETERS_DATA = "Parameter/GetParameters";
  static const String SET_PARAMETERS_FROM_JSON_DATA =
      "Parameter/ImportFromJson";
  static const String SET_PARAMETERS_DATA = "Parameter/SetParameter";
  static const String DELETE_PARAMETERS_DATA = "Parameter/DeleteParameter";

  //Parameter Group
  static const String GET_PARAMETERS_GROUP_DATA =
      "ParameterGroup/GetParameterGroups";
  static const String SET_PARAMETERS_GROUP_DATA =
      "ParameterGroup/SetParameterGroup";
  static const String DELETE_PARAMETERS_GROUP_DATA =
      "ParameterGroup/DeleteParameterGroup";

  //Parameter Unit
  static const String GET_PARAMETERS_UNIT_DATA =
      "ParameterUnit/GetParameterUnits";
  static const String SET_PARAMETERS_UNIT_DATA =
      "ParameterUnit/SetparameterUnit";

  //Permission
  static const String GET_PERMISSION_DATA = "Permission/GetRolesContents";
  static const String SET_PERMISSION_DATA = "Permission/ActionPermission";

  //Alert
  static const String GET_ALL_ALERTS = 'Alert/GetAllAlerts';
  static const String SET_ALERT_READ_AS_READ = 'Alert/MarkAsRead';
  static const String DELETE_ALERT_DATA = 'Alert/DeleteAlert';

  //Report
  static const String GET_REPORT = 'Reporting/GetReport';
  static const String GET_ALL_REPORTS = 'Reporting/GetReports';
  static const String SET_REPORT_DATA = 'Reporting/SetReport';
  static const String DELETE_REPORT_DATA = 'Reporting/DeleteReport';

  ///
  static const String GET_READINGS_DATA = 'Meter/GetReads';
}
