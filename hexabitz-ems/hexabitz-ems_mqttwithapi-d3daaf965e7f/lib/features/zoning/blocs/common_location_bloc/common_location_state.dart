part of 'common_location_bloc.dart';

abstract class CommonLocationState {
  final int rebuildNUmber;
  const CommonLocationState({this.rebuildNUmber = 0});
}

class CommonLocationInitial extends CommonLocationState {}

class CommonLocationLoading extends CommonLocationState {
  CommonLocationLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class CommonLocationLoaded extends CommonLocationState {
  final CommonLocationsModel? commonLocationsModel;
  final BuildingsModel? buildingsModel;

  CommonLocationLoaded(
      {this.commonLocationsModel, this.buildingsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class CommonLocationLoadError extends CommonLocationState {
  final BaseError error;

  CommonLocationLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
