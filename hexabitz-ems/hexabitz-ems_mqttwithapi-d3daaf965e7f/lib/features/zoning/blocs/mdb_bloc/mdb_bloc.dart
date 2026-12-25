import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';
import 'package:ems/features/zoning/repositories/mdb_services/mdb_services.dart';

part 'mdb_event.dart';
part 'mdb_state.dart';

class MDBBloc extends Bloc<MDBEvent, MDBState> {
  MDBBloc() : super(MDBInitial()) {
    on<FetchMDBData>((event, emit) async {
      emit(MDBLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: MDBServices.getCurrentUserMDBsData(),
            name: MDBServices.getCurrentUserMDBsDataName),
        ParallelModel(
            service: BuildingServices.getCurrentUserBuildingsData(),
            name: BuildingServices.getCurrentUserBuildingsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(MDBLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        MDBsModel mDBsModel = MDBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == MDBServices.getCurrentUserMDBsDataName)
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
        emit(MDBLoaded(
            buildingsModel: buildingsModel,
            mDBsModel: mDBsModel,
            rebuildNUmber: 0));
      }
    });

    on<SetMDBData>((event, emit) async {
      emit(MDBLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: MDBServices.setMDBData(mDBModel: event.mDBModel),
            name: MDBServices.setMDBDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(MDBLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        MDBModel mDBModel = MDBModel.fromJson(parallelServiceResult
            .firstWhere((element) => element.name == MDBServices.setMDBDataName)
            .finalResult
            .responseData
            ?.data);
        print(mDBModel);
        emit(MDBLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteMDBData>((event, emit) async {
      emit(MDBLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: MDBServices.deleteMDBData(mDBId: event.mDBModelId),
            name: MDBServices.deleteMDBDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(MDBLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(MDBLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshMDBPage>((event, emit) {
      emit(MDBLoading());
      emit(MDBLoaded(rebuildNUmber: 1));
    });
  }
}
