import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/meter/models/interface_model.dart';

class InterfaceServices {
  static String getInterfacesDataName = 'getInterfacesData';
  static Future<FinalResult> getInterfacesData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_INTERFACES_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setInterfacesDataName = 'setInterfacesData';
  static Future<FinalResult> setInterfacesData(
      {InterfaceModel? interfaceModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.SET_INTERFACES_DATA,
      method: httpMethods.post,
      body: interfaceModel!.toJson(),
    );

    return finalResult;
  }

  static String deleteInterfaceDataName = 'deleteInterfaceDataName';
  static Future<FinalResult> deleteInterfaceData({int? interfaceId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_INTERFACES_DATA,
        method: httpMethods.delete,
        queryParameters: {'id': interfaceId});
    return finalResult;
  }

  static String resetInterfaceDataName = 'resetInterfaceDataName';
  static Future<FinalResult> resetInterfaceData({int? interfaceId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.RESET_INTERFACES_DATA,
        method: httpMethods.post,
        queryParameters: {'interfaceId': interfaceId});
    return finalResult;
  }
}
