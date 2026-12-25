import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/settings/models/setting_model.dart';

class SettingServices {
  static String getSettingsDataName = 'getSettingsDataName';
  static Future<FinalResult> getSettingsData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_SETTINGS_DATA,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setSettingsDataName = 'setSettingsDataName';
  static Future<FinalResult> setSettingsData({
    SettingModel? settingModel,
  }) async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.SET_SETTINGS_DATA,
      method: httpMethods.post,
      body: settingModel?.toJson() ?? {},
    );
    return finalResult;
  }
}
