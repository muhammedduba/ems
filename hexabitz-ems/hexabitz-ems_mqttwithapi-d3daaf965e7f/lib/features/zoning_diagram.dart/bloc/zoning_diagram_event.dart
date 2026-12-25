part of 'zoning_diagram_bloc.dart';

abstract class ZoningDiagramEvent {
  const ZoningDiagramEvent();
}

class FetchZoningDiagramData extends ZoningDiagramEvent {
  FetchZoningDiagramData();
}

class SetZoningDiagramData extends ZoningDiagramEvent {
  final List<MeterModel>? metersModel;
  final List<CityModel>? citiesModel;
  final List<BuildingModel>? buildingsModel;
  final List<ApartmentModel>? apartmentsModel;
  final List<CommonLocationModel>? commonLocationsModel;
  final List<SectionModel>? sectionsModel;
  final List<FloorModel>? floorsModel;
  final List<DBModel>? dbsModel;
  final List<MDBModel>? mDBsModel;
  final List<SMDBModel>? smDBsModel;
  SetZoningDiagramData({
    this.metersModel = const [],
    this.citiesModel = const [],
    this.buildingsModel = const [],
    this.apartmentsModel = const [],
    this.commonLocationsModel = const [],
    this.sectionsModel = const [],
    this.floorsModel = const [],
    this.dbsModel = const [],
    this.mDBsModel = const [],
    this.smDBsModel = const [],
  });
}
