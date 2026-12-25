import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';

class SMDBServices {
  static String getCurrentUserSMDBsDataName = 'getCurrentUserSMDBsDataName';
  static Future<FinalResult> getCurrentUserSMDBsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CURENT_USER_SMDB_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setSMDBDataName = 'setSMDBDataName';
  static Future<FinalResult> setSMDBData({SMDBModel? smDBModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_SMDB_DATA,
        method: httpMethods.post,
        body: smDBModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteSMDBDataName = 'deleteSMDBDataName';
  static Future<FinalResult> deleteSMDBData({int? sMDBId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_SMDB_DATA,
        method: httpMethods.delete,
        queryParameters: {'id': sMDBId});
    return finalResult;
  }
}
