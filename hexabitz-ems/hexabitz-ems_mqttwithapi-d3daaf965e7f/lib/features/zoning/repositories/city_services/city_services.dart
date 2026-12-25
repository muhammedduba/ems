import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';

class CityServices {
  static String getAllCitiesDataName = 'getAllCitiesData';

  static Future<FinalResult> getAllCitiesData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_ALL_CITIES_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setCityDataName = 'setCityDataName';
  static Future<FinalResult> setCityData({CityModel? cityModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_CITY_DATA,
        method: httpMethods.post,
        body: cityModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteCityDataName = 'deleteCityDataName';
  static Future<FinalResult> deleteCityData({int? cityId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_CITY_DATA,
        method: httpMethods.delete,
        queryParameters: {'cityId': cityId});
    return finalResult;
  }
}
