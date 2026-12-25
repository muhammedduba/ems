import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/consumption/models/consumption_model.dart';

class ConsumptionServices {
  static String getConsumptionDataName = 'getConsumptionData';
  static Future<FinalResult> getConsumptionData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CONSUMPTION_DATA,
      method: httpMethods.get,
    );
    return finalResult;
  }

  static String getMeterConsumptionDataName = 'getMeterConsumptionData';
  static Future<FinalResult> getMeterConsumptionData(
      {ConsumptionModel? meterConsumptionModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.GET_METER_CONSUMPTION,
        method: httpMethods.post,
        body: meterConsumptionModel?.toJson() ?? {});
    return finalResult;
  }
}
