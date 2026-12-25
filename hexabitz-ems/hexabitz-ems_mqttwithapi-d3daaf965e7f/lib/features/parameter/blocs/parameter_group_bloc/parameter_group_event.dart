part of 'parameter_group_bloc.dart';

abstract class ParameterGroupEvent {
  const ParameterGroupEvent();
}

class FetchParameterGroupData extends ParameterGroupEvent {
  FetchParameterGroupData();
}

class SetParameterGroup extends ParameterGroupEvent {
  final ParameterGroupModel? parameterGroupModel;
  SetParameterGroup({this.parameterGroupModel});
}

class DeleteParameterGroup extends ParameterGroupEvent {
  final int? parameterGroupModelId;
  DeleteParameterGroup({this.parameterGroupModelId});
}

class RefreshParameterGroupPage extends ParameterGroupEvent {
  RefreshParameterGroupPage();
}
