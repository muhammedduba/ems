import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../core/strings_manager/strings_manager.dart';

class ReportsModel {
  List<ReportModel>? result = [];
  ReportsModel({this.result});
  ReportsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(ReportModel.fromJson(v));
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

class ReportFileModel {
  final List<int> bytes;
  final String name;
  const ReportFileModel({
    required this.bytes,
    required this.name,
  });
}

class ReportModel {
  const ReportModel({
    required this.id,
    required this.name,
    required this.url,
    required this.date,
    required this.userId,
  });

  final int id;

  final String name;

  final String url;

  final String date;

  final int userId;

/*  static final List<ApartmentModel> apartmentDummyData = [
    ApartmentModel(1, 'apartment1', 1, 'sectionName', 1, 'descreption')
  ];*/
  static final List<String> buildingColumns = [
    // 'id',
    'Name',
    // 'Section id',
    'Date',
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        // DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        // DataGridCell(columnName: 'Section id', value: sectionId),
        DataGridCell(columnName: 'Date', value: date),
      ],
    );
  }

  static List<GridColumn> getGridColumns(List<bool> visibility) {
    return [
      // GridColumn(
      //     columnName: 'buttonColumn',
      //     label: Container(
      //         padding: const EdgeInsets.all(8.0),
      //         alignment: Alignment.center,
      //         child: const Text('Options',
      //             style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Name',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(
                StringsManager.name.tr(),
                style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657)),
              ))),
/*      GridColumn(
          columnName: 'Section id',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text(
                'Section id',
                style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657)),
              ))),*/
      GridColumn(
          columnName: 'Date',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(
                StringsManager.date.tr(),
                style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657)),
              ))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.contains(searchWord) || date.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'date': date,
      'userId': userId,
    };
  }

  factory ReportModel.fromJson(Map<String, dynamic> map) {
    return ReportModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      url: map['url'] ?? '',
      date: (map['date'] == "0001-01-01T00:00:00")
          ? '-'
          : DateFormat(' dd/MM/y - kk:mm:ss')
              .format(DateTime.parse(map['date'])),
      userId: map['userId']?.toInt() ?? 0,
    );
  }
}
