class SettingsModel {
  List<SettingModel>? result = [];
  SettingsModel({this.result});
  SettingsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(SettingModel.fromJson(v));
      });
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (result != null) {
      data['result'] = result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SettingModel {
  SettingModel({
    this.id,
    this.name,
    this.value,
    this.description,
  });

  int? id;

  String? name;

  String? value;

  String? description;

  SettingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'] ?? '-';
    value = json['value'] ?? '0';
    description = json['description'] ?? '-';
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['name'] = name;
    data['value'] = value;
    data['description'] = description;
    return data;
  }
}
