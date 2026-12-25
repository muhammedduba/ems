import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/features/account/models/client_model.dart';
import 'package:ems/features/account/repositories/account_services.dart';
import 'package:ems/features/dashboard/views/widgets/change_password/change_password_widget.dart';

part 'account_event.dart';
part 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  AccountBloc() : super(AccountInitial()) {
    on<SignIn>((event, emit) async {
      emit(AccountLoading());

      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: AccountServices.logIn(
              password: event.password,
              userName: event.userName,
            ),
            name: AccountServices.logInName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(AccountLoadError(error: errorItem.finalResult.error!));
      } else {
        ClientModel clientModel = ClientModel.fromJson(parallelServiceResult
            .firstWhere((element) => element.name == AccountServices.logInName)
            .finalResult
            .responseData
            ?.data);
        StorageService().write("token", clientModel.token!);
        StorageService()
            .write("clientModel", json.encode(clientModel.toJson()));
        AppSettings.token = clientModel.token!;
        AppSettings.clientModel = clientModel;
        AppSettings.userType = clientModel.userRole!;
        emit(AccountLoaded());
      }
    });
    on<ChangePassword>((event, emit) async {
      emit(AccountLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: AccountServices.changePassword(
                oldPassword: event.oldPassword, newPassword: event.newPassword),
            name: AccountServices.changePasswordName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(AccountLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        emit(AccountLoaded(rebuildNUmber: 1));
      }
    });
    on<ChangeCredentials>((event, emit) async {
      emit(AccountLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: AccountServices.changeCredentials(
                newUserName: event.newUserName,
                newFirstName: event.newFirstName,
                newLastName: event.newLastName),
            name: AccountServices.changeCredentialsName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(AccountLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        emit(AccountLoaded(rebuildNUmber: 1));
      }
    });
  }
}
