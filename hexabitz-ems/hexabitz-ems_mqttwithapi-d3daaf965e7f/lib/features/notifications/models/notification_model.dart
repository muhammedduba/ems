import 'package:intl/intl.dart';

class NotificationsModel {
  List<NotificationModel>? result = [];
  NotificationsModel({this.result});
  NotificationsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(NotificationModel.fromJson(v));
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

class NotificationModel {
  NotificationModel(
      {this.id,
      this.isRead,
      this.dateOfAlert,
      this.overflowValue,
      this.meterId,
      this.meterName,
      this.alertType,
      this.alertTypeName});
  int? id;
  bool? isRead;
  String? dateOfAlert;
  double? overflowValue;
  int? meterId;
  String? meterName;
  int? alertType;
  String? alertTypeName;

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isRead = json['isRead'] ?? false;
    dateOfAlert = DateFormat(' dd/MM/y - kk:mm:ss')
        .format(DateTime.parse(json['dateOfAlert']));
    overflowValue = json['overflowValue'] / 1 ?? 0.0;
    meterId = json['meterId'] ?? 0;
    meterName = json['meterName'] ?? '-';
    alertType = json['alertType'];
    alertTypeName = json['alertTypeName'] ?? '-';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['isRead'] = isRead;
    data['dateOfAlert'] = dateOfAlert;
    data['overflowValue'] = overflowValue;
    data['meterId'] = meterId;
    data['meterName'] = meterName;
    data['alertType'] = alertType;
    data['alertTypeName'] = alertTypeName;
    return data;
  }
}
