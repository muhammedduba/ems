import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/parameter/models/parameter_from_json_model.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/parameter/models/parameter_model.dart';
import 'package:ems/features/parameter/models/parameter_unit_model.dart';
import 'package:ems/features/parameter/models/parameters.dart';
import 'package:ems/features/parameter/repositories/parameter_group_services.dart';
import 'package:ems/features/parameter/repositories/parameter_services.dart';
import 'package:ems/features/parameter/repositories/parameter_unit_services.dart';

part 'parameter_event.dart';
part 'parameter_state.dart';

class ParameterBloc extends Bloc<ParameterEvent, ParameterState> {
  ParameterBloc() : super(ParameterInitial()) {
    on<FetchParameterData>((event, emit) async {
      emit(ParameterLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterServices.getParameterData(),
            name: ParameterServices.getParameterDataName),
        ParallelModel(
            service: ParameterGroupServices.getParameterGroupsData(),
            name: ParameterGroupServices.getParameterGroupsDataName),
        ParallelModel(
            service: ParameterUnitServices.getParameterUnitsData(),
            name: ParameterUnitServices.getParameterUnitsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        Parameters parameters = Parameters.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == ParameterServices.getParameterDataName)
            .finalResult
            .responseData
            ?.data);
        ParameterGroupsModel parameterGroups = ParameterGroupsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ParameterGroupServices.getParameterGroupsDataName)
                .finalResult
                .responseData
                ?.data);
        ParameterUnitsModel parameterUnits = ParameterUnitsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ParameterUnitServices.getParameterUnitsDataName)
                .finalResult
                .responseData
                ?.data);
        emit(ParameterLoaded(
            parameters: parameters,
            parameterGrops: parameterGroups,
            parameterUnits: parameterUnits,
            rebuildNUmber: 0));
      }
    });

    on<SetParameterFromJson>((event, emit) async {
      emit(ParameterLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterServices.setParametersFromJson(
                parametersFromJson: event.parametersFromJson),
            name: ParameterServices.setParametersFromJsonName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 1));
      } else {
        emit(ParameterLoaded(rebuildNUmber: 1));
      }
    });

    on<SetParameter>((event, emit) async {
      emit(ParameterLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterServices.setParameter(parameter: event.parameter),
            name: ParameterServices.setParameterName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        Parameter parameter = Parameter.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == ParameterServices.setParameterName)
            .finalResult
            .responseData
            ?.data);
        print(parameter);
        emit(ParameterLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteParameter>((event, emit) async {
      emit(ParameterLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterServices.deleteParameterData(
                parameterId: event.parameterId),
            name: ParameterServices.deleteParameterDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(ParameterLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshParameterPage>((event, emit) {
      emit(ParameterLoading());
      emit(ParameterLoaded(rebuildNUmber: 1));
    });
  }
}
