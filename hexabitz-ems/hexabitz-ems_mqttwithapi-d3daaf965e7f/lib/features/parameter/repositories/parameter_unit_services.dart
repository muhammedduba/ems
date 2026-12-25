import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/parameter/models/parameter_unit_model.dart';

class ParameterUnitServices {
  static String getParameterUnitsDataName = 'getParameterUnitsDataName';
  static Future<FinalResult> getParameterUnitsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_PARAMETERS_UNIT_DATA,
      method: httpMethods.get,
    );
    return finalResult;
  }

  static String setParameterUnitName = 'setParameterUnitName';
  static Future<FinalResult> setParameterUnit(
      {ParameterUnitModel? parameterUnitModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_PARAMETERS_UNIT_DATA,
        method: httpMethods.post,
        body: parameterUnitModel?.toJson() ?? {});
    return finalResult;
  }
}
