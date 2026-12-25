import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';
import 'package:ems/features/zoning/repositories/city_services/city_services.dart';

part 'building_event.dart';
part 'building_state.dart';

class BuildingBloc extends Bloc<BuildingEvent, BuildingState> {
  BuildingBloc() : super(BuildingInitial()) {
    on<FetchBuildingsData>((event, emit) async {
      emit(BuildingLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: BuildingServices.getCurrentUserBuildingsData(),
            name: BuildingServices.getCurrentUserBuildingsDataName),
        ParallelModel(
            service: CityServices.getAllCitiesData(),
            name: CityServices.getAllCitiesDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(BuildingLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        BuildingsModel buildingsModel = BuildingsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    BuildingServices.getCurrentUserBuildingsDataName)
                .finalResult
                .responseData
                ?.data);
        CitiesModel citiesModel = CitiesModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == CityServices.getAllCitiesDataName)
            .finalResult
            .responseData
            ?.data);
        emit(BuildingLoaded(
            buildingsModel: buildingsModel,
            citiesModel: citiesModel,
            rebuildNUmber: 0));
      }
    });

    on<SetBuildingData>((event, emit) async {
      emit(BuildingLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: BuildingServices.setBuildingData(
                buildingModel: event.buildingModel),
            name: BuildingServices.setBuildingDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(BuildingLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        BuildingModel buildingModel = BuildingModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == BuildingServices.setBuildingDataName)
                .finalResult
                .responseData
                ?.data);
        print(buildingModel);
        emit(BuildingLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteBuildingData>((event, emit) async {
      emit(BuildingLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: BuildingServices.deleteBuildingData(
                buildingId: event.buildingId),
            name: BuildingServices.deleteBuildingDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(BuildingLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(BuildingLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshBuildingPage>((event, emit) {
      emit(BuildingLoading());
      emit(BuildingLoaded(rebuildNUmber: 1));
    });
  }
}
