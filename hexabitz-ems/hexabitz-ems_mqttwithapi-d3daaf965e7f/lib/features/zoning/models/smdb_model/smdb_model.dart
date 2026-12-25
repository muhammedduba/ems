import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import 'package:ems/core/shared_widgets/models/entryRow.dart';

class SMDBsModel {
  List<SMDBModel>? result = [];
  SMDBsModel({this.result});
  SMDBsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(SMDBModel.fromJson(v));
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

class SMDBModel {
  const SMDBModel({
    required this.id,
    required this.name,
    required this.mdbId,
    required this.mdbName,
  });

  final int id;
  final String name;
  final int mdbId;
  final String mdbName;

/*  static final List<SMDBModel> smdbDummyData = [
    SMDBModel(1, 'SMDB1', 1, 'mdbName1'),
    SMDBModel(2, 'SMDB2', 2, 'mdbName2')
  ];*/
  static final List<String> smdbColumns = [
    //'ID',
    StringsManager.name.tr(),
    // 'MDB id',
    StringsManager.mdb_name.tr(),
  ];
  static final List<RowEntry> rowEntry = [
    RowEntry(columnName: 'Name', isDropdown: false),
    RowEntry(columnName: 'MDB Name', isDropdown: false),
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        //  DataGridCell(columnName: 'MDB id', value: mdbId),
        DataGridCell(columnName: 'MDB Name', value: mdbName),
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
          columnName: 'MDB id',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text('MDB id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
          columnName: 'MDB Name',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.mdb_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.contains(searchWord) || mdbName.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mdbId': mdbId,
      'mdbName': mdbName,
    };
  }

  factory SMDBModel.fromJson(Map<String, dynamic> map) {
    return SMDBModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      mdbId: map['mdbId']?.toInt() ?? 0,
      mdbName: map['mdbName'] ?? '',
    );
  }
}
