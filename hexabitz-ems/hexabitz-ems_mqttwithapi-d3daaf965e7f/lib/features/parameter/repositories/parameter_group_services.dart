import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';

class ParameterGroupServices {
  static String getParameterGroupsDataName = 'getParameterGroupsDataName';
  static Future<FinalResult> getParameterGroupsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_PARAMETERS_GROUP_DATA,
      method: httpMethods.get,
    );
    return finalResult;
  }

  static String setParameterGroupName = 'setParameterGroupName';
  static Future<FinalResult> setParameterGroup(
      {ParameterGroupModel? parameterGroupModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_PARAMETERS_GROUP_DATA,
        method: httpMethods.post,
        body: parameterGroupModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteParameterGroupDataName = 'deleteParameterGroupDataName';
  static Future<FinalResult> deleteParameterGroupData(
      {int? parameterGroupId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_PARAMETERS_GROUP_DATA,
        method: httpMethods.delete,
        queryParameters: {'paramterGroupId': parameterGroupId});
    return finalResult;
  }
}
