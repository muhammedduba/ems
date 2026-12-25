part of 'city_bloc.dart';

abstract class CityEvent {
  const CityEvent();
}

class FetchCityData extends CityEvent {
  FetchCityData();
}

class SetCityData extends CityEvent {
  final CityModel? cityModel;
  SetCityData({this.cityModel});
}

class DeleteCityData extends CityEvent {
  final int? cityModelId;
  DeleteCityData({this.cityModelId});
}

class RefreshCityPage extends CityEvent {
  RefreshCityPage();
}
