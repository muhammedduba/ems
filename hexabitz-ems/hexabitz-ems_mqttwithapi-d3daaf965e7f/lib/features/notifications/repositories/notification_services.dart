import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';

class NotificationServices {
  static String getCurrentUserNotificationsDataName =
      'getCurrentUserNotificationsDataName';
  static Future<FinalResult> getCurrentUserNotificationsData({
    bool? getAll,
  }) async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_ALL_ALERTS,
      method: httpMethods.get,
      queryParameters: {'all': getAll ?? true},
    );

    return finalResult;
  }

  static String setNotificationASReadDataName = 'setNotificationASReadDataName';
  static Future<FinalResult> setNotificationASReadData({
    int? notificationId,
  }) async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.SET_ALERT_READ_AS_READ,
      method: httpMethods.post,
      queryParameters: {'alertId': notificationId ?? 0},
    );
    return finalResult;
  }

  static String deleteNotificationDataName = 'deleteNotificationDataName';
  static Future<FinalResult> deleteNotificationData({
    int? notificationId,
  }) async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.DELETE_ALERT_DATA,
      method: httpMethods.delete,
      queryParameters: {'alertId': notificationId},
    );
    return finalResult;
  }
}
