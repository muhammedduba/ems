import 'package:ems/core/result/response_data.dart';
import 'package:ems/core/services/api/error_types.dart';

class FinalResult {
  ResponseData? responseData;
  final BaseError? error;

  FinalResult({this.responseData, this.error});

  bool get hasError {
    return error != null;
  }

  bool get hasData {
    return responseData != null;
  }
}
