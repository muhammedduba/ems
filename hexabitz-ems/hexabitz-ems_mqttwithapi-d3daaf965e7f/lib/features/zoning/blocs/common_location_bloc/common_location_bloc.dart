import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';
import 'package:ems/features/zoning/repositories/common_location_services/common_location_services.dart';

part 'common_location_event.dart';
part 'common_location_state.dart';

class CommonLocationBloc
    extends Bloc<CommonLocationEvent, CommonLocationState> {
  CommonLocationBloc() : super(CommonLocationInitial()) {
    on<FetchCommonLocationData>((event, emit) async {
      emit(CommonLocationLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: CommonLocationServices.getCurrentUserCommonLocationsData(),
            name: CommonLocationServices.getCurrentUserCommonLocationsDataName),
        ParallelModel(
            service: BuildingServices.getCurrentUserBuildingsData(),
            name: BuildingServices.getCurrentUserBuildingsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(CommonLocationLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        CommonLocationsModel commonLocationsModel =
            CommonLocationsModel.fromJson(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    CommonLocationServices
                        .getCurrentUserCommonLocationsDataName)
                .finalResult
                .responseData
                ?.data);
        BuildingsModel buildingsModel = BuildingsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    BuildingServices.getCurrentUserBuildingsDataName)
                .finalResult
                .responseData
                ?.data);
        emit(CommonLocationLoaded(
            buildingsModel: buildingsModel,
            commonLocationsModel: commonLocationsModel,
            rebuildNUmber: 0));
      }
    });

    on<SetCommonLocationData>((event, emit) async {
      emit(CommonLocationLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: CommonLocationServices.setCommonLocationData(
                commonLocationModel: event.commonLocationModel),
            name: CommonLocationServices.setCommonLocationDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(CommonLocationLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        CommonLocationsModel commonLocationsModel =
            CommonLocationsModel.fromJson(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    CommonLocationServices.setCommonLocationDataName)
                .finalResult
                .responseData
                ?.data);
        print(commonLocationsModel);
        emit(CommonLocationLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteCommonLocationData>((event, emit) async {
      emit(CommonLocationLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: CommonLocationServices.deleteCommonLocationData(
                commonLocationId: event.commonLocationModelId),
            name: CommonLocationServices.deleteCommonLocationDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(CommonLocationLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(CommonLocationLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshCommonLocationPage>((event, emit) {
      emit(CommonLocationLoading());
      emit(CommonLocationLoaded(rebuildNUmber: 1));
    });
  }
}
