import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/meter/models/interface_model.dart';
import 'package:ems/features/meter/repositories/interface_services.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';

part 'interface_event.dart';
part 'interface_state.dart';

class InterfaceBloc extends Bloc<InterfaceEvent, InterfaceState> {
  InterfaceBloc() : super(InterfaceInitial()) {
    on<FetchInterfaceData>((event, emit) async {
      emit(InterfaceLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: InterfaceServices.getInterfacesData(),
            name: InterfaceServices.getInterfacesDataName),
        ParallelModel(
            service: BuildingServices.getCurrentUserBuildingsData(),
            name: BuildingServices.getCurrentUserBuildingsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(InterfaceLoadError(error: errorItem.finalResult.error!));
      } else {
        InterfacesModel interfacesModel = InterfacesModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == InterfaceServices.getInterfacesDataName)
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
        emit(InterfaceLoaded(
            interfaces: interfacesModel, buildings: buildingsModel));
      }
    });

    on<SetInterfaceData>((event, emit) async {
      emit(InterfaceLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: InterfaceServices.setInterfacesData(
                interfaceModel: event.interfaceModel),
            name: InterfaceServices.setInterfacesDataName),
      ]);
      print(event.interfaceModel!.toJson());
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(InterfaceLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        emit(InterfaceLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteInterfaceData>((event, emit) async {
      emit(InterfaceLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: InterfaceServices.deleteInterfaceData(
                interfaceId: event.interfaceId),
            name: InterfaceServices.deleteInterfaceDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(InterfaceLoadError(error: errorItem.finalResult.error!));
      } else {
        emit(InterfaceLoaded(rebuildNUmber: 1));
      }
    });

    on<ResetInterfaceData>((event, emit) async {
      emit(InterfaceLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: InterfaceServices.resetInterfaceData(
                interfaceId: event.interfaceId),
            name: InterfaceServices.resetInterfaceDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(InterfaceLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(InterfaceLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshInterfacePage>(
      (event, emit) {
        emit(InterfaceLoading());
        emit(InterfaceLoaded(rebuildNUmber: 1));
      },
    );
  }
}
