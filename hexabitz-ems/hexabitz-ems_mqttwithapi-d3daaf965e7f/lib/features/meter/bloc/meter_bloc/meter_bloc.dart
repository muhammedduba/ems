import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/meter/models/interface_model.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/meter/repositories/interface_services.dart';
import 'package:ems/features/meter/repositories/meter_services.dart';
import 'package:ems/features/meter/repositories/meter_type_services.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/parameter/repositories/parameter_group_services.dart';
import 'package:ems/features/tag/models/tags_model.dart';
import 'package:ems/features/tag/repositories/tag_services/tag_services.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:ems/features/zoning/repositories/apartment_services/apartment_services.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';
import 'package:ems/features/zoning/repositories/common_location_services/common_location_services.dart';
import 'package:ems/features/zoning/repositories/db_services/db_services.dart';

part 'meter_event.dart';
part 'meter_state.dart';

class MeterBloc extends Bloc<MeterEvent, MeterState> {
  MeterBloc() : super(MeterInitial()) {
    on<FetchMeterData>((event, emit) async {
      emit(MeterLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: MeterServices.getMeterData(),
            name: MeterServices.getMeterDataName),
        ParallelModel(
            service: MeterServices.getNotParentMeterData(),
            name: MeterServices.getNotParentMeterDataName),
        ParallelModel(
            service: ApartmentServices.getCurrentUserApartmentData(),
            name: ApartmentServices.getCurrentUserApartmentDataName),
        ParallelModel(
            service: CommonLocationServices.getCurrentUserCommonLocationsData(),
            name: CommonLocationServices.getCurrentUserCommonLocationsDataName),
        ParallelModel(
            service: DBServices.getCurrentUserDBsData(),
            name: DBServices.getCurrentUserDBsDataName),
        ParallelModel(
            service: TagServices.getAllTagsData(),
            name: TagServices.getAllTagsDataName),
        ParallelModel(
            service: ParameterGroupServices.getParameterGroupsData(),
            name: ParameterGroupServices.getParameterGroupsDataName),
        ParallelModel(
            service: BuildingServices.getCurrentUserBuildingsData(),
            name: BuildingServices.getCurrentUserBuildingsDataName),
        ParallelModel(
            service: InterfaceServices.getInterfacesData(),
            name: InterfaceServices.getInterfacesDataName),
        ParallelModel(
            service: MeterTypeServices.getMeterTypeData(),
            name: MeterTypeServices.getMeterTypeDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(MeterLoadError(error: errorItem.finalResult.error!));
      } else {
        MetersModel metersModel = MetersModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == MeterServices.getMeterDataName)
            .finalResult
            .responseData
            ?.data);
        MetersModel notParentMetersModel = MetersModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == MeterServices.getNotParentMeterDataName)
            .finalResult
            .responseData
            ?.data);
        ApartmentsModel apartmentsModel = ApartmentsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ApartmentServices.getCurrentUserApartmentDataName)
                .finalResult
                .responseData
                ?.data);
        CommonLocationsModel commonLocationsModel =
            CommonLocationsModel.fromJson(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    CommonLocationServices
                        .getCurrentUserCommonLocationsDataName)
                .finalResult
                .responseData
                ?.data);
        DBsModel dBsModel = DBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == DBServices.getCurrentUserDBsDataName)
            .finalResult
            .responseData
            ?.data);
        TagsModel tagsModel = TagsModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == TagServices.getAllTagsDataName)
            .finalResult
            .responseData
            ?.data);
        ParameterGroupsModel parameterGroupsModel =
            ParameterGroupsModel.fromJson(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ParameterGroupServices.getParameterGroupsDataName)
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
        InterfacesModel interfacesModel = InterfacesModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == InterfaceServices.getInterfacesDataName)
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
        emit(MeterLoaded(
            meters: metersModel,
            notParentMeters: notParentMetersModel,
            apartments: apartmentsModel,
            commonLocations: commonLocationsModel,
            dBs: dBsModel,
            parameterGroups: parameterGroupsModel,
            tags: tagsModel,
            buildings: buildingsModel,
            interfacesModel: interfacesModel,
            meterTypesModel: meterTypesModel,
            rebuildNUmber: 0));
      }
    });

    on<SetMeterData>((event, emit) async {
      emit(MeterLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: MeterServices.setMeterData(meterModel: event.meterModel),
            name: MeterServices.setMeterDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(MeterLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        emit(MeterLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteMeterData>((event, emit) async {
      emit(MeterLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: MeterServices.deleteMeterData(meterId: event.meterId),
            name: MeterServices.deleteMeterDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(MeterLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(MeterLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshMeterPage>(
      (event, emit) {
        emit(MeterLoading());
        emit(MeterLoaded(rebuildNUmber: 1));
      },
    );
  }
}
