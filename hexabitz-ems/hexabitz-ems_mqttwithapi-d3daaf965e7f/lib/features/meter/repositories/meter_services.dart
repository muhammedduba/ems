import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/meter/models/meter_model.dart';

class MeterServices {
  static String getMeterDataName = 'getMeterData';
  static Future<FinalResult> getMeterData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_METERS_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String getNotParentMeterDataName = 'getNotParentMeterData';
  static Future<FinalResult> getNotParentMeterData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_NOT_PARENT_METERS_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setMeterDataName = 'setMeterDataName';
  static Future<FinalResult> setMeterData({MeterModel? meterModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_METERS_DATA,
        method: httpMethods.post,
        body: meterModel?.toJson() ?? {});

    return finalResult;
  }

  static String deleteMeterDataName = 'deleteMeterDataName';
  static Future<FinalResult> deleteMeterData({int? meterId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_METERS_DATA,
        method: httpMethods.delete,
        queryParameters: {'meterId': meterId});
    return finalResult;
  }
}
