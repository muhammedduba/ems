import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';

class MDBServices {
  static String getCurrentUserMDBsDataName = 'getCurrentUserMDBsDataName';
  static Future<FinalResult> getCurrentUserMDBsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CURENT_USER_MDB_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setMDBDataName = 'setMDBDataName';
  static Future<FinalResult> setMDBData({MDBModel? mDBModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_MDB_DATA,
        method: httpMethods.post,
        body: mDBModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteMDBDataName = 'deleteMDBDataName';
  static Future<FinalResult> deleteMDBData({int? mDBId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_MDB_DATA,
        method: httpMethods.delete,
        queryParameters: {'id': mDBId});
    return finalResult;
  }
}
