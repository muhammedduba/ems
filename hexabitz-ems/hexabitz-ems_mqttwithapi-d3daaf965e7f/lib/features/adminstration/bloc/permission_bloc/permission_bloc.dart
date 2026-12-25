import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:ems/features/adminstration/user_services/permission_services.dart';
part 'permission_event.dart';
part 'permission_state.dart';

class PermissionBloc extends Bloc<PermissionEvent, PermissionState> {
  RolesModel? rolesModelBloc;
  PermissionBloc() : super(PermissionInitial()) {
    on<FetchPermissionsData>((event, emit) async {
      emit(PermissionLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: PermissionServices.getPermissionData(),
            name: PermissionServices.getPermissionDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          PermissionLoadError(
            error: errorItem.finalResult.error!,
            rebuildNUmber: 0,
          ),
        );
      } else {
        RolesModel rolesModel = RolesModel.fromJson(
          parallelServiceResult
              .firstWhere(
                (element) =>
                    element.name == PermissionServices.getPermissionDataName,
              )
              .finalResult
              .responseData
              ?.data,
        );
        rolesModelBloc = rolesModel;
        emit(PermissionLoaded(rolesModel: rolesModel, rebuildNUmber: 0));
      }
    });

    on<SetPermissionsData>((event, emit) async {
      emit(PermissionLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: PermissionServices.setPermissionData(
              roleModel: event.roleModel,
            ),
            name: PermissionServices.setPermissionDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          PermissionLoadError(
            error: errorItem.finalResult.error!,
            rebuildNUmber: 0,
          ),
        );
      } else {
        emit(PermissionLoaded(rebuildNUmber: 1));
      }
    });
  }
}
