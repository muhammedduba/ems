part of 'meter_bloc.dart';

abstract class MeterEvent {
  const MeterEvent();
}

class FetchMeterData extends MeterEvent {
  FetchMeterData();
}

class FetchMeterTypeData extends MeterEvent {
  FetchMeterTypeData();
}

class SetMeterData extends MeterEvent {
  final MeterModel? meterModel;
  SetMeterData({this.meterModel});
}

class DeleteMeterData extends MeterEvent {
  final int? meterId;
  DeleteMeterData({this.meterId});
}

class RefreshMeterPage extends MeterEvent {
  RefreshMeterPage();
}
