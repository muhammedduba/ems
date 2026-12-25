import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';

class SectionServices {
  static String getCurrentUserSectionDataName = 'getCurrentUserSectionDataName';
  static Future<FinalResult> getCurrentUserSectionData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_CURENT_USER_SECTION_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setSectionDataName = 'setSectionDataName';
  static Future<FinalResult> setASectionData(
      {SectionModel? sectionModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_SECTION_DATA,
        method: httpMethods.post,
        body: sectionModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteSectionDataName = 'deleteSectionDataName';
  static Future<FinalResult> deleteSectionData({int? sectionId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_SECTION_DATA,
        method: httpMethods.delete,
        queryParameters: {'sectionId': sectionId});
    return finalResult;
  }
}
