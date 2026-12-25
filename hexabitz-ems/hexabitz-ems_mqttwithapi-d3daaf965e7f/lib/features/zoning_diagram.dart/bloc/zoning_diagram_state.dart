part of 'zoning_diagram_bloc.dart';

abstract class ZoningDiagramState {
  final int rebuildNUmber;
  const ZoningDiagramState({this.rebuildNUmber = 0});
}

class ZoningDiagramInitial extends ZoningDiagramState {}

class ZoningDiagramLoading extends ZoningDiagramState {
  ZoningDiagramLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ZoningDiagramLoaded extends ZoningDiagramState {
  final MetersModel? metersModel;
  final CitiesModel? citiesModel;
  final BuildingsModel? buildingsModel;
  final ApartmentsModel? apartmentsModel;
  final CommonLocationsModel? commonLocationsModel;
  final SectionsModel? sectionsModel;
  final FloorsModel? floorsModel;
  final DBsModel? dbsModel;
  final MDBsModel? mDBsModel;
  final SMDBsModel? smDBsModel;

  ZoningDiagramLoaded(
      {this.metersModel,
      this.citiesModel,
      this.buildingsModel,
      this.apartmentsModel,
      this.commonLocationsModel,
      this.sectionsModel,
      this.floorsModel,
      this.dbsModel,
      this.mDBsModel,
      this.smDBsModel,
      int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ZoningDiagramLoadError extends ZoningDiagramState {
  final BaseError error;

  ZoningDiagramLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
