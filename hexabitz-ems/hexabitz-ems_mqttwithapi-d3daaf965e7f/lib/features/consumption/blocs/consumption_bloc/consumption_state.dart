part of 'consumption_bloc.dart';

abstract class ConsumptionState {
  final bool rebuild;
  const ConsumptionState({this.rebuild = true});
}

class ConsumptionInitial extends ConsumptionState {}

class ConsumptionLoading extends ConsumptionState {
  ConsumptionLoading({bool rebuild = true}) : super(rebuild: rebuild);
}

class ConsumptionLoaded extends ConsumptionState {
  final ConsumptionDataModel? consumptionDataModel;

  ConsumptionLoaded({this.consumptionDataModel, bool rebuild = true})
      : super(rebuild: rebuild);
}

class MeterConsumptionLoaded extends ConsumptionState {
  final ConsumptionModel? meterConsumptionModel;

  MeterConsumptionLoaded({this.meterConsumptionModel, bool rebuild = true})
      : super(rebuild: rebuild);
}

class ConsumptionLoadError extends ConsumptionState {
  final BaseError error;

  ConsumptionLoadError({required this.error, bool rebuild = true})
      : super(rebuild: rebuild);
}
