part of 'parameter_unit_bloc.dart';

abstract class ParameterUnitState {
  final int rebuildNUmber;
  const ParameterUnitState({this.rebuildNUmber = 0});
}

class ParameterUnitInitial extends ParameterUnitState {}

class ParameterUnitLoading extends ParameterUnitState {
  ParameterUnitLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ParameterUnitLoaded extends ParameterUnitState {
  final ParameterUnitsModel? parameterUnitsModel;

  ParameterUnitLoaded({this.parameterUnitsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ParameterUnitLoadError extends ParameterUnitState {
  final BaseError error;

  ParameterUnitLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
