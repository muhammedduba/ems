import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/tag/models/tag_model.dart';

class TagServices {
  static String getAllTagsDataName = 'getAllTagsData';

  static Future<FinalResult> getAllTagsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_TAGS_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setTagDataName = 'setTagDataName';
  static Future<FinalResult> setTagData({TagModel? tagModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_TAG_DATA,
        method: httpMethods.post,
        body: tagModel?.toJson() ?? {});
    return finalResult;
  }

  static String deleteTagDataName = 'deleteTagDataName';
  static Future<FinalResult> deleteTagData({int? tagId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_TAG_DATA,
        method: httpMethods.delete,
        queryParameters: {'tagId': tagId});
    return finalResult;
  }
}
