class ParametersFromJson {
  List<Parameter>? parameters = [];
  int? parameterGroupId;
  String? parameterGroupName;
  int? startRegister;
  int? endRegister;
  int? meterTypeId;

  ParametersFromJson(
      {this.parameters,
      this.parameterGroupId,
      this.parameterGroupName,
      this.startRegister,
      this.endRegister,
      this.meterTypeId});

  ParametersFromJson.fromJson(Map<String, dynamic> json) {
    if (json['parameters'] != null) {
      json['parameters'].forEach((v) {
        parameters!.add(Parameter.fromJson(v));
      });
    }
    parameterGroupId = json['parameterGroupId'];
    parameterGroupName = json['parameterGroupName'];
    startRegister = json['startRegister'];
    endRegister = json['endRegister'];
    meterTypeId = json['meterTypeId'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (parameters != null) {
      data['parameters'] = parameters!.map((v) => v.toJson()).toList();
    }
    data['parameterGroupId'] = parameterGroupId;
    data['parameterGroupName'] = parameterGroupName;
    data['startRegister'] = startRegister;
    data['endRegister'] = endRegister;
    data['meterTypeId'] = meterTypeId;
    return data;
  }
}

class Parameter {
  int? id;
  String? name;
  String? byteOrder;
  int? multiplyValue;
  int? displayAs;
  bool? isEnergy;
  int? parameterGroupId;
  int? parameterUnitId;
  int? parameterType;

  Parameter(
      {this.id,
      this.name,
      this.byteOrder,
      this.multiplyValue,
      this.displayAs,
      this.isEnergy,
      this.parameterGroupId,
      this.parameterUnitId,
      this.parameterType});

  Parameter.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    byteOrder = json['byteOrder'];
    multiplyValue = json['multiplyValue'];
    displayAs = json['displayAs'];
    isEnergy = json['isEnergy'];
    parameterGroupId = json['parameterGroupId'];
    parameterUnitId = json['parameterUnitId'];
    parameterType = json['parameterType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['name'] = name;
    data['byteOrder'] = byteOrder;
    data['multiplyValue'] = multiplyValue;
    data['displayAs'] = displayAs;
    data['isEnergy'] = isEnergy;
    data['parameterGroupId'] = parameterGroupId;
    data['parameterUnitId'] = parameterUnitId;
    data['parameterType'] = parameterType;

    return data;
  }
}
