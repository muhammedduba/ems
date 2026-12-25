import 'dart:io';
import 'package:dio/dio.dart';
import 'package:ems/core/result/result.dart';
import 'error_types.dart';

class ErrorHandler {
  static FinalResult handleDioError<T>(DioException error) {
    print("Dio error : " + (error.message ?? ''));

    if (error.type == DioExceptionType.unknown ||
        error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.badResponse) {
      if (error is SocketException) {
        return FinalResult(error: BaseError(code: error.response!.statusCode));
      }

      if (error.type == DioExceptionType.badResponse) {
        if (error.response!.statusCode == 400) {
          return FinalResult(
              error: BaseError(
                  code: error.response!.statusCode,
                  msg: error.response!.data.toString().contains('message')
                      ? error.response!.data["message"]
                      : error.response!.data.toString()));
        } else {
          print('error.response!.data');
          print(error.response!);
          print('error.response!.data');
          return FinalResult(
              error: BaseError(
                  code: error.response!.statusCode,
                  msg: (error.response!.data != null &&
                          error.response!.data is Map)
                      ? error.response!.data["message"] ??
                          '"Something went wrong!.."'
                      : "Something went wrong!.."));
        }
      } else if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return FinalResult(
            error: BaseError(errorType: ErrorType.internetConnectionError));
      } else if (error.type == DioExceptionType.cancel) {
        return FinalResult(
            error: BaseError(errorType: ErrorType.internetConnectionError));
      } else {
        return FinalResult(
            error: BaseError(errorType: ErrorType.internetConnectionError));
      }
    }
    return FinalResult(
        error: BaseError(errorType: ErrorType.internetConnectionError));
  }
}
