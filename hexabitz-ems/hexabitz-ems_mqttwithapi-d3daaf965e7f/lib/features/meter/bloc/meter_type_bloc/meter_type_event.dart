part of 'meter_type_bloc.dart';

abstract class MeterTypeEvent {
  const MeterTypeEvent();
}

class FetchMeterTypeData extends MeterTypeEvent {
  FetchMeterTypeData();
}

class FetchMeterTypeTypeData extends MeterTypeEvent {
  FetchMeterTypeTypeData();
}

class SetMeterTypeData extends MeterTypeEvent {
  final MeterTypeModel? meterTypeModel;
  SetMeterTypeData({this.meterTypeModel});
}

class RefreshMeterTypePage extends MeterTypeEvent {
  RefreshMeterTypePage();
}
