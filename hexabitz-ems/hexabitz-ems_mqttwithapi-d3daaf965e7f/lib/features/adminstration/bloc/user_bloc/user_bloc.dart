import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/adminstration/models/user_model/users_model.dart';
import 'package:ems/features/adminstration/user_services/user_services.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/repositories/apartment_services/apartment_services.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserInitial()) {
    on<FetchUsersData>((event, emit) async {
      emit(UserLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: UserServices.getCurrentUserData(),
            name: UserServices.getCurrentUserDataName,
          ),
          ParallelModel(
            service: ApartmentServices.getCurrentUserApartmentData(),
            name: ApartmentServices.getCurrentUserApartmentDataName,
          ),
          ParallelModel(
            service: BuildingServices.getCurrentUserBuildingsData(),
            name: BuildingServices.getCurrentUserBuildingsDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          UserLoadError(error: errorItem.finalResult.error!, rebuildNUmber: 0),
        );
      } else {
        ApartmentsModel apartmentsModel = ApartmentsModel.fromJson(
          parallelServiceResult
              .firstWhere(
                (element) =>
                    element.name ==
                    ApartmentServices.getCurrentUserApartmentDataName,
              )
              .finalResult
              .responseData
              ?.data,
        );
        UsersModel usersModel = UsersModel.fromJson(
          parallelServiceResult
              .firstWhere(
                (element) =>
                    element.name == UserServices.getCurrentUserDataName,
              )
              .finalResult
              .responseData
              ?.data,
        );

        BuildingsModel buildingsModel = BuildingsModel.fromJson(
          parallelServiceResult
              .firstWhere(
                (element) =>
                    element.name ==
                    BuildingServices.getCurrentUserBuildingsDataName,
              )
              .finalResult
              .responseData
              ?.data,
        );
        emit(
          UserLoaded(
            apartmentsModel: apartmentsModel,
            usersModel: usersModel,
            buildingsModel: buildingsModel,
            rebuildNUmber: 0,
          ),
        );
      }
    });

    on<SetUserData>((event, emit) async {
      emit(UserLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: UserServices.setUserData(userModel: event.userModel),
            name: UserServices.setUserDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          UserLoadError(error: errorItem.finalResult.error!, rebuildNUmber: 2),
        );
      } else {
        print(
          parallelServiceResult
              .firstWhere(
                (element) => element.name == UserServices.setUserDataName,
              )
              .finalResult
              .responseData
              ?.data,
        );
        emit(UserLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteUserData>((event, emit) async {
      emit(UserLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: UserServices.deleteDeleteData(userId: event.userId),
            name: UserServices.deleteDeleteDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          UserLoadError(error: errorItem.finalResult.error!, rebuildNUmber: 0),
        );
      } else {
        emit(UserLoaded(rebuildNUmber: 1));
      }
    });

    on<EndConsumerProperty>((event, emit) async {
      emit(UserLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: UserServices.endConsumerProperty(
              consumerId: event.consumerId,
              apartmentId: event.apartmentId,
            ),
            name: UserServices.endConsumerPropertyName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          UserLoadError(error: errorItem.finalResult.error!, rebuildNUmber: 0),
        );
      } else {
        emit(UserLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshUserPage>((event, emit) async {
      emit(UserLoading());
      emit(UserLoaded(rebuildNUmber: 1));
    });
  }
}
