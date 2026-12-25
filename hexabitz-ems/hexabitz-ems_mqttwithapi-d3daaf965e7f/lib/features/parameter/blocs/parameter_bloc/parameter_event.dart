part of 'parameter_bloc.dart';

abstract class ParameterEvent {
  const ParameterEvent();
}

class FetchParameterData extends ParameterEvent {
  FetchParameterData();
}

class SetParameterFromJson extends ParameterEvent {
  final Map<String, dynamic>? parametersFromJson;
  SetParameterFromJson({this.parametersFromJson});
}

class SetParameter extends ParameterEvent {
  final ParameterModel? parameter;
  SetParameter({this.parameter});
}

class DeleteParameter extends ParameterEvent {
  final int? parameterId;
  DeleteParameter({this.parameterId});
}

class RefreshParameterPage extends ParameterEvent {
  RefreshParameterPage();
}
