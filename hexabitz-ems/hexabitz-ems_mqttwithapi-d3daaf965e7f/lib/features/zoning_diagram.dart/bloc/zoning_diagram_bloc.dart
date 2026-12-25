import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/meter/repositories/meter_services.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:ems/features/zoning/repositories/apartment_services/apartment_services.dart';
import 'package:ems/features/zoning/repositories/building_services/building_services.dart';
import 'package:ems/features/zoning/repositories/city_services/city_services.dart';
import 'package:ems/features/zoning/repositories/common_location_services/common_location_services.dart';
import 'package:ems/features/zoning/repositories/db_services/db_services.dart';
import 'package:ems/features/zoning/repositories/floor_sevices/floor_sevices.dart';
import 'package:ems/features/zoning/repositories/mdb_services/mdb_services.dart';
import 'package:ems/features/zoning/repositories/section_services/section_services.dart';
import 'package:ems/features/zoning/repositories/smdb_services/smdb_services.dart';

part 'zoning_diagram_event.dart';
part 'zoning_diagram_state.dart';

class ZoningDiagramBloc extends Bloc<ZoningDiagramEvent, ZoningDiagramState> {
  ZoningDiagramBloc() : super(ZoningDiagramInitial()) {
    on<FetchZoningDiagramData>((event, emit) async {
      emit(ZoningDiagramLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: CityServices.getAllCitiesData(),
            name: CityServices.getAllCitiesDataName),
        ParallelModel(
            service: BuildingServices.getCurrentUserBuildingsData(),
            name: BuildingServices.getCurrentUserBuildingsDataName),
        ParallelModel(
            service: ApartmentServices.getCurrentUserApartmentData(),
            name: ApartmentServices.getCurrentUserApartmentDataName),
        ParallelModel(
            service: CommonLocationServices.getCurrentUserCommonLocationsData(),
            name: CommonLocationServices.getCurrentUserCommonLocationsDataName),
        ParallelModel(
            service: SectionServices.getCurrentUserSectionData(),
            name: SectionServices.getCurrentUserSectionDataName),
        ParallelModel(
            service: FloorServices.getCurrentUserFloorsData(),
            name: FloorServices.getCurrentUserFloorsDataName),
        ParallelModel(
            service: DBServices.getCurrentUserDBsData(),
            name: DBServices.getCurrentUserDBsDataName),
        ParallelModel(
            service: MDBServices.getCurrentUserMDBsData(),
            name: MDBServices.getCurrentUserMDBsDataName),
        ParallelModel(
            service: SMDBServices.getCurrentUserSMDBsData(),
            name: SMDBServices.getCurrentUserSMDBsDataName),
        ParallelModel(
            service: MeterServices.getMeterData(),
            name: MeterServices.getMeterDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ZoningDiagramLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        CitiesModel citiesModel = CitiesModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == CityServices.getAllCitiesDataName)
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

        ApartmentsModel apartmentsModel = ApartmentsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ApartmentServices.getCurrentUserApartmentDataName)
                .finalResult
                .responseData
                ?.data);

        FloorsModel floorsModel = FloorsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == FloorServices.getCurrentUserFloorsDataName)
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

