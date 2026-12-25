part of 'parameter_unit_bloc.dart';

abstract class ParameterUnitEvent {
  const ParameterUnitEvent();
}

class FetchParameterUnitData extends ParameterUnitEvent {
  FetchParameterUnitData();
}

class SetParameterUnit extends ParameterUnitEvent {
  final ParameterUnitModel? parameterUnitModel;
  SetParameterUnit({this.parameterUnitModel});
}
