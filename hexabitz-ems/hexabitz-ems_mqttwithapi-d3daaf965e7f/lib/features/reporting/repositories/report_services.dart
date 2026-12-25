import 'package:dio/dio.dart';
import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';

import '../models/report_model.dart';

import 'dart:async';
import 'package:http_parser/http_parser.dart';

class ReportServices {
  static String getCurrentUserReportDataName = 'getCurrentUserReportDataName';
  static Future<FinalResult> getCurrentUserReportData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_REPORT,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String getAllCurrentUserReportDataName =
      'getAllCurrentUserReportDataName';
  static Future<FinalResult> getAllCurrentUserReportData() async {
    FinalResult finalResult = await ApiService.sendRequest(
      url: ApiUrls.GET_ALL_REPORTS,
      method: httpMethods.get,
    );

    return finalResult;
  }

  static String setReportDataName = 'setReportDataName';
  static Future<FinalResult> setReportData(
      {ReportFileModel? reportFileModel}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.SET_REPORT_DATA,
        method: httpMethods.post,
        queryParameters: {"name": reportFileModel!.name},
        body: FormData.fromMap({
          'reportFile': await MultipartFile.fromBytes(reportFileModel.bytes,
              filename: reportFileModel.name + '.pdf',
              contentType: MediaType('application', 'pdf')),
        }));
    return finalResult;
  }

  static String deleteReportDataName = 'deleteReportDataName';
  static Future<FinalResult> deleteReportData({int? reportId}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.DELETE_REPORT_DATA,
        method: httpMethods.delete,
        queryParameters: {'reportId': reportId});
    return finalResult;
  }
}