        SectionsModel sectionsModel = SectionsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    SectionServices.getCurrentUserSectionDataName)
                .finalResult
                .responseData
                ?.data);

        DBsModel dbsModel = DBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == DBServices.getCurrentUserDBsDataName)
            .finalResult
            .responseData
            ?.data);

        MDBsModel mDBsModel = MDBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == MDBServices.getCurrentUserMDBsDataName)
            .finalResult
            .responseData
            ?.data);

        SMDBsModel smDBsModel = SMDBsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == SMDBServices.getCurrentUserSMDBsDataName)
            .finalResult
            .responseData
            ?.data);

        MetersModel metersModel = MetersModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == MeterServices.getMeterDataName)
            .finalResult
            .responseData
            ?.data);

        emit(ZoningDiagramLoaded(
            citiesModel: citiesModel,
            buildingsModel: buildingsModel,
            apartmentsModel: apartmentsModel,
            commonLocationsModel: commonLocationsModel,
            sectionsModel: sectionsModel,
            floorsModel: floorsModel,
            dbsModel: dbsModel,
            smDBsModel: smDBsModel,
            mDBsModel: mDBsModel,
            metersModel: metersModel));
      }
    });

    on<SetZoningDiagramData>((event, emit) async {
      emit(ZoningDiagramLoading());
      List<ParallelModel> parallelsModel = [];

      if (event.citiesModel!.isNotEmpty && event.citiesModel != null) {
        for (int i = 0; i < event.citiesModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service:
                    CityServices.setCityData(cityModel: event.citiesModel![i]),
                name: CityServices.setCityDataName + i.toString()),
          );
        }
      }

      if (event.buildingsModel!.isNotEmpty && event.buildingsModel != null) {
        for (int i = 0; i < event.buildingsModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service: BuildingServices.setBuildingData(
                    buildingModel: event.buildingsModel![i]),
                name: BuildingServices.setBuildingDataName + i.toString()),
          );
        }
      }

      if (event.apartmentsModel!.isNotEmpty && event.apartmentsModel != null) {
        for (int i = 0; i < event.apartmentsModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service: ApartmentServices.setApartmentData(
                    apartmentModel: event.apartmentsModel![i]),
                name: ApartmentServices.setApartmentDataName + i.toString()),
          );
        }
      }

      if (event.commonLocationsModel!.isNotEmpty &&
          event.commonLocationsModel != null) {
        for (int i = 0; i < event.commonLocationsModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service: CommonLocationServices.setCommonLocationData(
                    commonLocationModel: event.commonLocationsModel![i]),
                name: CommonLocationServices.setCommonLocationDataName +
                    i.toString()),
          );
        }
      }

      if (event.sectionsModel!.isNotEmpty && event.sectionsModel != null) {
        for (int i = 0; i < event.sectionsModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service: SectionServices.setASectionData(
                    sectionModel: event.sectionsModel![i]),
                name: SectionServices.setSectionDataName + i.toString()),
          );
        }
      }

      if (event.floorsModel!.isNotEmpty && event.floorsModel != null) {
        for (int i = 0; i < event.floorsModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service: FloorServices.setFloorData(
                    floorModel: event.floorsModel![i]),
                name: FloorServices.setFloorDataName + i.toString()),
          );
        }
      }

      if (event.dbsModel!.isNotEmpty && event.dbsModel != null) {
        for (int i = 0; i < event.dbsModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service: DBServices.setDBData(dbModel: event.dbsModel![i]),
                name: DBServices.setDBDataName + i.toString()),
          );
        }
      }

      if (event.mDBsModel!.isNotEmpty && event.mDBsModel != null) {
        for (int i = 0; i < event.mDBsModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service: MDBServices.setMDBData(mDBModel: event.mDBsModel![i]),
                name: MDBServices.setMDBDataName + i.toString()),
          );
        }
      }

      if (event.smDBsModel!.isNotEmpty && event.smDBsModel != null) {
        for (int i = 0; i < event.smDBsModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service:
                    SMDBServices.setSMDBData(smDBModel: event.smDBsModel![i]),
                name: SMDBServices.setSMDBDataName + i.toString()),
          );
        }
      }

      if (event.metersModel!.isNotEmpty && event.metersModel != null) {
        for (int i = 0; i < event.metersModel!.length; i++) {
          parallelsModel.add(
            ParallelModel(
                service: MeterServices.setMeterData(
                    meterModel: event.metersModel![i]),
                name: MeterServices.setMeterDataName + i.toString()),
          );
        }
      }

      ParallelService parallelService =
          ParallelService(services: parallelsModel);

      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ZoningDiagramLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        if (event.citiesModel!.isNotEmpty && event.citiesModel != null) {
          for (int i = 0; i < event.citiesModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name == CityServices.setCityDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.buildingsModel!.isNotEmpty && event.buildingsModel != null) {
          for (int i = 0; i < event.buildingsModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    BuildingServices.setBuildingDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.apartmentsModel!.isNotEmpty &&
            event.apartmentsModel != null) {
          for (int i = 0; i < event.apartmentsModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ApartmentServices.setApartmentDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.commonLocationsModel!.isNotEmpty &&
            event.commonLocationsModel != null) {
          for (int i = 0; i < event.commonLocationsModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    CommonLocationServices.setCommonLocationDataName +
                        i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.sectionsModel!.isNotEmpty && event.sectionsModel != null) {
          for (int i = 0; i < event.sectionsModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    SectionServices.setSectionDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.floorsModel!.isNotEmpty && event.floorsModel != null) {
          for (int i = 0; i < event.floorsModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    FloorServices.setFloorDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.dbsModel!.isNotEmpty && event.dbsModel != null) {
          for (int i = 0; i < event.dbsModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name == DBServices.setDBDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.mDBsModel!.isNotEmpty && event.mDBsModel != null) {
          for (int i = 0; i < event.mDBsModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name == MDBServices.setMDBDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.smDBsModel!.isNotEmpty && event.smDBsModel != null) {
          for (int i = 0; i < event.smDBsModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name == SMDBServices.setSMDBDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        if (event.metersModel!.isNotEmpty && event.metersModel != null) {
          for (int i = 0; i < event.metersModel!.length; i++) {
            print(parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    MeterServices.setMeterDataName + i.toString())
                .finalResult
                .responseData
                ?.data);
          }
        }

        emit(ZoningDiagramLoaded(rebuildNUmber: 1));
      }
    });
  }
}
