import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';

class ReadingsServices {
  static String getReadingsDataName = 'getReadingsData';
  static Future<FinalResult> getReadingsData(int meterId) async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_READINGS_DATA,
      method: httpMethods.get,
      queryParameters: {'meterId': meterId},
    );

    return finalResult;
  }
}
