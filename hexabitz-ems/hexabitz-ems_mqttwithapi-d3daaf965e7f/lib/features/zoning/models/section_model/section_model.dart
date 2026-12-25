import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class SectionsModel {
  List<SectionModel>? result = [];
  SectionsModel({this.result});
  SectionsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(SectionModel.fromJson(v));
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

class SectionModel {
  const SectionModel({
    required this.id,
    required this.name,
    required this.floorId,
    required this.floorName,
  });

  final int id;

  final String name;

  final int floorId;

  final String floorName;

  static final List<String> sectionColumns = [
    // 'id',
    StringsManager.name.tr(),
    //'Floor id',
    StringsManager.floor_name.tr(),
  ];

  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        // DataGridCell(columnName: 'Floor id', value: floorId),
        DataGridCell(columnName: 'Floor Name', value: floorName),
      ],
    );
  }

  static List<GridColumn> getGridColumns(List<bool> visibility) {
    return [
      GridColumn(
          columnName: 'buttonColumn',
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.options.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Name',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
/*      GridColumn(
          columnName: 'Floor id',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(16.0),
              alignment: Alignment.center,
              child: const Text('Floor id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
          columnName: 'Floor Name',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.floor_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.toString().contains(searchWord) ||
        floorName.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'floorId': floorId,
      'floorName': floorName,
    };
  }

  factory SectionModel.fromJson(Map<String, dynamic> map) {
    return SectionModel(
      id: map['id']?.toInt(),
      name: map['name'],
      floorId: map['floorId']?.toInt(),
      floorName: map['floorName'],
    );
  }
}
