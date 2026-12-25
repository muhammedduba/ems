import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';

class BuildingServices {
  static String getCurrentUserBuildingsDataName = 'getCurrentUserBuildingsData';
  static Future<FinalResult> getCurrentUserBuildingsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CURENT_USER_BUILDINGS_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setBuildingDataName = 'setBuildingDataName';
  static Future<FinalResult> setBuildingData(
      {BuildingModel? buildingModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_BUILDING_DATA,
        method: httpMethods.post,
        body: buildingModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteBuildingDataName = 'deleteBuildingDataName';
  static Future<FinalResult> deleteBuildingData({int? buildingId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_BUILDING_DATA,
        method: httpMethods.delete,
        queryParameters: {'buildingId': buildingId});
    return finalResult;
  }
}
