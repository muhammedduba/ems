class AnalysisModel {
  List<Meter>? meters = [];
  List<Parameter>? parameters = [];
  List<MeterType>? meterTypes = [];
  List<ParameterGroup>? parameterGroups = [];
  List<Tag>? tags = [];

  AnalysisModel(
      {this.meters,
      this.parameters,
      this.meterTypes,
      this.parameterGroups,
      this.tags});

  AnalysisModel.fromJson(Map<String, dynamic> json) {
    if (json['meters'] != null) {
      json['meters'].forEach((v) {
        meters!.add(Meter.fromJson(v));
      });
    }
    if (json['parameters'] != null) {
      json['parameters'].forEach((v) {
        parameters!.add(Parameter.fromJson(v));
      });
    }
    if (json['meterTypes'] != null) {
      json['meterTypes'].forEach((v) {
        meterTypes!.add(MeterType.fromJson(v));
      });
    }

    if (json['parameterGroups'] != null) {
      json['parameterGroups'].forEach((v) {
        parameterGroups!.add(ParameterGroup.fromJson(v));
      });
    }

    if (json['tags'] != null) {
      json['tags'].forEach((v) {
        tags!.add(Tag.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (meters != null) {
      data['meters'] = meters!.map((v) => v.toJson()).toList();
    }
    if (parameters != null) {
      data['parameters'] = parameters!.map((v) => v.toJson()).toList();
    }
    if (meterTypes != null) {
      data['meterTypes'] = meterTypes!.map((v) => v.toJson()).toList();
    }
    if (parameterGroups != null) {
      data['parameterGroups'] =
          parameterGroups!.map((v) => v.toJson()).toList();
    }
    if (tags != null) {
      data['tags'] = tags!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Tag {
  int? id;
  String? name;

  Tag({this.id, this.name});

  Tag.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['name'] = name;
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

class MeterType {
  int? id;
  String? name;

  MeterType({this.id, this.name});

  MeterType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['name'] = name;
    return data;
  }
}

class ParameterGroup {
  int? id;
  String? name;
  int? startRegister;
  int? endRegister;
  int? meterTypeId;

  ParameterGroup(
      {this.id,
      this.name,
      this.startRegister,
      this.meterTypeId,
      this.endRegister});

  ParameterGroup.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    startRegister = json['startRegister'];
    endRegister = json['endRegister'];
    meterTypeId = json['meterTypeId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['name'] = name;
    data['startRegister'] = startRegister;
    data['endRegister'] = endRegister;
    data['meterTypeId'] = meterTypeId;
    return data;
  }
}

class Meter {
  int? id;
  String? name;
  int? dbId;
  int? serialNumber;
  int? commonLocationId;
  int? apartmentId;
  int? tagId;
  String? tagName;
  int? modBusAddress;
  int? parameterGroupId;
  String? registrationDate;
  String? outOfServiceDate;
  String? meterType;
  int? meterTypeId;
  int? buildingId;
  String? buildingName;

  Meter({
    this.id,
    this.name,
    this.dbId,
    this.serialNumber,
    this.commonLocationId,
    this.apartmentId,
    this.tagId,
    this.tagName,
    this.modBusAddress,
    this.parameterGroupId,
    this.meterTypeId,
    this.registrationDate,
    this.outOfServiceDate,
    this.meterType,
    this.buildingId,
    this.buildingName,
  });

  Meter.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    dbId = json['dbId'];
    serialNumber = json['serialNumber'];
    commonLocationId = json['commonLocationId'];
    apartmentId = json['apartmentId'];
    tagId = json['tagId'];
    tagName = json['tagName'];
    modBusAddress = json['modBusAddress'];
    parameterGroupId = json['parameterGroupId'];
    registrationDate = json['registrationDate'];
    outOfServiceDate = json['outOfServiceDate'];
    meterType = json['meterType'];
    meterTypeId = json['meterTypeId'];
    buildingId = json['buildingId'];
    buildingName = json['buildingName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['dbId'] = dbId;
    data['serialNumber'] = serialNumber;
    data['commonLocationId'] = commonLocationId;
    data['apartmentId'] = apartmentId;
    data['tagId'] = tagId;
    data['tagName'] = tagName;
    data['modBusAddress'] = modBusAddress;
    data['parameterGroupId'] = parameterGroupId;
    data['registrationDate'] = registrationDate;
    data['outOfServiceDate'] = outOfServiceDate;
    data['meterType'] = meterType;
    data['meterTypeId'] = meterTypeId;
    data['buildingId'] = buildingId;
    data['buildingName'] = buildingName;
    return data;
  }
}
