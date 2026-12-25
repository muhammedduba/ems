import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:ems/features/zoning/repositories/mdb_services/mdb_services.dart';
import 'package:ems/features/zoning/repositories/smdb_services/smdb_services.dart';

part 'smdb_event.dart';
part 'smdb_state.dart';

class SMDBBloc extends Bloc<SMDBEvent, SMDBState> {
  SMDBBloc() : super(SMDBInitial()) {
    on<FetchSMDBData>((event, emit) async {
      emit(SMDBLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: SMDBServices.getCurrentUserSMDBsData(),
            name: SMDBServices.getCurrentUserSMDBsDataName),
        ParallelModel(
            service: MDBServices.getCurrentUserMDBsData(),
            name: MDBServices.getCurrentUserMDBsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(SMDBLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        SMDBsModel smDBsModel = SMDBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == SMDBServices.getCurrentUserSMDBsDataName)
            .finalResult
            .responseData
            ?.data);
        MDBsModel mDBsModel = MDBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == MDBServices.getCurrentUserMDBsDataName)
            .finalResult
            .responseData
            ?.data);
        emit(SMDBLoaded(
            smDBsModel: smDBsModel, mDBsModel: mDBsModel, rebuildNUmber: 0));
      }
    });

    on<SetSmDBData>((event, emit) async {
      emit(SMDBLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: SMDBServices.setSMDBData(smDBModel: event.smDBModel),
            name: SMDBServices.setSMDBDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(SMDBLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        SMDBModel smDBModel = SMDBModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == SMDBServices.setSMDBDataName)
            .finalResult
            .responseData
            ?.data);
        print(smDBModel);
        emit(SMDBLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteSmDBData>((event, emit) async {
      emit(SMDBLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: SMDBServices.deleteSMDBData(sMDBId: event.smDBModelId),
            name: SMDBServices.deleteSMDBDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(SMDBLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(SMDBLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshSMDBPage>((event, emit) {
      emit(SMDBLoading());
      emit(SMDBLoaded(rebuildNUmber: 1));
    });
  }
}
