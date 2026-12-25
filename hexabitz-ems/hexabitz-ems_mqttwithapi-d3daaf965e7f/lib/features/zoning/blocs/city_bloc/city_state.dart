part of 'city_bloc.dart';

abstract class CityState {
  final int rebuildNUmber;
  const CityState({this.rebuildNUmber = 0});
}

class CityInitial extends CityState {}

class CityLoading extends CityState {
  CityLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class CityLoaded extends CityState {
  final List<CityModel>? cityData;
  CityLoaded({this.cityData, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class CityLoadError extends CityState {
  final BaseError error;

  CityLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
