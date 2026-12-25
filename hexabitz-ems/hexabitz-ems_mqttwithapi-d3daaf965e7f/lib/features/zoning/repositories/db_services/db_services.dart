import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';

class DBServices {
  static String getCurrentUserDBsDataName = 'getCurrentUserDBsDataName';
  static Future<FinalResult> getCurrentUserDBsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CURENT_USER_DB_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setDBDataName = 'setDBDataName';
  static Future<FinalResult> setDBData({DBModel? dbModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_DB_DATA,
        method: httpMethods.post,
        body: dbModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteDBDataName = 'deleteDBDataName';
  static Future<FinalResult> deleteDBgData({int? dBId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_DB_DATA,
        method: httpMethods.delete,
        queryParameters: {'Id': dBId});
    return finalResult;
  }
}
