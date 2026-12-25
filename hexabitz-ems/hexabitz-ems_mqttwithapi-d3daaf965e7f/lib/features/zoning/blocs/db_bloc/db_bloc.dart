import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:ems/features/zoning/repositories/db_services/db_services.dart';
import 'package:ems/features/zoning/repositories/smdb_services/smdb_services.dart';

part 'db_event.dart';
part 'db_state.dart';

class DBBloc extends Bloc<DBEvent, DBState> {
  DBBloc() : super(DBInitial()) {
    on<FetchDBData>((event, emit) async {
      emit(DBLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: DBServices.getCurrentUserDBsData(),
            name: DBServices.getCurrentUserDBsDataName),
        ParallelModel(
            service: SMDBServices.getCurrentUserSMDBsData(),
            name: SMDBServices.getCurrentUserSMDBsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(
            DBLoadError(error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        DBsModel dbsModel = DBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == DBServices.getCurrentUserDBsDataName)
            .finalResult
            .responseData
            ?.data);
        SMDBsModel smDBsModel = SMDBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == SMDBServices.getCurrentUserSMDBsDataName)
            .finalResult
            .responseData
            ?.data);
        emit(DBLoaded(
            dbsModel: dbsModel, smDBsModel: smDBsModel, rebuildNUmber: 0));
      }
    });

    on<SetDBData>((event, emit) async {
      emit(DBLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: DBServices.setDBData(dbModel: event.dbModel),
            name: DBServices.setDBDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(
            DBLoadError(error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        DBModel dbModel = DBModel.fromJson(parallelServiceResult
            .firstWhere((element) => element.name == DBServices.setDBDataName)
            .finalResult
            .responseData
            ?.data);
        print(dbModel);
        emit(DBLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteDBData>((event, emit) async {
      emit(DBLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: DBServices.deleteDBgData(dBId: event.dbModelId),
            name: DBServices.deleteDBDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(
            DBLoadError(error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(DBLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshDBPage>((event, emit) {
      emit(DBLoading());
      emit(DBLoaded(rebuildNUmber: 1));
    });
  }
}
