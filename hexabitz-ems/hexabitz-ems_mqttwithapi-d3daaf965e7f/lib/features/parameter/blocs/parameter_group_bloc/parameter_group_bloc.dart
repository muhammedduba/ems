import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/meter/repositories/meter_type_services.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/parameter/repositories/parameter_group_services.dart';

part 'parameter_group_event.dart';
part 'parameter_group_state.dart';

class ParameterGroupBloc
    extends Bloc<ParameterGroupEvent, ParameterGroupState> {
  ParameterGroupBloc() : super(ParameterGroupInitial()) {
    on<FetchParameterGroupData>((event, emit) async {
      emit(ParameterGroupLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterGroupServices.getParameterGroupsData(),
            name: ParameterGroupServices.getParameterGroupsDataName),
        ParallelModel(
            service: MeterTypeServices.getMeterTypeData(),
            name: MeterTypeServices.getMeterTypeDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterGroupLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        ParameterGroupsModel parameterGroupsModel =
            ParameterGroupsModel.fromJson(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ParameterGroupServices.getParameterGroupsDataName)
                .finalResult
                .responseData
                ?.data);
        MeterTypesModel meterTypesModel = MeterTypesModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == MeterTypeServices.getMeterTypeDataName)
                .finalResult
                .responseData
                ?.data);
        emit(ParameterGroupLoaded(
            parameterGroupsModel: parameterGroupsModel,
            meterTypesModel: meterTypesModel,
            rebuildNUmber: 0));
      }
    });

    on<SetParameterGroup>((event, emit) async {
      emit(ParameterGroupLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterGroupServices.setParameterGroup(
                parameterGroupModel: event.parameterGroupModel),
            name: ParameterGroupServices.setParameterGroupName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterGroupLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        emit(ParameterGroupLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteParameterGroup>((event, emit) async {
      emit(ParameterGroupLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterGroupServices.deleteParameterGroupData(
                parameterGroupId: event.parameterGroupModelId),
            name: ParameterGroupServices.deleteParameterGroupDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterGroupLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(ParameterGroupLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshParameterGroupPage>((event, emit) {
      emit(ParameterGroupLoading());
      emit(ParameterGroupLoaded(rebuildNUmber: 1));
    });
  }
}
