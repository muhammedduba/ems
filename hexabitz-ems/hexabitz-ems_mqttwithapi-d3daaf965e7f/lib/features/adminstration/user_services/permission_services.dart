import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';

class PermissionServices {
  static String getPermissionDataName = 'getPermissionDataName';
  static Future<FinalResult> getPermissionData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_PERMISSION_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setPermissionDataName = 'sePermissionDataName';
  static Future<FinalResult> setPermissionData({RoleModel? roleModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_PERMISSION_DATA,
        method: httpMethods.post,
        body: roleModel?.toJson() ?? {});
    return finalResult;
  }
}
