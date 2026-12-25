import 'dart:async';
import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/features/account/models/client_model.dart';

part 'splash_screen_event.dart';
part 'splash_screen_state.dart';

class SplashScreenBloc extends Bloc<SplashScreenEvent, SplashScreenState> {
  SplashScreenBloc() : super(SplashScreenInitial()) {
    on<FetchSplashScreenData>((event, emit) async {
      emit(SplashScreenLoading());
      //delete this line when using api
      await Future.delayed(const Duration(seconds: 5));
/*      ApiUrls.BASE_URL =
          await StorageService().read("URL") ?? "https://localhost:5001/api/";*/
      ApiUrls.BASE_URL = await StorageService().read("URL") ??
          "http://hexabitzz-001-site1.itempurl.com/api/";
      String token = await StorageService().read("token") ?? "";
      AppSettings.token = token;
      if (token.isNotEmpty) {
        String clientString = await StorageService().read("clientModel") ?? "";
        AppSettings.clientModel =
            ClientModel.fromJson(json.decode(clientString));
        AppSettings.userType = AppSettings.clientModel!.userRole ?? 0;
        AppSettings.userId = AppSettings.clientModel!.userId ?? 0;
      }

      emit(SplashScreenLoaded(token: token));
    });
  }
}
