import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';

class DashboardServices {
  static String getAdminDashboardName = 'getAdminDashboard';
  static Future<FinalResult> getAdminDashboard() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_ADMIN_DASHBOARD,
      method: httpMethods.get,
    );

    return finalResult;
  }
}
