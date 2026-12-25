import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';

class FloorServices {
  static String getCurrentUserFloorsDataName = 'getCurrentUserFloorsDataName';
  static Future<FinalResult> getCurrentUserFloorsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CURENT_USER_FLOOR_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setFloorDataName = 'setFloorDataName';
  static Future<FinalResult> setFloorData({FloorModel? floorModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_FLOOR_DATA,
        method: httpMethods.post,
        body: floorModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteFloorDataName = 'deleteFloorDataName';
  static Future<FinalResult> deleteFloorData({int? floorId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_FLOOR_DATA,
        method: httpMethods.delete,
        queryParameters: {'floorId': floorId});
    return finalResult;
  }
}
