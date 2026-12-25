import 'package:ems/core/result/response_data.dart';
import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:ems/core/settings/app_settings.dart';
import 'error_handler.dart';

class ApiService {
  /// Replaces the network layer in tests and screenshot runs only.
  @visibleForTesting
  static HttpClientAdapter? debugAdapter;

  static Future<FinalResult> sendRequest(
      {String? url,
      dynamic body,
      Map<String, dynamic>? queryParameters,
      httpMethods? method,
      bool isPublic = false,
      bool? externalService,
      bool? stringResponse}) async {
    print(
        "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< REQUEST URL >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
    print("${ApiUrls.BASE_URL}$url");
    print(
        "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< REQUEST PARAMETERS >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
    print(queryParameters ?? {});
    print(
        "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< REQUEST BODY >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
    print(body ?? {});

    externalService ??= false;

    var options = BaseOptions(
        baseUrl: externalService ? "" : ApiUrls.BASE_URL,
        connectTimeout: const Duration(seconds: 40),
        receiveTimeout: const Duration(seconds: 40),
        contentType: Headers.jsonContentType);

    var dio = Dio(options);
    if (debugAdapter != null) dio.httpClientAdapter = debugAdapter!;
    late Map<String, String> header;
    if (!isPublic) header = {'Authorization': "Bearer ${AppSettings.token}"};
    print('Headers : $header');
    print(
        "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< REQUEST HEADERS >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");

    late Response response;

    try {
      switch (method) {
        case httpMethods.get:
          {
            response = await dio.get(
              url!,
              queryParameters: queryParameters,
              options: Options(
                headers: header,
              ),
            );
            break;
          }

        case httpMethods.post:
          {
            response = await dio.post(
              url!,
              queryParameters: queryParameters,
              options: Options(headers: header),
              data: body,
            );
            break;
          }
        case httpMethods.put:
          {
            response = await dio.put(url!,
                queryParameters: queryParameters,
                options: Options(headers: header),
                data: body);
            break;
          }
        case httpMethods.delete:
          {
            response = await dio.delete(url!,
                queryParameters: queryParameters,
                options: Options(headers: header),
                data: body);
            break;
          }
        default:
          {
            break;
          }
      }
    } on DioException catch (e) {
      print(
          "------------------------ API Exception --------------------------------------");

      return ErrorHandler.handleDioError(e);
    }

    var decodedJson = response.data;
    if (decodedJson is Map<String, dynamic>) {
      return FinalResult(responseData: ResponseData.fromJson(decodedJson));
    } else {
      return FinalResult();
    }
  }
}

enum httpMethods { get, post, put, delete }
