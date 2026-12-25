import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';

class CommonLocationServices {
  static String getCurrentUserCommonLocationsDataName =
      'getCurrentUserCommonLocationsDataName';
  static Future<FinalResult> getCurrentUserCommonLocationsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CURENT_USER_COMMON_LOCATION_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setCommonLocationDataName = 'setCommonLocationDataName';
  static Future<FinalResult> setCommonLocationData(
      {CommonLocationModel? commonLocationModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_CommonLocation_DATA,
        method: httpMethods.post,
        body: commonLocationModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteCommonLocationDataName = 'deleteCommonLocationDataName';
  static Future<FinalResult> deleteCommonLocationData(
      {int? commonLocationId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_CommonLocation_DATA,
        method: httpMethods.delete,
        queryParameters: {'commonLocationId': commonLocationId});
    return finalResult;
  }
}
