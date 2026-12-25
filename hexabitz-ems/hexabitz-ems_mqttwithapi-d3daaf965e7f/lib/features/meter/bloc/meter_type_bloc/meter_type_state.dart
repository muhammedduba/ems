part of 'meter_type_bloc.dart';

abstract class MeterTypeState {
  final int rebuildNUmber;
  const MeterTypeState({this.rebuildNUmber = 0});
}

class MeterTypeInitial extends MeterTypeState {}

class MeterTypeLoading extends MeterTypeState {
  MeterTypeLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class MeterTypeLoaded extends MeterTypeState {
  final MeterTypesModel? meterTypes;

  MeterTypeLoaded({this.meterTypes, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class MeterTypeLoadError extends MeterTypeState {
  final BaseError error;

  MeterTypeLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
