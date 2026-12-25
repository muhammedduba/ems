part of 'building_bloc.dart';

abstract class BuildingState {
  final int rebuildNUmber;
  const BuildingState({this.rebuildNUmber = 0});
}

class BuildingInitial extends BuildingState {}

class BuildingLoading extends BuildingState {
  BuildingLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class BuildingLoaded extends BuildingState {
  final BuildingsModel? buildingsModel;
  final CitiesModel? citiesModel;

  BuildingLoaded({this.buildingsModel, this.citiesModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class BuildingLoadError extends BuildingState {
  final BaseError error;

  BuildingLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
