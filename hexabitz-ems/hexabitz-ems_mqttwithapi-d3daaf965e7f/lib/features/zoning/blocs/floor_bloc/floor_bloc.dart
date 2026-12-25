import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';
import 'package:ems/features/zoning/repositories/floor_sevices/floor_sevices.dart';

part 'floor_event.dart';
part 'floor_state.dart';

class FloorBloc extends Bloc<FloorEvent, FloorState> {
  FloorBloc() : super(FloorInitial()) {
    on<FetchFloorsData>((event, emit) async {
      emit(FloorLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: FloorServices.getCurrentUserFloorsData(),
            name: FloorServices.getCurrentUserFloorsDataName),
        ParallelModel(
            service: BuildingServices.getCurrentUserBuildingsData(),
            name: BuildingServices.getCurrentUserBuildingsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(FloorLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        FloorsModel floorsModel = FloorsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == FloorServices.getCurrentUserFloorsDataName)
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
        emit(FloorLoaded(
            floorsModel: floorsModel,
            buildingsModel: buildingsModel,
            rebuildNUmber: 0));
      }
    });

    on<SetFloorData>((event, emit) async {
      emit(FloorLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: FloorServices.setFloorData(floorModel: event.floorModel),
            name: FloorServices.setFloorDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(FloorLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        FloorModel floorModel = FloorModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == FloorServices.setFloorDataName)
            .finalResult
            .responseData
            ?.data);
        print(floorModel);
        emit(FloorLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteFloorData>((event, emit) async {
      emit(FloorLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: FloorServices.deleteFloorData(floorId: event.floorModelId),
            name: FloorServices.deleteFloorDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(FloorLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(FloorLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshFloorPage>((event, emit) {
      emit(FloorLoading());
      emit(FloorLoaded(rebuildNUmber: 1));
    });
  }
}
