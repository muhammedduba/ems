import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';

class MeterTypeServices {
  static String getMeterTypeDataName = 'getMeterTypeData';
  static Future<FinalResult> getMeterTypeData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_METER_TYPE_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setMeterTypesDataName = 'setMeterTypesData';
  static Future<FinalResult> setMeterTypeData(
      {MeterTypeModel? meterTypeModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.SET_METERTYPES_DATA,
      method: httpMethods.post,
    );

    return finalResult;
  }
}
