class ConsumptionDataModel {
  List<Meter>? meters = [];
  List<Tag>? tags = [];
  List<MeterType>? types = [];
  List<int>? dateGroups = [];

  ConsumptionDataModel({
    this.meters,
    this.tags,
    this.types,
    this.dateGroups,
  });

  ConsumptionDataModel.fromJson(Map<String, dynamic> json) {
    if (json['meters'] != null) {
      json['meters'].forEach((v) {
        meters!.add(Meter.fromJson(v));
      });
    }
    if (json['tags'] != null) {
      json['tags'].forEach((v) {
        tags!.add(Tag.fromJson(v));
      });
    }
    if (json['types'] != null) {
      json['types'].forEach((v) {
        types!.add(MeterType.fromJson(v));
      });
    }

    if (json['dateGroups'] != null) {
      json['dateGroups'].forEach((v) {
        dateGroups!.add(v);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (meters != null) {
      data['meters'] = meters!.map((v) => v.toJson()).toList();
    }
    if (tags != null) {
      data['tags'] = tags!.map((v) => v.toJson()).toList();
    }
    if (types != null) {
      data['types'] = types!.map((v) => v.toJson()).toList();
    }
    data['dateGroups'] = dateGroups;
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

class Meter {
  int? id;
  String? name;
  int? dbId;
  int? serialNumber;
  int? commonLocationId;
  int? apartmentId;
  int? tagId;
  String? tagName;
  int? meterTypeId;
  int? modBusAddress;
  int? parameterGroupId;
  String? registrationDate;
  String? outOfServiceDate;
  String? meterType;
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
