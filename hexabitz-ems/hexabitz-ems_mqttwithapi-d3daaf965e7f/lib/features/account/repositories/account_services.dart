import 'package:ems/core/result/result.dart';
import 'package:ems/core/services/api/api_service.dart';
import 'package:ems/core/services/api/api_urls.dart';

class AccountServices {
  static String logInName = 'logIn';
  static Future<FinalResult> logIn({String? password, String? userName}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.LOGIN,
        method: httpMethods.post,
        queryParameters: {
          "username": userName,
          "password": password,
        });

    return finalResult;
  }

  static String changePasswordName = 'changePassword';
  static Future<FinalResult> changePassword(
      {String? oldPassword, String? newPassword}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.CHANGE_PASSWORD,
        method: httpMethods.post,
        queryParameters: {
          "oldPassword": oldPassword,
          "newPassword": newPassword,
        });

    return finalResult;
  }

  static String changeCredentialsName = 'changeCredentials';
  static Future<FinalResult> changeCredentials(
      {String? newUserName, String? newFirstName, String? newLastName}) async {
    FinalResult finalResult = await ApiService.sendRequest(
        url: ApiUrls.CHANGE_CREDENTIALS,
        method: httpMethods.post,
        queryParameters: {
          "newUserName": newUserName,
          "newFirstName": newFirstName,
          "newLastName": newLastName,
        });

    return finalResult;
  }
}
