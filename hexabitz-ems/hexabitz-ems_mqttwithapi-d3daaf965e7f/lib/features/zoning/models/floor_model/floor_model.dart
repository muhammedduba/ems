import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../../core/strings_manager/strings_manager.dart';

class FloorsModel {
  List<FloorModel>? result = [];
  FloorsModel({this.result});
  FloorsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(FloorModel.fromJson(v));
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

class FloorModel {
  const FloorModel({
    required this.id,
    required this.name,
    required this.buildingId,
    required this.buildingName,
  });

  final int id;

  final String name;

  final int buildingId;

  final String buildingName;

/*  static final List<FloorModel> floorDummyData = [
    FloorModel(1, 'floor1', 1, 'buildingName'),
    FloorModel(2, 'floor2', 1, 'buildingName'),
    FloorModel(3, 'floor3', 2, 'buildingName'),
    FloorModel(4, 'floor4', 2, 'buildingName'),
    FloorModel(5, 'floor5', 2, 'buildingName'),
  ];*/
  static final List<String> floorColumns = [
    //'id',
    StringsManager.name.tr(),
    //'Building id',
    StringsManager.building_name.tr(),
  ];

  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        //DataGridCell(columnName: 'Building id', value: buildingId),
        DataGridCell(columnName: 'Building Name', value: buildingName),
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
              child: Text(StringsManager.options.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Name',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
/*      GridColumn(
          columnName: 'Building id',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text('Building id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
          columnName: 'Building Name',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.building_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.contains(searchWord) || buildingName.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'buildingId': buildingId,
      'buildingName': buildingName,
    };
  }

  factory FloorModel.fromJson(Map<String, dynamic> map) {
    return FloorModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      buildingId: map['buildingId']?.toInt() ?? 0,
      buildingName: map['buildingName'] ?? '',
    );
  }
}
