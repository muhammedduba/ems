import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/features/analysis/models/multi_date_consumption_model.dart';
import 'package:ems/features/analysis/models/multiple_meter_report_model.dart';

import '../models/parameter_report_model.dart';

class AnalysisServices {
  static String getAnalysisDataName = 'getAnalysisData';
  static Future<FinalResult> getAnalysisData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_ANALYSIS_DATA,
      method: httpMethods.get,
    );
    return finalResult;
  }

  static String getParameterReportDataName = 'getParameterReportData';
  static Future<FinalResult> getParameterReportData(
      {ParameterReportModel? parameterReportModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.GET_PARAMETER_REPORT,
        method: httpMethods.post,
        body: parameterReportModel?.toJson() ?? {});
    return finalResult;
  }

  static String getMultiDateConsumptionDataName = 'getMultiDateConsumptionData';
  static Future<FinalResult> getMultiDateConsumptionData(
      {MultiDateConsumptionModel? multiDateConsumptionModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.GET_MULTI_DATE_CONSUMPTION_REPORT,
        method: httpMethods.post,
        body: multiDateConsumptionModel?.toJson() ?? {});
    return finalResult;
  }

  static String getMultipleMeterReportDataName = 'getMultipleMeterReportData';
  static Future<FinalResult> getMultipleMeterReportData(
      {MultiDateRequestModel? multipleMeterReport}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.GET_MULTIPLE_METER_REPORT,
        method: httpMethods.post,
        body: multipleMeterReport?.toJson() ?? {});
    return finalResult;
  }
}
