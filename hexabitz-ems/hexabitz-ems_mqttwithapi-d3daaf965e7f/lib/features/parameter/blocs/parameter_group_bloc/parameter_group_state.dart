part of 'parameter_group_bloc.dart';

abstract class ParameterGroupState {
  final int rebuildNUmber;
  const ParameterGroupState({this.rebuildNUmber = 0});
}

class ParameterGroupInitial extends ParameterGroupState {}

class ParameterGroupLoading extends ParameterGroupState {
  ParameterGroupLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ParameterGroupLoaded extends ParameterGroupState {
  final ParameterGroupsModel? parameterGroupsModel;
  final MeterTypesModel? meterTypesModel;

  ParameterGroupLoaded(
      {this.parameterGroupsModel, this.meterTypesModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ParameterGroupLoadError extends ParameterGroupState {
  final BaseError error;

  ParameterGroupLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
