part of 'meter_bloc.dart';

abstract class MeterState {
  final int rebuildNUmber;
  const MeterState({this.rebuildNUmber = 0});
}

class MeterInitial extends MeterState {}

class MeterLoading extends MeterState {
  MeterLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class MeterLoaded extends MeterState {
  final MetersModel? meters;
  final MetersModel? notParentMeters;
  final BuildingsModel? buildings;
  final CommonLocationsModel? commonLocations;
  final ApartmentsModel? apartments;
  final TagsModel? tags;
  final DBsModel? dBs;
  final ParameterGroupsModel? parameterGroups;
  final InterfacesModel? interfacesModel;
  final MeterTypesModel? meterTypesModel;

  MeterLoaded(
      {this.meters,
      this.notParentMeters,
      this.buildings,
      this.apartments,
      this.commonLocations,
      this.dBs,
      this.parameterGroups,
      this.tags,
      this.interfacesModel,
      this.meterTypesModel,
      int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class MeterLoadError extends MeterState {
  final BaseError error;

  MeterLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
