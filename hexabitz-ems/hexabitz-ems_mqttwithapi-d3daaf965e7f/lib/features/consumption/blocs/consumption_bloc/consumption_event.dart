part of 'consumption_bloc.dart';

abstract class ConsumptionEvent {
  const ConsumptionEvent();
}

class FetchConsumptionData extends ConsumptionEvent {
  FetchConsumptionData();
}

class FetchMeterConsumptionData extends ConsumptionEvent {
  final ConsumptionModel meterConsumptionModel;
  FetchMeterConsumptionData({required this.meterConsumptionModel});
}
