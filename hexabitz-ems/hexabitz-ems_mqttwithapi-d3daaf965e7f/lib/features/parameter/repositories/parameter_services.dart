import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/parameter/models/parameter_model.dart';

class ParameterServices {
  static String getParameterDataName = 'getParameterDataName';
  static Future<FinalResult> getParameterData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_PARAMETERS_DATA,
      method: httpMethods.get,
    );
    return finalResult;
  }

  static String setParametersFromJsonName = 'setParametersFromJsonName';
  static Future<FinalResult> setParametersFromJson(
      {Map<String, dynamic>? parametersFromJson}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_PARAMETERS_FROM_JSON_DATA,
        method: httpMethods.post,
        body: parametersFromJson ?? {});
    return finalResult;
  }

  static String setParameterName = 'setParameterName';
  static Future<FinalResult> setParameter({ParameterModel? parameter}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_PARAMETERS_DATA,
        method: httpMethods.post,
        body: parameter?.toJson() ?? {});
    return finalResult;
  }

  static String deleteParameterDataName = 'deleteParameterDataName';
  static Future<FinalResult> deleteParameterData({int? parameterId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_PARAMETERS_DATA,
        method: httpMethods.delete,
        queryParameters: {'paramterId': parameterId});
    return finalResult;
  }
}
