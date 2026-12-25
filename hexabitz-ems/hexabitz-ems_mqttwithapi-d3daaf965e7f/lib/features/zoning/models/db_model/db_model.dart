import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import 'package:ems/core/shared_widgets/models/entryRow.dart';

import '../../../../core/strings_manager/strings_manager.dart';

class DBsModel {
  List<DBModel>? result = [];
  DBsModel({this.result});
  DBsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(DBModel.fromJson(v));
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

class DBModel {
  const DBModel({
    required this.id,
    required this.name,
    required this.smdbId,
    required this.smdbName,
  });

  final int id;
  final String name;
  final int smdbId;
  final String smdbName;

/*  static final List<DBModel> dbDummyData = [
    DBModel(1, 'DB1', 1, 'smdb1'),
    DBModel(2, 'DB2', 1, 'smdb1'),
    DBModel(3, 'DB3', 2, 'smdb2'),
    DBModel(4, 'DB4', 2, 'smdb2')
  ];*/
  static final List<String> dbColumns = [
    // 'ID',
    StringsManager.name.tr(),
    // 'SMDB id',
    StringsManager.smdb_name.tr(),
  ];
  static final List<RowEntry> rowEntry = [
    RowEntry(columnName: 'Name', isDropdown: false),
    RowEntry(columnName: 'SMDB Name', isDropdown: false),
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        //  DataGridCell(columnName: 'SMDB id', value: smdbId),
        DataGridCell(columnName: 'SMDB Name', value: smdbName),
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
          columnName: 'SMDB id',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text('SMDB id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
          columnName: 'SMDB Name',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.smdb_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.contains(searchWord) || smdbName.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'smdbId': smdbId,
      'smdbName': smdbName,
    };
  }

  factory DBModel.fromJson(Map<String, dynamic> map) {
    return DBModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      smdbId: map['smdbId']?.toInt() ?? 0,
      smdbName: map['smdbName'] ?? '',
    );
  }
}
