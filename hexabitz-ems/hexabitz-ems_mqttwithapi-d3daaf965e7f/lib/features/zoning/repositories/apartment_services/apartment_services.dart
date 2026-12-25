import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';

class ApartmentServices {
  static String getCurrentUserApartmentDataName =
      'getCurrentUserApartmentDataName';
  static Future<FinalResult> getCurrentUserApartmentData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CURENT_USER_APARTMENTS_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setApartmentDataName = 'setApartmentDataName';
  static Future<FinalResult> setApartmentData(
      {ApartmentModel? apartmentModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_APARTMENTS_DATA,
        method: httpMethods.post,
        body: apartmentModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteApartmentDataName = 'deleteApartmentDataName';
  static Future<FinalResult> deleteApartmentData({int? apartmentId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_APARTMENTS_DATA,
        method: httpMethods.delete,
        queryParameters: {'apartmentId': apartmentId});
    return finalResult;
  }
}
