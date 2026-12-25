import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/settings/models/setting_model.dart';
import 'package:ems/features/settings/repositories/setting_services.dart';

part 'setting_event.dart';
part 'setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  SettingBloc() : super(SettingInitial()) {
    on<FetchSettingData>((event, emit) async {
      emit(SettingLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: SettingServices.getSettingsData(),
            name: SettingServices.getSettingsDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          SettingLoadError(
            error: errorItem.finalResult.error!,
            rebuildNUmber: 0,
          ),
        );
      } else {
        SettingsModel settingModel = SettingsModel.fromJson(
          parallelServiceResult
              .firstWhere(
                (element) =>
                    element.name == SettingServices.getSettingsDataName,
              )
              .finalResult
              .responseData
              ?.data,
        );
        emit(SettingLoaded(settingsModel: settingModel, rebuildNUmber: 0));
      }
    });

    on<SetSettingData>((event, emit) async {
      emit(SettingLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: SettingServices.setSettingsData(
              settingModel: event.settingModel,
            ),
            name: SettingServices.setSettingsDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          SettingLoadError(
            error: errorItem.finalResult.error!,
            rebuildNUmber: 0,
          ),
        );
      } else {
        emit(SettingLoaded(rebuildNUmber: 1));
      }
    });
  }
}
