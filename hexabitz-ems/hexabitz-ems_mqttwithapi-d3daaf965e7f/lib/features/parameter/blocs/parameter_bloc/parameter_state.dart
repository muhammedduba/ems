part of 'parameter_bloc.dart';

abstract class ParameterState {
  final int rebuildNUmber;
  const ParameterState({this.rebuildNUmber = 0});
}

class ParameterInitial extends ParameterState {}

class ParameterLoading extends ParameterState {
  ParameterLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ParameterLoaded extends ParameterState {
  final Parameters? parameters;
  final ParameterGroupsModel? parameterGrops;
  final ParameterUnitsModel? parameterUnits;

  ParameterLoaded({
    this.parameters,
    this.parameterGrops,
    this.parameterUnits,
    int rebuildNUmber = 0,
  }) : super(rebuildNUmber: rebuildNUmber);
}

class ParameterGroupLoaded extends ParameterState {
  ParameterGroupLoaded({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ParameterTypeLoaded extends ParameterState {
  ParameterTypeLoaded({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ParameterUnitLoaded extends ParameterState {
  ParameterUnitLoaded({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ParameterLoadError extends ParameterState {
  final BaseError error;

  ParameterLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
