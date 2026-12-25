class RolesModel {
  List<RoleModel>? result = [];
  RolesModel({this.result});
  RolesModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(RoleModel.fromJson(v));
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

class RoleModel {
  RoleModel({
    this.roleId,
    this.roleName,
    this.contents,
  });

  int? roleId;
  String? roleName;
  List<Content>? contents = [];

  RoleModel.fromJson(Map<String, dynamic> json) {
    roleId = json['roleId'];
    roleName = json['roleName'] ?? '-';
    if (json['contents'] != null) {
      json['contents'].forEach((v) {
        contents!.add(Content.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['roleId'] = roleId;
    data['roleName'] = roleName;
    if (contents != null) {
      data['contents'] = contents!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Content {
  int? content;
  String? contentName;
  bool? canView;
  bool? canAdd;
  bool? canEdit;
  bool? canDownload;
  bool? canDelete;

  Content({
    this.content,
    this.contentName,
    this.canView,
    this.canAdd,
    this.canEdit,
    this.canDownload,
    this.canDelete,
  });
  factory Content.full() {
    return Content(
        canAdd: true,
        canDelete: true,
        canEdit: true,
        canView: true,
        canDownload: true);
  }

  Content.fromJson(Map<String, dynamic> json) {
    content = json['content'];
    contentName = json['contentName'] ?? '-';
    canView = json['canView'] ?? false;
    canAdd = json['canAdd'] ?? false;
    canEdit = json['canEdit'] ?? false;
    canDownload = json['canDownload'] ?? false;
    canDelete = json['canDelete'] ?? false;
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['content'] = content;
    data['contentName'] = contentName;
    data['canView'] = canView;
    data['canAdd'] = canAdd;
    data['canEdit'] = canEdit;
    data['canDownload'] = canDownload;
    data['canDelete'] = canDelete;
    return data;
  }
}
